"""Read generated code only; no compilation or timing."""
from pathlib import Path
import difflib
import json
import re
import subprocess

root = Path(__file__).resolve().parents[2]
out = Path(__file__).resolve().parent / "layout-review"
out.mkdir(exist_ok=True)

def normalize(text):
    lines=[]
    for line in text.splitlines():
        if ":\t" not in line:
            continue
        line=line.split(":\t",1)[1]
        line=re.sub(r"#.*","",line)
        line=re.sub(r"\b[0-9a-f]+ (<.*>)",r"ADDR \1",line)
        line=re.sub(r"[-]?0x[0-9a-f]+\(%rip\)","OFFSET(%rip)",line)
        lines.append(line.strip())
    return lines

summary=[]
for fx in ["chorus","flanger","phaser"]:
    reference={}
    for variant in ["reference","hot-order","align64","hot-order-align64"]:
        path=(root / f"round1/standard-after/standard-{fx}" if variant=="reference"
              else root / f"experiments/layout/{variant}/{fx}/standard")
        symbols=subprocess.check_output(["nm","-S","-C",str(path)],text=True)
        for method in ["generate_sample","generate_samples","new"]:
            suffix=f"::synth::Synthesizer>::{method}"
            rows=[line for line in symbols.splitlines() if line.endswith(suffix)]
            assert len(rows)==1,(fx,variant,method,rows)
            start,size=[int(x,16) for x in rows[0].split()[:2]]
            text=subprocess.check_output(["objdump","-dC","--no-show-raw-insn",
                f"--start-address={start}",f"--stop-address={start+size}",str(path)],text=True)
            key=f"{fx}-{variant}-{method}"
            (out/f"{key}.asm").write_text(text)
            lines=normalize(text)
            counts={name:sum(bool(re.match(rf"{name}\b",line)) for line in lines)
                    for name in ["call","movapd","movupd","movaps","movups","divsd","divpd"]}
            summary.append(dict(effect=fx,variant=variant,method=method,
                                bytes=size,instructions=len(lines),counts=counts))
            if variant=="reference":
                reference[method]=lines
            else:
                (out/f"{key}.diff").write_text("\n".join(difflib.unified_diff(
                    reference[method],lines,fromfile="round1",tofile=variant,n=1))+"\n")
(out/"generated-summary.json").write_text(json.dumps(summary,indent=2)+"\n")
for row in summary:
    if row["method"]=="generate_samples":print(row)
