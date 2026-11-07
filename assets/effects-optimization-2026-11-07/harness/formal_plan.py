from pathlib import Path
import json,subprocess
R=Path(__file__).resolve().parent.parent
rows=[]
effects=list(json.loads((R/'round1/heads.json').read_text()))
for fx in effects:
 names=json.loads((R/f'round1/standard-before/standard-{fx}.json').read_text())['cases']
 for rate in [48000,96000,44100]:
  selected=names if rate==48000 else [x for x in names if x in ['on/saw-chords','on/slow-pad','on/phase-mod-bell'] or (rate==96000 and x.startswith('fx/'))]
  for name in selected:
   rows.append({'name':f'standard/{fx}/{rate}/{name}',**{side:{'binary':f'round1/standard-{side}/standard-{fx}','args':[str(rate),'256','4',name,'{burn}']} for side in ['before','after']}})
for name in ['free','sync','free-changing','sync-changing']:
 rows.append({'name':f'focused/delay/48000/{name}','before':{'binary':'experiments/shared/before/full-delay','args':['48000','256','4',name,'{burn}']},'after':{'binary':'round1/focused-after/full-delay','args':['48000','256','4',name,'{burn}']}})
for fx in effects:
 for mode in (['off','free','sync'] if fx=='delay' else ['off','fixed']):
  rows.append({'name':f'unit/{fx}/48000/{mode}',**{side:{'binary':f'round1/unit-{side}/unit-{fx}','args':[mode,'{burn}','round1/unit-input.f64']} for side in ['before','after']}})
assert len(rows)==425,len(rows)
plan={'purpose':'初回最小候補と元draft先頭の独立した正式比較。標準19演奏×Off/Onを保持し、通常のFX操作・複数レート・単体固定を検証。全425ケースが同一Holm family。','blocks':20,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110709,'cpu':2,'cases':rows}
(R/'round1/plan.json').write_text(json.dumps(plan,indent=2)+'\n')
print(len(rows),'paired cases',len(rows)*40,'measurements')
