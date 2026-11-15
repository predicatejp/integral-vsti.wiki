#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Small deterministic audio-only experiment; no performance measurements."""
import hashlib
import json
import os
from pathlib import Path
import platform
import sys

HERE = Path(__file__).resolve().parent
OUT = HERE / "results"
os.environ.setdefault("MPLCONFIGDIR", str(OUT / "mplconfig"))
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

P = 64
RATE = 48000
IR_LENGTH = 1153
TOLERANCE = 1e-12
TAPS = {0: 1., 63: .5, 67: -.375, 131: .25, 197: -.125,
        321: .0625, 1027: .03125, 1152: -.015625}


def summary(error, n0):
    positions = np.flatnonzero(np.abs(error) > TOLERANCE)
    return dict(max_abs=float(np.max(np.abs(error))),
                rms=float(np.sqrt(np.mean(error * error))),
                first_relative_sample=int(positions[0] - n0) if len(positions) else None,
                last_relative_sample=int(positions[-1] - n0) if len(positions) else None,
                exceeding_samples=int(len(positions)))


def upola(x, h0, h1, alpha):
    """Shared FDL, one interpolated IR, and the unchanged prior overlap tail."""
    partitions = (len(h0) + P - 1) // P
    pad = partitions * P - len(h0)
    spectra = [np.fft.rfft(np.pad(h, (0, pad)).reshape(partitions, P), n=2*P)
               for h in (h0, h1)]
    xs = np.fft.rfft(x.reshape(-1, P), n=2*P)
    y = np.zeros_like(x)
    prediction = np.zeros_like(x)
    tail = np.zeros(P)
    old_tails = [np.zeros(P), np.zeros(P)]
    old_alpha = 0.
    local_residual = 0.
    for m in range(len(xs)):
        am = float(alpha[m * P])
        ym = np.zeros(P + 1, dtype=np.complex128)
        yi = [np.zeros(P + 1, dtype=np.complex128) for _ in range(2)]
        for part in range(min(partitions, m + 1)):
            history = xs[m - part]
            hm = (1. - am) * spectra[0][part] + am * spectra[1][part]
            ym += history * hm
            for i in range(2):
                yi[i] += history * spectra[i][part]
        u = np.fft.irfft(ym, n=2*P)
        ui = [np.fft.irfft(v, n=2*P) for v in yi]
        local_residual = max(local_residual, float(np.max(np.abs(
            u - ((1. - am) * ui[0] + am * ui[1])))))
        region = slice(m*P, (m+1)*P)
        y[region] = u[:P] + tail
        prediction[region] = (old_alpha - am) * (old_tails[1] - old_tails[0])
        tail = u[P:].copy()
        old_tails = [v[P:].copy() for v in ui]
        old_alpha = am
    return y, prediction, local_residual


def generate_case(kind, offset, length):
    n0 = 4*P + offset
    count = ((n0 + max(IR_LENGTH, length) + 2*P + P - 1) // P) * P
    h0 = np.zeros(IR_LENGTH)
    for tap, value in TAPS.items():
        h0[tap] = value
    h1 = h0.copy()
    if kind == "different":
        h1[1:] *= -1.
    x = np.zeros(count)
    x[n0 - 1] = .25
    n = np.arange(count)
    alpha = np.clip((n - n0) / length, 0., 1.)
    held_alpha = alpha[(n // P) * P]
    y0 = np.convolve(x, h0)[:count]
    y1 = np.convolve(x, h1)[:count]
    sample = (1. - alpha) * y0 + alpha * y1
    held = (1. - held_alpha) * y0 + held_alpha * y1
    xpost = x.copy()
    xpost[:n0] = 0.
    cold_y1 = np.convolve(xpost, h1)[:count]
    cold = (1. - alpha) * y0 + alpha * cold_y1
    ola, ola_prediction, linear_residual = upola(x, h0, h1, alpha)
    hold_prediction = (held_alpha - alpha) * (y1 - y0)
    cold_prediction = alpha * (cold_y1 - y1)
    residuals = dict(
        ifft_linearity=linear_residual,
        ola_tail_formula=float(np.max(np.abs(ola - held - ola_prediction))),
        hold_formula=float(np.max(np.abs(held - sample - hold_prediction))),
        cold_formula=float(np.max(np.abs(cold - sample - cold_prediction))))
    assert max(residuals.values()) < TOLERANCE, residuals
    if kind == "identical":
        assert np.array_equal(sample, y0) and np.array_equal(held, y0)
        assert np.max(np.abs(ola - y0)) < TOLERANCE
    arrays = dict(x=x, h0=h0, h1=h1, alpha=alpha, held_alpha=held_alpha,
                  y0=y0, y1=y1, sample_output=sample, held_output=held,
                  spectrum_only=ola, cold_new=cold, ola_prediction=ola_prediction,
                  hold_prediction=hold_prediction, cold_prediction=cold_prediction)
    row = dict(ir_pair=kind, offset=offset, fade_samples=length, n0=n0, frames=count,
               input_impulse_sample=n0-1, input_peak=.25, residuals=residuals,
               errors=dict(hold=summary(held-sample, n0),
                           ola_tail=summary(ola-held, n0),
                           spectrum_total=summary(ola-sample, n0),
                           cold=summary(cold-sample, n0)))
    return row, arrays


def plot_representative(arrays, row):
    n0 = row['n0']
    time = np.arange(len(arrays['x'])) - n0
    selected = (time >= -2) & (time <= 340)
    t = time[selected]
    fig, axes = plt.subplots(3, 1, figsize=(12, 9), sharex=True)
    axes[0].plot(t, arrays['alpha'][selected], label='Sample alpha')
    axes[0].step(t, arrays['held_alpha'][selected], where='post', label='Block-held alpha')
    axes[0].set(ylabel='New IR weight', ylim=(-.05, 1.05))
    for name, label, marker in [('sample_output', 'Full-history sample output fade', 'o'),
                                ('held_output', 'Full-history held output fade', 'x'),
                                ('spectrum_only', 'H interpolation + previous OLA tail', '+'),
                                ('cold_new', 'New history empty at trigger', 's')]:
        values = arrays[name][selected]
        significant = np.abs(values) > TOLERANCE
        axes[1].plot(t, values, lw=.6, alpha=.6)
        axes[1].scatter(t[significant], values[significant], marker=marker, s=45, label=label)
    axes[1].set(ylabel='Output amplitude')
    error = arrays['spectrum_only'] - arrays['held_output']
    axes[2].plot(t, error[selected], label='Measured: UPOLA minus held output')
    axes[2].plot(t, arrays['ola_prediction'][selected], '--', label='Analytic prior-tail difference')
    axes[2].set(ylabel='OLA history error', xlabel='Sample relative to trigger\nInput-aligned sample indices (offline block calculation)')
    for ax in axes:
        ax.grid(alpha=.2)
        ax.legend(fontsize=8, loc='best')
    fig.suptitle('RV16: impulse immediately before IR transition; P=64, offset=31, fade=64\n'
                 '48 kHz, f64, input peak 0.25; sparse IR pair with opposite delayed taps')
    fig.tight_layout()
    fig.savefig(OUT / 'impulse-transition.png', dpi=140)
    plt.close(fig)


def plot_errors(rows):
    fig, axes = plt.subplots(2, 2, figsize=(13, 7), sharex=True)
    conditions = [(l, o) for l in (64, 1024) for o in (0, 31, 63)]
    names = [('hold', 'Block quantization: held − sample fade'),
             ('ola_tail', 'Stored tail: UPOLA − held output'),
             ('spectrum_total', 'Combined: UPOLA − sample fade'),
             ('cold', 'Lost history: cold new − sample fade')]
    x = np.arange(6)
    for ax, (key, title) in zip(axes.flat, names):
        for kind, delta, color in [('different', -.18, '#277da1'), ('identical', .18, '#f8961e')]:
            values = [next(r for r in rows if r['ir_pair']==kind and r['offset']==o
                           and r['fade_samples']==l)['errors'][key]['max_abs'] for l, o in conditions]
            ax.bar(x + delta, values, width=.34, color=color, label=kind + ' IR pair')
            for p, value in zip(x+delta, values):
                ax.annotate(f'{value:.3g}', (p, value), xytext=(0, 3), textcoords='offset points',
                            ha='center', va='bottom', fontsize=7, rotation=90)
        ax.set(title=title, ylabel='Maximum absolute error',
               xticks=x, xticklabels=[f'L={l}\no={o}' for l, o in conditions])
        ax.margins(y=.35)
        ax.grid(axis='y', alpha=.2)
        ax.legend(fontsize=8)
    fig.suptitle('RV16: same input/level, 12 predetermined conditions\n'
                 'All maxima include FFT rounding; temporal differences use threshold 1e−12')
    fig.tight_layout()
    fig.savefig(OUT / 'transition-error-summary.png', dpi=140)
    plt.close(fig)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    packed = {}
    representative = None
    for kind in ('different', 'identical'):
        for length in (64, 1024):
            for offset in (0, 31, 63):
                row, arrays = generate_case(kind, offset, length)
                rows.append(row)
                key = f'{kind}_l{length}_o{offset}'
                packed.update({key+'_'+name: value for name, value in arrays.items()})
                if (kind, length, offset) == ('different', 64, 31):
                    representative = (arrays, row)
    result = dict(rate=RATE, partition=P, fft_length=2*P, ir_length=IR_LENGTH,
                  time_alignment='Input-aligned sample indices (offline block calculation)',
                  difference_threshold=TOLERANCE,
                  cases=rows, all_formulas_pass=True)
    (OUT/'metrics.json').write_text(json.dumps(result, indent=2)+'\n')
    np.savez_compressed(OUT/'waveforms.npz', **packed)
    plot_representative(*representative)
    plot_errors(rows)
    metadata = dict(python=sys.version, numpy=np.__version__, matplotlib=matplotlib.__version__,
                    platform=platform.platform(), precision='f64', cpu_affinity=sorted(os.sched_getaffinity(0)),
                    fp_environment='Inherited; no near-subnormal inputs or tails in this experiment.',
                    source_sha256={p.name:hashlib.sha256(p.read_bytes()).hexdigest()
                                   for p in sorted(HERE.glob('*.py'))})
    (OUT/'metadata.json').write_text(json.dumps(metadata, indent=2)+'\n')
    print(json.dumps(dict(cases=len(rows), max_formula_residual=max(
        max(r['residuals'].values()) for r in rows), all_formulas_pass=True)))


if __name__ == '__main__':
    main()
