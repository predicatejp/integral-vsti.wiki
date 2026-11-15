"""Read-only audit of all timing observations against the minimum protocol."""
from pathlib import Path
import json
R=Path(__file__).resolve().parent
files=sorted(p for p in R.glob('screen-*.json') if not p.name.endswith('-plan.json'))
files+=sorted(R.glob('stage*/performance-observations.json'))
files+=sorted(R.glob('stage*/high-rate-observations.json'))
results=[]
for file in files:
    rows=json.loads(file.read_text())
    if file.name.startswith('screen-'):
        planfile=file.with_name(file.stem+'-plan.json')
    else:
        planfile=file.with_name(file.name.replace('-observations','-plan'))
    registered=planfile.exists()
    plan=json.loads(planfile.read_text()) if registered else dict(blocks=10,burn_ms=200,cooldown_seconds=2)
    # The only plan-less batch was recorded by the retained screen-v1.py.
    assert registered or file.name=='screen-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json'
    blocks=sorted({r['block'] for r in rows})
    grouped={b:[r for r in rows if r['block']==b] for b in blocks}
    begin=lambda r:r.get('started',r.get('start'))
    end=lambda r:r.get('finished',r.get('end'))
    gaps=[min(begin(r) for r in grouped[b])-max(end(r) for r in grouped[a]) for a,b in zip(blocks,blocks[1:])]
    coordinates=[(r.get('candidate',r.get('variant')),r['mode'],r.get('rate',48000),r['side']) for r in rows]
    expected=set(coordinates)
    complete=all(len(rs)==len(expected) and len({(r.get('candidate',r.get('variant')),r['mode'],r.get('rate',48000),r['side']) for r in rs})==len(expected) for rs in grouped.values())
    minimum_cycles=min(r['burn_cycles'] for r in rows)
    eligible=(len(blocks)>=10 and plan['cooldown_seconds']>=3 and min(gaps)>=3
              and plan['burn_ms']>=10 and minimum_cycles>=1 and complete)
    results.append(dict(raw=file.relative_to(R).as_posix(),plan=planfile.relative_to(R).as_posix() if registered else None,
                        registered_plan=registered,observations=len(rows),comparisons=len(expected)//2,
                        observed_blocks=len(blocks),complete_pairs=complete,burn_ms=plan['burn_ms'],
                        minimum_burn_cycles=minimum_cycles,planned_cooldown_seconds=plan['cooldown_seconds'],
                        minimum_observed_block_gap_seconds=min(gaps),protocol_eligible=eligible,
                        classification='eligible exploration' if eligible else 'historical diagnostic only'))
(R/'protocol-audit.json').write_text(json.dumps(results,indent=2))
print(json.dumps(results,indent=2))
