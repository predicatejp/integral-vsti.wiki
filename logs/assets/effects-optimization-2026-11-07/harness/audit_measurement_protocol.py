#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Inventory recorded performance trials without changing historical observations."""
from pathlib import Path
import collections
import json

ROOT=Path(__file__).resolve().parents[1]
documents={}
for folder in [ROOT/"experiments", *ROOT.glob("round*")]:
    if not folder.is_dir():continue
    for path in sorted(folder.rglob("*")):
        relative=path.relative_to(ROOT)
        if path.suffix not in {".json",".jsonl"} or ".git" in path.parts:continue
        if relative.parts[0].startswith("round") and len(relative.parts)>1 and relative.parts[1]=="source":continue
        try:
            if path.suffix==".jsonl":
                lines=path.read_text().splitlines();data=[json.loads(line) for line in lines if line]
            else:data=json.loads(path.read_text())
        except (json.JSONDecodeError,UnicodeDecodeError):continue
        documents[path]=data


def metadata_for(path,data):
    if isinstance(data,dict) and "blocks" in data:return path,data
    options=[]
    if path.name.startswith("performance-screen"):
        options.append(path.with_name(path.name.replace("performance-","metadata-",1)))
    if path.name.endswith("-observations.json"):
        options.append(path.with_name(path.name.replace("-observations.json","-plan.json")))
    options.extend([path.with_name(path.stem+"-plan.json"),path.parent/"plan.json"])
    for candidate in options:
        value=documents.get(candidate)
        if isinstance(value,dict) and "blocks" in value:return candidate,value
    return None,{}


def gap(rows):
    pairs=[("start_unix","finish_unix"),("start","end"),("started","finished")]
    for start,end in pairs:
        if all(start in r and end in r for r in rows):
            blocks=sorted({r["block"] for r in rows});gaps=[]
            for previous,current in zip(blocks,blocks[1:]):
                gaps.append(min(r[start] for r in rows if r["block"]==current)
                            -max(r[end] for r in rows if r["block"]==previous))
            return min(gaps) if gaps else None
    return None


records=[]
for path,data in documents.items():
    rows=data.get("runs",[]) if isinstance(data,dict) else data
    if not isinstance(rows,list) or not rows or not all(isinstance(r,dict) for r in rows):continue
    if not all("block" in r and any(k in r for k in ["ns","ns_per_frame"]) for r in rows):continue
    metadata_path,metadata=metadata_for(path,data)
    if metadata.get("mode")=="error":continue
    groups=collections.defaultdict(list)
    keys=["name","effect","variant","candidate","mode","case","rate","baseline","side"]
    for row in rows:
        group=tuple((key,json.dumps(row[key],sort_keys=True)) for key in keys if key in row)
        groups[group].append(row["block"])
    counts=[len(set(blocks)) for blocks in groups.values()]
    duplicate=any(len(blocks)!=len(set(blocks)) for blocks in groups.values())
    planned=metadata.get("blocks")
    cooldown=metadata.get("cooldown_seconds",metadata.get("cool_seconds"))
    burn_ms=metadata.get("burn_in_ms",metadata.get("burn_ms"))
    if burn_ms is None and "burn_in_seconds" in metadata:burn_ms=1000*metadata["burn_in_seconds"]
    cycles_key=next((key for key in ["burn_in_cycles","burn_cycles","burn_rounds"] if all(key in r for r in rows)),None)
    cycles=min(r[cycles_key] for r in rows) if cycles_key else None
    measured_burn=min(r["burn_in_ns"] for r in rows)/1e6 if all("burn_in_ns" in r for r in rows) else None
    measured_gap=gap(rows)
    reasons=[]
    complete=planned is None or (min(counts)==max(counts)==planned)
    if min(counts)<10:reasons.append("observed blocks per condition < 10")
    if cooldown is None:reasons.append("cooldown metadata unavailable")
    elif cooldown<3:reasons.append("configured cooldown < 3 s")
    if measured_gap is not None and measured_gap<3:reasons.append("observed complete-block cooldown < 3 s")
    if burn_ms is None:reasons.append("burn-in duration metadata unavailable")
    elif burn_ms<10:reasons.append("configured burn-in < 10 ms")
    if measured_burn is not None and measured_burn<10:reasons.append("observed burn-in < 10 ms")
    if cycles is None:reasons.append("completed burn-in cycle count unavailable")
    elif cycles<1:reasons.append("completed burn-in cycles < 1")
    if duplicate:reasons.append("duplicate condition/block observation")
    status="eligible-protocol" if not reasons else "diagnostic-only"
    if not complete:status="incomplete"
    records.append({"data":path.relative_to(ROOT).as_posix(),"metadata":metadata_path.relative_to(ROOT).as_posix() if metadata_path else None,
        "status":status,"observations":len(rows),"conditions":len(groups),"planned_blocks":planned,
        "observed_min_blocks":min(counts),"observed_max_blocks":max(counts),"cooldown_seconds":cooldown,
        "observed_min_cooldown_seconds":measured_gap,"burn_in_ms":burn_ms,"observed_min_burn_in_ms":measured_burn,
        "minimum_completed_burn_cycles":cycles,"reasons":reasons})

result={"criteria":{"minimum_blocks":10,"minimum_cooldown_seconds":3,"minimum_burn_in_ms":10,"minimum_completed_burn_cycles":1},
        "scope":"Observed raw performance datasets; source plans without observations are not completed experiments.",
        "interpretation":"Protocol eligibility alone does not establish audio correctness, statistical significance, or final acceptance. Historical observations are preserved unchanged.",
        "datasets":records,"counts":dict(collections.Counter(r["status"] for r in records))}
(ROOT/"reports/measurement-protocol-audit.json").write_text(json.dumps(result,indent=2)+"\n")
text=["# 性能探索の測定条件監査","","条件は各ケース10ブロック以上、クールタイム3秒以上、burn-in 10ms以上と最低1周。生値から実block数・完了したburn回数を確認した。経過burn時間やblock間隔が保存された系列では、その実値も確認する。","",
      "適合は音声の正しさや採用を保証しない。比較方式や正式な全条件判定は別途確認する。条件を満たさない初期診断も原データを保持し、採否の統計根拠と区別する。","",
      "|生値|区分|各条件の実block数|cooldown (s)|burn-in (ms)|最低burn周回|","|---|---|---:|---:|---:|---:|"]
for r in records:
    text.append(f"|{r['data']}|{r['status']}|{r['observed_min_blocks']}–{r['observed_max_blocks']}|{r['cooldown_seconds']}|{r['burn_in_ms']}|{r['minimum_completed_burn_cycles']}|")
text += ["","Dynamics screen01〜03は独立metadataが残っていない。現在のrunnerの既定値を当時の設定とみなさず、保存した生値から確認できるblock数を表示する。","",
         "再現: `python3 harness/audit_measurement_protocol.py`。実行中の測定は`incomplete`となるため、最終データ確定後に再実行する。"]
(ROOT/"reports/measurement-protocol-audit.md").write_text("\n".join(text)+"\n")
print(json.dumps(result["counts"]))
for r in records:
    if r["status"]!="eligible-protocol":print(r["data"],r["status"],r["reasons"])
