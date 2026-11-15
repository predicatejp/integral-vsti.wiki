from pathlib import Path
import json
import sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

R = Path(__file__).resolve().parent / (sys.argv[1] if len(sys.argv) > 1 else 'stage2')
rows = json.loads((R / 'comparison-summary.json').read_text())
for effect in ['reverb', 'eq']:
    selected = [r for r in rows if r['profile'] == 'performance' and r['candidate'].startswith(effect)]
    if not selected:
        continue
    figure, axes = plt.subplots(1, 2, figsize=(11, max(3.6, .36*len(selected)+1)),
                                gridspec_kw={'width_ratios':[1.25, 1]})
    labels = [r['candidate'].replace(effect+'-', '').replace('ring-', '')+' / '+r['mode'] for r in selected]
    y = np.arange(len(selected))
    before = np.array([r['before']['mean'] for r in selected])
    after = np.array([r['after']['mean'] for r in selected])
    axes[0].barh(y-.16, before, .3, label='First candidate', color='#708caa')
    axes[0].barh(y+.16, after, .3, label='Additional change', color='#299275')
    axes[0].set_xlabel('Mean ns / stereo frame')
    axes[0].legend(fontsize=9)
    delta = np.array([r['difference']['mean'] for r in selected])
    ci = np.array([r['difference_ci95'] for r in selected])
    axes[1].errorbar(delta, y, xerr=np.vstack([delta-ci[:,0],ci[:,1]-delta]),
                     fmt='o', capsize=3, color='#235f50')
    axes[1].axvline(0, color='gray', lw=1)
    axes[1].set_xlabel('Paired difference, ns / stereo frame\n(pointwise 95% CI; lower is faster)')
    for ax in axes:
        ax.set_yticks(y, labels)
        ax.invert_yaxis()
        ax.grid(axis='x', alpha=.2)
    figure.suptitle(effect.title()+': additional small changes, exploratory 10-block comparison')
    figure.tight_layout()
    for extension in ['png', 'svg']:
        figure.savefig(R/(effect+'-stage2.'+extension), dpi=160)
    plt.close(figure)
selected = [r for r in rows if r['profile'] == 'high-rate']
if selected:
    figure, ax = plt.subplots(figsize=(9,4))
    names = sorted({r['candidate'] for r in selected})
    for name in names:
        subset = sorted((r for r in selected if r['candidate']==name), key=lambda r:r['rate'])
        ax.plot([r['rate']/1000 for r in subset], [r['percent_change'] for r in subset],
                 marker='o', label=name.replace('reverb-ring-', ''))
    ax.axhline(0, color='gray', lw=1)
    ax.set_xticks([48,192,384])
    ax.set_xlabel('Sample rate (kHz)')
    ax.set_ylabel('Mean CPU change vs original 8-line f64 (%)')
    ax.set_title('Reverb: ring layout at higher rates (exploratory, 10 blocks)')
    ax.grid(alpha=.2)
    ax.legend()
    figure.tight_layout()
    for extension in ['png', 'svg']:
        figure.savefig(R/('reverb-high-rate.'+extension), dpi=160)
    plt.close(figure)
