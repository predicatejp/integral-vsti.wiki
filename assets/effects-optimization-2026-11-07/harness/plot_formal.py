#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""完了した対応比較だけから、Wiki用の性能・音声誤差図を生成する。"""
from pathlib import Path
import argparse
import hashlib
import json
import math

EFFECTS = ['delay', 'reverb', 'chorus', 'flanger', 'phaser', 'eq', 'compressor', 'limiter']
TITLES = {key: key.title() for key in EFFECTS} | {'eq': 'EQ'}
STANDARD = [
    'sine-mono', 'saw-bass', 'triangle-pluck', 'square-lead', 'saw-chords',
    'slow-pad', 'three-osc-keys', 'phase-mod-bell', 'soft-bass', 'hard-lead',
    'idle-pad', 'auto-cutoff', 'auto-resonance', 'auto-drive', 'auto-mix',
    'auto-pan', 'auto-volume', 'auto-width', 'auto-phase-mod',
]
FASTER = '#168466'
SLOWER = '#c95c18'
NEUTRAL = '#76818b'


def read_json(path):
    return json.loads(path.read_text())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load_complete(result, audio):
    # complete.jsonより先に、途中のstatistics/comparisonsを読まない。
    completion = result / 'complete.json'
    assert completion.is_file(), 'complete.json is required; unfinished results are not plotted'
    complete = read_json(completion)
    plan = read_json(result / 'plan.json')
    blocks = plan['blocks']
    assert isinstance(blocks, int) and blocks >= 10, 'formal figures require at least 10 paired blocks'
    names = [case['name'] for case in plan['cases']]
    assert len(names) == 425, 'this formal figure set requires the complete 425-case plan'
    assert len(names) == len(set(names))
    assert {name.split('/')[1] for name in names} == set(EFFECTS)
    assert complete['rows'] == len(names) * blocks * 2
    comparisons = read_json(result / 'comparisons.json')
    statistics = read_json(result / 'statistics.json')
    audit = read_json(audio)
    assert len(comparisons) == len(names) and len(statistics) == 2 * len(names)
    assert len(audit) == len(names)
    paired = {row['name']: row for row in comparisons}
    summaries = {(row['name'], row['variant']): row for row in statistics}
    waves = {row['case']: row for row in audit}
    assert set(paired) == set(waves) == set(names)
    assert len(summaries) == 2 * len(names)
    for name in names:
        row = paired[name]
        assert row['difference_n'] == blocks and row['df'] == blocks - 1
        assert row['before_mean'] > 0 and row['after_mean'] > 0
        assert row['ci95_low'] <= row['difference_mean'] <= row['ci95_high']
        for key in ['before_mean', 'after_mean', 'change_percent', 'ci95_low', 'ci95_high']:
            assert math.isfinite(row[key]), (name, key)
        for side in ['before', 'after']:
            summary = summaries[name, side]
            assert summary['n'] == blocks and summary['sd'] >= 0
            assert math.isclose(summary['mean'], row[side + '_mean'], rel_tol=1e-12, abs_tol=1e-9)
        measurement = waves[name]['measurement']
        assert measurement['max_absolute_error'] >= 0
        assert math.isfinite(measurement['max_absolute_error'])
        db = measurement['relative_rms_db']
        assert db is None or math.isfinite(db)
    return plan, paired, summaries, waves


def significant(row):
    return row['p_holm'] is not None and row['p_holm'] < 0.05


def point_style(row):
    if not significant(row):
        return NEUTRAL, 'white'
    color = FASTER if row['difference_mean'] < 0 else SLOWER
    return color, color


def percent_ci(row):
    # paired.pyのns差のCIを、観測されたbefore平均で%へ換算する。
    scale = 100.0 / row['before_mean']
    return row['change_percent'], row['ci95_low'] * scale, row['ci95_high'] * scale


def label(name):
    return name.replace('auto-', 'Auto ', 1).replace('-', ' ')


def forest(ax, names, paired, labels):
    lower, upper = 0.0, 0.0
    for y, name in enumerate(names):
        row = paired[name]
        value, low, high = percent_ci(row)
        color, face = point_style(row)
        ax.errorbar(value, y, xerr=[[max(0.0, value - low)], [max(0.0, high - value)]],
                    fmt='o', markersize=5, color=color, markerfacecolor=face,
                    markeredgecolor=color, linewidth=1.1, capsize=2, zorder=3)
        lower, upper = min(lower, low), max(upper, high)
    span = max(2.0, upper - lower)
    ax.set_xlim(lower - span * 0.08, upper + span * 0.08)
    ax.set_ylim(len(names) - 0.4, -0.6)
    ax.set_yticks(range(len(names)), labels, fontsize=9)
    ax.axvline(0, color='#303a42', linewidth=0.8)
    ax.grid(axis='x', alpha=0.2)
    ax.set_xlabel('Change in mean time (%)  |  negative = faster')
    ax.spines[['top', 'right']].set_visible(False)


def save(fig, out, name, records, cases):
    path = out / name
    fig.savefig(path, dpi=180, facecolor='white')
    plt.close(fig)
    records.append({'file': name, 'sha256': sha(path), 'cases': cases})


def unit_figure(plan, paired, summaries, out, records):
    names = [case['name'] for case in plan['cases']
             if case['name'].startswith('unit/') and not case['name'].endswith('/off')]
    assert len(names) == 9  # Delay Free/Syncと、残る7 FX。
    fig, ax = plt.subplots(figsize=(10, 6.4))
    minimum_ci = 0.0
    for side, offset, color in [('before', -0.17, '#87929d'), ('after', 0.17, FASTER)]:
        means, intervals = [], []
        for name in names:
            row = summaries[name, side]
            means.append(row['mean'])
            intervals.append(float(t.ppf(0.975, row['n'] - 1)) * row['sd'] / math.sqrt(row['n']))
        minimum_ci = min(minimum_ci, *(mean - interval for mean, interval in zip(means, intervals)))
        y = np.arange(len(names)) + offset
        ax.barh(y, means, height=0.3, color=color, label=side.title(),
                xerr=intervals, error_kw={'capsize': 2, 'linewidth': 0.9})
        for pos, mean, interval in zip(y, means, intervals):
            ax.annotate(f'{mean:.2f}', (mean + interval, pos), xytext=(4, 0),
                        textcoords='offset points', va='center', fontsize=8)
    labels = [TITLES[n.split('/')[1]] + (' / ' + n.split('/')[-1] if '/delay/' in n else '')
              for n in names]
    ax.set_yticks(range(len(names)), labels)
    ax.invert_yaxis()
    ax.set_xlabel('Mean time (ns/stereo frame)')
    ax.set_xlim(minimum_ci * 1.05, ax.get_xlim()[1] * 1.12)
    ax.grid(axis='x', alpha=0.2)
    ax.spines[['top', 'right']].set_visible(False)
    ax.legend(loc='lower right')
    fig.suptitle('Effect component: fixed settings, 48 kHz')
    fig.text(0.12, 0.035, f'N = {plan["blocks"]} per version; error bars = pointwise 95% t CI of each mean.\n'
             'Shared input: 2 s warm-up + 4 s measured; Delay Sync = 120 BPM, 0.5 beat.', fontsize=9)
    fig.tight_layout(rect=(0, 0.12, 1, 0.95))
    save(fig, out, 'unit-fixed.png', records, names)


def heatmaps(plan, paired, out, records):
    names_by_mode = {
        mode: [f'standard/{fx}/48000/{mode}/{case}' for fx in EFFECTS for case in STANDARD]
        for mode in ['off', 'on']
    }
    extent = max(1.0, *(abs(paired[n]['change_percent'])
                      for names in names_by_mode.values() for n in names))
    cmap = LinearSegmentedColormap.from_list('time_change', [FASTER, '#fafbfc', SLOWER])
    norm = TwoSlopeNorm(vmin=-extent, vcenter=0.0, vmax=extent)
    for mode, names in names_by_mode.items():
        values = np.array([paired[n]['change_percent'] for n in names]).reshape(8, 19)
        fig, ax = plt.subplots(figsize=(16, 5.7))
        picture = ax.imshow(values, cmap=cmap, norm=norm, aspect='auto')
        for i, fx in enumerate(EFFECTS):
            for j, case in enumerate(STANDARD):
                row = paired[f'standard/{fx}/48000/{mode}/{case}']
                value = row['change_percent']
                text = f'{value:+.2f}' if abs(value) < 1 else f'{value:+.1f}'
                text += '*' if significant(row) else ''
                color = 'white' if abs(value) / extent > 0.58 else '#20313b'
                ax.text(j, i, text, ha='center', va='center', fontsize=8, color=color)
        ax.set_xticks(range(19), [label(n) for n in STANDARD], rotation=55, ha='right', fontsize=9)
        ax.set_yticks(range(8), [TITLES[fx] for fx in EFFECTS], fontsize=11)
        ax.set_xticks(np.arange(-0.5, 19, 1), minor=True)
        ax.set_yticks(np.arange(-0.5, 8, 1), minor=True)
        ax.grid(which='minor', color='white', linewidth=0.7)
        ax.tick_params(which='minor', bottom=False, left=False)
        fig.colorbar(picture, ax=ax, fraction=0.025, pad=0.02,
                     label='Change in mean time (%)')
        fig.suptitle(f'Standard performances, effect {mode.upper()}, 48 kHz')
        fig.text(0.09, 0.025, f'N = {plan["blocks"]} paired blocks; negative = faster. '
                 f'* Holm-adjusted p < 0.05 across all {len(plan["cases"])} comparisons.\n'
                 'Each cell = mean(after - before) / mean(before) x 100; both maps share the same color scale.',
                 fontsize=9)
        fig.subplots_adjust(left=0.09, right=0.95, top=0.87, bottom=0.32)
        save(fig, out, f'standard-{mode}-heatmap.png', records, names)


def ci_caption(plan):
    return (f'N = {plan["blocks"]} paired blocks; filled dots: Holm-adjusted p < 0.05 '
            f'across all {len(plan["cases"])} comparisons.\n'
            'Bars: pointwise 95% CI of paired ns differences, scaled by the observed before mean.\n'
            'These are not simultaneous intervals or confidence intervals for a random ratio.')


def automation_figure(plan, paired, out, records):
    names = [c['name'] for c in plan['cases']
             if c['name'].startswith('standard/') and '/48000/fx/' in c['name']]
    assert len(names) == 26
    labels = [TITLES[n.split('/')[1]] + ' / ' + label(n.split('/')[-1]) for n in names]
    fig, ax = plt.subplots(figsize=(10, 10))
    forest(ax, names, paired, labels)
    fig.suptitle('Effect-parameter automation, full synthesizer, 48 kHz')
    fig.text(0.12, 0.02, ci_caption(plan), fontsize=8.7)
    fig.tight_layout(rect=(0, 0.11, 1, 0.96))
    save(fig, out, 'fx-automation.png', records, names)


def effect_figures(plan, paired, out, records):
    for fx in EFFECTS:
        off = [f'standard/{fx}/48000/off/{case}' for case in STANDARD]
        on = [f'standard/{fx}/48000/on/{case}' for case in STANDARD]
        all_names = [c['name'] for c in plan['cases'] if f'/{fx}/48000/' in c['name']]
        extras = [name for name in all_names if name not in off + on]
        assert set(off + on + extras) == set(all_names)
        height = 8.5 + 0.26 * len(extras)
        fig, axes = plt.subplot_mosaic([['off', 'on'], ['extra', 'extra']],
                                      figsize=(13.5, height),
                                      gridspec_kw={'height_ratios': [19, max(5, len(extras))]})
        for mode, names in [('off', off), ('on', on)]:
            forest(axes[mode], names, paired, [label(n.split('/')[-1]) for n in names])
            axes[mode].set_title(f'Full synthesizer: effect {mode.upper()}')
        extra_labels = []
        for name in extras:
            section = 'Unit' if name.startswith('unit/') else 'Full synth'
            extra_labels.append(section + ' / ' + label(name.split('/')[-1]))
        forest(axes['extra'], extras, paired, extra_labels)
        axes['extra'].set_title('Automation, Free/Sync modes, and component cases' if fx == 'delay'
                                else 'Additional automation and component cases')
        fig.suptitle(TITLES[fx] + ': all 48 kHz cases')
        fig.text(0.10, 0.015, ci_caption(plan), fontsize=8.7)
        fig.tight_layout(rect=(0, 0.09, 1, 0.965), h_pad=2.5, w_pad=2.5)
        save(fig, out, fx + '-cases.png', records, all_names)


def audio_figure(plan, waves, out, records):
    aggregate = []
    for fx in EFFECTS:
        rows = [waves[c['name']] for c in plan['cases'] if c['name'].split('/')[1] == fx]
        finite = [r for r in rows if r['measurement']['relative_rms_db'] is not None]
        unavailable = [r['case'] for r in rows if r['measurement']['relative_rms_db'] is None
                       and r['measurement']['max_absolute_error'] > 0]
        worst_relative = (max(finite, key=lambda r: r['measurement']['relative_rms_db'])
                          if finite and not unavailable else None)
        worst_absolute = max(rows, key=lambda r: r['measurement']['max_absolute_error'])
        aggregate.append({
            'effect': fx, 'cases': len(rows),
            'bit_identical_cases': sum(r['measurement']['bit_identical'] for r in rows),
            'zero_numeric_error_cases': sum(r['measurement']['max_absolute_error'] == 0 for r in rows),
            'relative_unavailable_nonzero_cases': unavailable,
            'rms_underflow_cases': sum(r['measurement']['error_rms'] == 0
                                      and r['measurement']['max_absolute_error'] > 0 for r in rows),
            'worst_relative_rms_db': None if worst_relative is None else worst_relative['measurement']['relative_rms_db'],
            'worst_relative_case': None if worst_relative is None else worst_relative['case'],
            'max_absolute_error': worst_absolute['measurement']['max_absolute_error'],
            'max_absolute_case': worst_absolute['case'],
        })
    fig, axes = plt.subplots(1, 2, figsize=(12, 5.4), sharey=True)
    relative = [r['worst_relative_rms_db'] for r in aggregate if r['worst_relative_rms_db'] is not None]
    low = min(-100.0, 20 * math.floor(min(relative) / 20) - 10) if relative else -120.0
    axes[0].set_xlim(low, -60)
    axes[0].axvline(-80, color=SLOWER, linestyle='--', linewidth=1.2, label='-80 dB limit')
    positive = [r['max_absolute_error'] for r in aggregate if r['max_absolute_error'] > 0]
    absolute_low = 10 ** (math.floor(math.log10(min(positive))) - 1) if positive else 1e-16
    absolute_high = 10 ** (math.ceil(math.log10(max(positive))) + 1) if positive else 1e-3
    axes[1].set_xscale('log')
    axes[1].set_xlim(absolute_low, absolute_high)
    for i, row in enumerate(aggregate):
        db, absolute = row['worst_relative_rms_db'], row['max_absolute_error']
        exact = row['bit_identical_cases'] == row['cases']
        zero_text = 'all bit-identical' if exact else 'zero numeric error'
        if db is None:
            text = 'RMS ratio unavailable' if row['relative_unavailable_nonzero_cases'] else zero_text
            axes[0].text(0.03, i, text, transform=axes[0].get_yaxis_transform(), va='center', fontsize=9)
        else:
            axes[0].plot(db, i, 'o', color=FASTER)
            axes[0].annotate(f'{db:.1f} dB', (db, i), xytext=(5, 0), textcoords='offset points', va='center', fontsize=8)
        if absolute == 0:
            axes[1].text(0.03, i, zero_text, transform=axes[1].get_yaxis_transform(), va='center', fontsize=9)
        else:
            axes[1].plot(absolute, i, 'o', color='#405a8d')
            axes[1].annotate(f'{absolute:.2e}', (absolute, i), xytext=(5, 0), textcoords='offset points', va='center', fontsize=8)
    labels = [f'{TITLES[r["effect"]]}  ({r["bit_identical_cases"]}/{r["cases"]} exact)' for r in aggregate]
    axes[0].set_yticks(range(8), labels, fontsize=10)
    axes[0].set_ylim(7.6, -0.6)
    axes[0].set_xlabel('Largest error RMS / reference RMS (dB)')
    axes[1].set_xlabel('Largest absolute sample error (amplitude, log scale)')
    axes[0].legend(loc='lower right', fontsize=8)
    for ax in axes:
        ax.grid(axis='x', alpha=0.2)
        ax.spines[['top', 'right']].set_visible(False)
    fig.suptitle('Audio error: worst case per effect')
    fig.text(0.10, 0.025, 'Measured 4 s segment; maxima across all registered rates, modes, and cases.\n'
             'Exact = bit-identical before/after waveform. Zero errors and unavailable RMS ratios are labelled separately.', fontsize=9)
    fig.tight_layout(rect=(0, 0.12, 1, 0.94))
    save(fig, out, 'audio-error.png', records, [c['name'] for c in plan['cases']])
    (out / 'audio-error-summary.json').write_text(json.dumps(aggregate, indent=2) + '\n')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--result', type=Path, required=True)
    parser.add_argument('--audio', type=Path, required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    result, audio, out = args.result.resolve(), args.audio.resolve(), args.out.resolve()
    plan, paired, summaries, waves = load_complete(result, audio)
    # 終了判定後にのみ描画ライブラリを読み込む。既存の検証環境を使用する。
    global plt, np, t, LinearSegmentedColormap, TwoSlopeNorm
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    import numpy as np
    from scipy.stats import t
    from matplotlib.colors import LinearSegmentedColormap, TwoSlopeNorm
    plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 10, 'axes.titleweight': 'bold'})
    out.mkdir(parents=True, exist_ok=True)
    records = []
    unit_figure(plan, paired, summaries, out, records)
    heatmaps(plan, paired, out, records)
    automation_figure(plan, paired, out, records)
    effect_figures(plan, paired, out, records)
    audio_figure(plan, waves, out, records)
    inputs = {p.name: sha(p) for p in [result / 'complete.json', result / 'plan.json',
              result / 'statistics.json', result / 'comparisons.json', audio]}
    manifest = {'generator_sha256': sha(Path(__file__)), 'input_sha256': inputs,
                'blocks': plan['blocks'], 'holm_family': len(plan['cases']),
                'percentage_ci': 'paired difference CI in ns divided by observed before mean; pointwise, not simultaneous',
                'figures': records}
    (out / 'figures.json').write_text(json.dumps(manifest, indent=2) + '\n')
    print(json.dumps({'figures': len(records), 'out': str(out), 'blocks': plan['blocks']}))


if __name__ == '__main__':
    main()
