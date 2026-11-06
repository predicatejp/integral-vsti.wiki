#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Analytic tempo/read-position examples; no host or audio processor simulation."""
from pathlib import Path
import csv
import json
import math
import os
import platform

ROOT = Path(__file__).resolve().parent
os.environ.setdefault('MPLCONFIGDIR', str(ROOT / '.matplotlib'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np


def bpm_step(t):
    return np.where(np.asarray(t) < .75, 120., 60.)


def beats_step(t):
    t = np.asarray(t)
    return np.where(t <= .75, 2 * t, t + .75)


def inverse_step(b):
    b = np.asarray(b)
    return np.where(b <= 1.5, b / 2, b - .75)


def bpm_ramp(t):
    return 60 * (1 + np.clip(np.asarray(t), 0, 1))


def beats_ramp(t):
    t = np.asarray(t)
    return np.where(t < 0, t, np.where(t <= 1, t + t * t / 2, 2 * t - .5))


def inverse_ramp(b):
    b = np.asarray(b)
    return np.where(b < 0, b, np.where(b <= 1.5,
                    np.sqrt(1 + 2 * np.maximum(b, 0)) - 1, (b + .5) / 2))


def root_between(function, low, high):
    assert function(low) <= 0 <= function(high)
    for _ in range(80):
        mid = (low + high) / 2
        if function(mid) < 0:
            low = mid
        else:
            high = mid
    return (low + high) / 2


def main():
    q = 1.
    conditions = [
        ('step', '120 to 60 BPM at 0.75 s', bpm_step, beats_step, inverse_step, .5),
        ('ramp', '60 to 120 BPM over 0 to 1 s', bpm_ramp, beats_ramp, inverse_ramp, 0.),
    ]
    t = np.linspace(-.5, 2.5, 6001)
    fig, axes = plt.subplots(3, 2, figsize=(12, 9), sharex='col', constrained_layout=True)
    records = []
    summary = []
    max_inverse_error = 0.
    for column, (key, title, bpm, beats, inverse, input_time) in enumerate(conditions):
        beta = bpm(t) / 60
        read_current = t - q / beta
        read_beats = inverse(beats(t) - q)
        span_current = beats(t) - beats(read_current)
        span_beats = beats(t) - beats(read_beats)
        error = float(np.max(np.abs(span_beats - q)))
        max_inverse_error = max(max_inverse_error, error)
        assert error < 2e-15
        axes[0, column].plot(t, bpm(t), color='#406a91')
        axes[0, column].set_title(title)
        axes[1, column].plot(t, 1000 * (t - read_current), label='Current BPM', color='#cc702c')
        axes[1, column].plot(t, 1000 * (t - read_beats), label='Integrated beats', color='#137866')
        axes[2, column].plot(t, span_current, color='#cc702c')
        axes[2, column].plot(t, span_beats, color='#137866')
        axes[2, column].axhline(q, linestyle=':', linewidth=1, color='black')
        axes[2, column].set_xlabel('Time (s)')
        for row in range(3):
            axes[row, column].grid(alpha=.2)
        axes[1, column].legend()
        for i, stamp in enumerate(t):
            records.append([key, float(stamp), float(bpm(stamp)), float(beats(stamp)),
                            float(read_current[i]), float(read_beats[i]),
                            float(span_current[i]), float(span_beats[i])])
        current_hit = root_between(lambda x: x - q / (float(bpm(x)) / 60) - input_time,
                                   .751 if key == 'step' else 0., 2.)
        beat_hit = float(inverse(float(beats(input_time)) + q))
        expected_current = 1.5 if key == 'step' else (math.sqrt(5) - 1) / 2
        expected_beats = 1.25 if key == 'step' else math.sqrt(3) - 1
        assert abs(current_hit - expected_current) < 1e-14
        assert abs(beat_hit - expected_beats) < 1e-14
        summary.append({'case':key, 'input_marker_seconds':input_time,
                        'current_bpm_marker_seconds':current_hit,
                        'integrated_beats_marker_seconds':beat_hit,
                        'current_bpm_elapsed_quarter_notes':float(beats(current_hit) - beats(input_time)),
                        'integrated_beats_elapsed_quarter_notes':float(beats(beat_hit) - beats(input_time)),
                        'current_minus_integrated_ms':1000 * (current_hit - beat_hit)})
    axes[0, 0].set_ylabel('BPM')
    axes[1, 0].set_ylabel('Read delay (ms)')
    axes[2, 0].set_ylabel('Elapsed quarter notes\nbetween read and output')
    fig.suptitle('One-quarter-note delay: two meanings of tempo synchronization\n'
                 'Analytic read positions; no transition smoothing', fontsize=15)
    fig.savefig(ROOT / 'tempo-read-position.png', dpi=150)
    plt.close(fig)
    with (ROOT / 'read-positions.csv').open('w', newline='') as stream:
        writer = csv.writer(stream, lineterminator='\n')
        writer.writerow(['case', 'time_seconds', 'bpm', 'quarter_notes', 'current_bpm_read_seconds',
                         'integrated_beats_read_seconds', 'current_bpm_span_quarter_notes',
                         'integrated_beats_span_quarter_notes'])
        writer.writerows(records)

    fig, axes = plt.subplots(1, 2, figsize=(11, 3.5), constrained_layout=True)
    for axis, row in zip(axes, summary):
        points = [row['input_marker_seconds'], row['current_bpm_marker_seconds'],
                  row['integrated_beats_marker_seconds']]
        names = ['Input marker', 'Current BPM read', 'Integrated-beat read']
        for i, (stamp, label, color) in enumerate(zip(points, names, ['#406a91','#cc702c','#137866'])):
            axis.hlines(i, 0, stamp, color=color, alpha=.5)
            axis.plot(stamp, i, 'o', color=color)
            axis.annotate(f'{stamp:.6f} s', (stamp, i), xytext=(5, 8), textcoords='offset points')
        axis.set_yticks(range(3), names)
        axis.set_ylim(-.5, 2.6)
        axis.invert_yaxis()
        axis.set_xlim(-.05, max(points) + .35)
        axis.grid(axis='x', alpha=.2)
        axis.set_xlabel('Time (s)')
        axis.set_title(row['case'].capitalize())
    fig.suptitle('First read of a marker after the tempo change (analytic positions)')
    fig.savefig(ROOT / 'marker-times.png', dpi=150)
    plt.close(fig)

    notes = []
    for denominator in [1, 2, 4, 8, 16, 32]:
        for name, multiplier in [('straight',1.),('dotted',1.5),('triplet',2/3)]:
            quarters = 4 / denominator * multiplier
            notes.append({'denominator':denominator,'modifier':name,
                          'quarter_notes':quarters,'milliseconds_at_120_bpm':500 * quarters})
            for bpm in [30.,60.,90.,120.,180.,300.]:
                seconds = 60 * quarters / bpm
                assert abs(seconds * bpm / 60 - quarters) < 2e-15
    report = {'kind':'analytic_model_checks', 'selected_quarter_notes':q,
              'assumptions':['Positive known tempo trajectories; continuous local musical time.',
                             'Before the plotted changes, the initial tempo extends into the past.',
                             'The plotted read positions do not apply an audio crossfade or smoothing.',
                             'Host-provided block snapshots may have less timing information than this analytic model.'],
              'max_inverse_span_error_quarter_notes':max_inverse_error,
              'events':summary,'note_values':notes,
              'bar_quarter_notes':{'4/4':4.,'3/4':3.,'6/8':3.},
              'conditional_block_update_interval_ms_48k':{str(n):1000*n/48000 for n in [64,256,512]},
              'all_checks_passed':True}
    (ROOT / 'results.json').write_text(json.dumps(report, indent=2)+'\n')
    environment = {'python':platform.python_version(),'numpy':np.__version__,
                   'matplotlib':matplotlib.__version__}
    (ROOT / 'environment.json').write_text(json.dumps(environment, indent=2)+'\n')
    print(json.dumps({'all_checks_passed':True,'max_inverse_error':max_inverse_error,'events':summary}))


if __name__ == '__main__':
    main()
