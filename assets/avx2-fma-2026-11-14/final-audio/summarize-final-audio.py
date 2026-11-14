"""Summarize the immutable final comparison without rereading raw waves."""
from pathlib import Path
import argparse
import fcntl
import json
import math
import os

root = Path(__file__).resolve().parent
parser = argparse.ArgumentParser()
parser.add_argument('label')
args = parser.parse_args()
os.sched_setaffinity(0, set(range(8, 16)))
with (root / 'measurement.lock').open('a') as gate:
    fcntl.flock(gate, fcntl.LOCK_SH)
    summary = []
    expected = {'standard': 123, 'stress': 348, 'effects': 270, 'coherent': 90}
    for platform in ['linux', 'windows']:
        for group, count in expected.items():
            rows = []
            metadata = None
            for rate in [44100, 48000, 96000]:
                path = root / 'results' / f'{args.label}-final-{platform}-{group}-{rate}.json'
                data = json.loads(path.read_text())
                metadata = data['implementations']
                rows.extend(data['results'])
            assert len(rows) == count
            rms = lambda row: max(row['rms_channels'] + row['float32_rms_channels'])
            worst = max(rows, key=rms)
            maximum = rms(worst)
            summary.append(dict(platform=platform, group=group, cases=count,
                                passed=sum(row['passed'] for row in rows),
                                bit_identical=sum(row['reference_sha256'] == row['candidate_sha256'] for row in rows),
                                silent=sum(row['reference_rms'] == 0 for row in rows),
                                rms_max=maximum, rms_max_dbfs=20 * math.log10(maximum) if maximum else None,
                                peak_max=max(max(row['max_abs'], row['float32_max_abs']) for row in rows),
                                worst=worst, implementations=metadata))
    result = dict(label=args.label, total=sum(row['cases'] for row in summary),
                  passed=sum(row['passed'] for row in summary),
                  bit_identical=sum(row['bit_identical'] for row in summary),
                  silence_cases=sum(row['silent'] for row in summary),
                  rms_limit=1e-4, maximum_rms=max(row['rms_max'] for row in summary),
                  maximum_peak=max(row['peak_max'] for row in summary),
                  groups=summary)
    path = root / 'results' / f'{args.label}-final-audio-summary.json'
    path.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({key: value for key, value in result.items() if key != 'groups'}), flush=True)
    assert result['passed'] == 1662
