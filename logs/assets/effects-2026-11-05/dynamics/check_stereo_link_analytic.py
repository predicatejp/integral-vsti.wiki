#!/usr/bin/env python3
from pathlib import Path
import json,math
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results/stereo-link';j=json.load(open(OUT/'audio-metrics.json'));rows=[v for v in j['cases']if v['kind']=='phase'and v['method']=='rmswindow'];n=48
powers=[max(math.sin(2*math.pi*k/n)**2,math.sin(2*math.pi*k/n+math.pi/2)**2)for k in range(n)]
expected=-(1-1/4)*10*math.log10((sum(powers)/n)/.5)
left=next(v['output_rms']for v in rows if v['link']=='max'and v['phase_deg']==0);right=next(v['output_rms']for v in rows if v['link']=='max'and v['phase_deg']==90);observed=20*math.log10(right/left);variation=0
for link in ['after','energy']:
 values=[v['output_rms']for v in rows if v['link']==link];variation=max(variation,20*math.log10(max(values)/min(values)))
assert abs(expected-observed)<1e-9 and variation<1e-9
record={'sample_count_per_cycle':48,'max_before_expected_delta_db':expected,'max_before_observed_delta_db':observed,'max_after_or_energy_phase_variation_db':variation};(OUT/'analytic-checks.json').write_text(json.dumps(record,indent=2)+'\n');print(json.dumps(record))
