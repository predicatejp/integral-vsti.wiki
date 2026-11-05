#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Clarify the saved steady-sine detector comparison without rerendering audio."""
from pathlib import Path
import hashlib
import json
import os

ROOT = Path(__file__).resolve().parent
OUT = ROOT / 'results/truepeak-audio'
os.environ.setdefault('MPLCONFIGDIR', str(ROOT / 'results/mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

source = OUT / 'metrics.json'
original = source.read_bytes()
metrics = json.loads(original)
rows = [v for v in metrics['meter_tests'] if v['rate'] == 48000]
pos = np.arange(len(rows))
fig, ax = plt.subplots(figsize=(9, 4.5), layout='constrained')
ax.bar(pos-.2, [20*np.log10(v['sample_peak'])-v['expected_dbTP'] for v in rows], .4, label='Sample peak')
ax.bar(pos+.2, [v['detector_dbTP']-v['expected_dbTP'] for v in rows], .4, label='4x ITU-coefficient detector')
ax.axhline(.2, color='red', linestyle=':')
ax.axhline(-.4, color='red', linestyle=':')
ax.set(xticks=pos, xticklabels=[f"Tone {v['id']}" for v in rows],
       ylabel='Difference from rounded -6/+3 dBTP reference (dB)',
       title='Steady sine comparison: published tolerance +0.2 / -0.4 dB\n48 kHz, 0.25 s untapered; first 64 detector frames omitted')
ax.legend(); ax.grid(axis='y', alpha=.2)
fig.savefig(OUT / 'meter-validation.png', dpi=160)
plt.close(fig)
annotation = {
    'source': 'metrics.json',
    'source_sha256': hashlib.sha256(original).hexdigest(),
    'meter_cases': len(metrics['meter_tests']),
    'input': '0.25-second untapered sine; frequencies, amplitudes and phases from EBU Tech 3341 Table 1 rows 15-19',
    'measurement': 'maximum detector output from frame 64 to the final frame',
    'rounded_reference_dbTP': [-6.0, 3.0],
    'passes_ebu_tolerance_field': 'numeric comparison to the published rounded value minus 0.4 / plus 0.2 dB, for this steady sine diagnostic',
    'reference64_amplitude_error_field': '64x reconstruction peak minus the linear amplitude 0.5 or 1.41',
    'published_test15_taper': '10 ms fade-in and fade-out; distinct from this steady-wave fixture',
    'numeric_measurements_changed': False,
}
assert source.read_bytes() == original
(OUT / 'meter-scope.json').write_text(json.dumps(annotation, indent=2)+'\n')
print(json.dumps({'meter_cases': len(metrics['meter_tests']), 'metrics_sha256': annotation['source_sha256'], 'numeric_measurements_changed': False}))
