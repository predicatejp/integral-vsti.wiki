"""Original-draft audio comparison for the registered second-stage candidates."""
from pathlib import Path
import argparse, hashlib, json, subprocess

R = Path(__file__).resolve().parent
O = R / 'stage2'
parser = argparse.ArgumentParser()
parser.add_argument('names', nargs='*', default=[
    'reverb-ring-nonempty', 'reverb-ring-length32', 'reverb-ring-taylor5',
    'reverb-ring-taylor4', 'reverb-ring-decay4', 'eq-rational-normalization'])
parser.add_argument('--grid', action='store_true')
args = parser.parse_args()
rates = [44100, 48000, 96000, 192000, 384000]
plan = dict(baseline='original draft', maximum_relative_rms_db=-80,
            bypass_maximum_absolute=0, required_nonfinite=0, rates=rates,
            regular_seconds=4, tail_seconds=30,
            binaries={name: hashlib.sha256((O / 'accuracy' / name / 'run').read_bytes()).hexdigest()
                      for name in args.names})
(O / 'accuracy-plan.json').write_text(json.dumps(plan, indent=2))
records = []
for name in args.names:
    kind = name.split('-')[0]
    modes = ['fixed', 'off', 'silence', 'toggle', 'jump', 'tail', 'all'] + (
        ['decay', 'damping', 'short'] if kind == 'reverb' else ['frequency', 'gain', 'q', 'flat'])
    for rate in rates:
        for mode in modes:
            seconds = 30 if mode == 'tail' else 4
            v = subprocess.check_output([
                'taskset', '-c', '18', str(O / 'accuracy' / name / 'run'),
                'error', mode, str(rate), str(seconds)], text=True).strip().split(',')
            row = dict(candidate=name, mode=mode, rate=rate, seconds=seconds,
                       relative_rms_db=float(v[3]), tail_relative_rms_db=float(v[4]),
                       max_absolute=float(v[5]), nonfinite=int(v[6]),
                       reference_energy=float(v[7]), error_energy=float(v[8]),
                       worst_one_second_db=float(v[9]), worst_window_reference_rms=float(v[10]),
                       worst_window_second=int(v[11]))
            row['pass'] = (row['nonfinite'] == 0 and row['relative_rms_db'] <= -80
                           and (mode not in ['off', 'silence'] or row['max_absolute'] == 0))
            records.append(row)
    subset = [r for r in records if r['candidate'] == name]
    print(json.dumps(dict(candidate=name, cases=len(subset), passed=all(r['pass'] for r in subset),
                          worst_db=max(r['relative_rms_db'] for r in subset),
                          worst_tail_db=max(r['tail_relative_rms_db'] for r in subset),
                          max_absolute=max(r['max_absolute'] for r in subset))), flush=True)
    if args.grid and kind == 'reverb':
        path = O / ('grid-' + name + '.csv')
        with path.open('w') as handle:
            subprocess.run(['taskset', '-c', '18', str(O / 'accuracy' / name / 'run'), 'grid'],
                           stdout=handle, check=True)
(O / 'accuracy.json').write_text(json.dumps(records, indent=2))
