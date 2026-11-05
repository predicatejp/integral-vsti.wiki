"""Independently recompute RV06 callback summaries using the standard library."""
from pathlib import Path
import hashlib
import json
import math
import statistics

ROOT = Path(__file__).resolve().parent.parent
SUMMARY = ROOT / 'reverb/results/confirmation/RV06-callback-summary.json'
PATHS = {'initial': ROOT / 'reverb/results/rv06/performance.json',
         'confirmation': ROOT / 'common/confirmation/RV06-performance.json'}
published = json.loads(SUMMARY.read_text())
records = {}
max_errors = {}
callbacks_count = runs_count = 0

def linear_p99(values):
    ordered = sorted(values)
    lower, hundredths = divmod((len(ordered) - 1) * 99, 100)
    upper = min(lower + 1, len(ordered) - 1)
    return (ordered[lower] + (ordered[upper] - ordered[lower]) * hundredths / 100) / 1000

def compare(actual, expected, field):
    if isinstance(actual, list):
        assert len(actual) == len(expected)
        for a, e in zip(actual, expected):
            compare(a, e, field)
    elif isinstance(actual, float):
        error = abs(actual - expected)
        max_errors[field] = max(max_errors.get(field, 0.0), error)
        assert math.isclose(actual, expected, rel_tol=1e-13, abs_tol=1e-10), (field, actual, expected)
    else:
        assert actual == expected, (field, actual, expected)

for family, path in PATHS.items():
    result = json.loads(path.read_text())
    assert result['status'] == 'complete' and len(result['blocks']) == 10
    jobs = {j['id']: j for j in result['plan']['jobs']}
    assert set(jobs) == set(published[family])
    grouped = {job: [] for job in jobs}
    for block in result['blocks']:
        assert len(block['runs']) == len(jobs)
        assert {r['job_id'] for r in block['runs']} == set(jobs)
        for run in block['runs']:
            grouped[run['job_id']].append(run['measurement'])
    records[family] = {}
    for job, runs in grouped.items():
        p99, means = [], []
        for measurement in runs:
            samples = measurement['callback_elapsed_ns']
            blocksize = measurement['callback_frames']
            assert blocksize == int(jobs[job]['argv'][4])
            assert len(samples) == (measurement['frames'] + blocksize - 1) // blocksize
            assert all(type(n) is int and n >= 0 for n in samples)
            assert sum(samples) == measurement['elapsed_ns'] <= measurement['wall_elapsed_ns']
            mean = sum(samples) / measurement['frames']
            compare(mean, measurement['ns_per_frame'], 'raw_ns_per_frame')
            p99.append(linear_p99(samples))
            means.append(mean)
            callbacks_count += len(samples)
            runs_count += 1
        record = {
            'callback_frames': runs[0]['callback_frames'],
            'callback_count_per_run': len(runs[0]['callback_elapsed_ns']),
            'duration_sums_verified': True,
            'case_id': jobs[job]['case_id'],
            'mean_ns_per_frame': statistics.mean(means),
            'sd_ns_per_frame': statistics.stdev(means),
            'p99_us_each_run': p99,
            'p99_us_median': statistics.median(p99),
            'p99_us_min': min(p99),
            'p99_us_max': max(p99),
            'observed_max_us': max(max(r['callback_elapsed_ns']) for r in runs) / 1000,
            'latency_samples': runs[0]['latency_samples'],
        }
        assert set(record) == set(published[family][job])
        for field, actual in record.items():
            compare(actual, published[family][job][field], field)
        records[family][job] = record

sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
audit = {
    'method': 'Independent stdlib calculation: sort each integer callback array; p99 index=(N-1)*99/100 with linear interpolation; statistics.mean/stdev(ddof=1)/median across ten runs.',
    'input_sha256': {str(p.relative_to(ROOT)): sha(p) for p in [*PATHS.values(), SUMMARY]},
    'families': len(records), 'configurations_per_family': len(next(iter(records.values()))),
    'runs_checked': runs_count, 'callback_durations_checked': callbacks_count,
    'maximum_absolute_difference': max_errors,
    'comparison_tolerance': {'absolute': 1e-10, 'relative': 1e-13},
    'figure_review': {
        'file': 'reverb/results/confirmation/figures/RV06-callback-confirmation.png',
        'sha256': sha(ROOT / 'reverb/results/confirmation/figures/RV06-callback-confirmation.png'),
        'manually_viewed': True,
        'legend': 'Gray initial; blue confirmation, matching the plotted data.',
        'top_row': 'Mean ns/stereo frame with sample SD over ten run means.',
        'bottom_row': 'Median of ten within-run p99 values, with min/max across those ten values; not a confidence interval.',
        'observed_maximum': 'Reported separately in the JSON/table; not represented by the lower-row interval.',
        'readability': 'Labels, units, log axes and 32/128/256-frame panel headings are legible.',
    },
    'independent_summaries': records,
    'all_passed': True,
}
output = ROOT / 'reverb/results/confirmation/RV06-callback-audit.json'
output.write_text(json.dumps(audit, indent=2) + '\n')
print(json.dumps({k: audit[k] for k in ('families', 'configurations_per_family', 'runs_checked', 'callback_durations_checked', 'maximum_absolute_difference', 'all_passed')}))
