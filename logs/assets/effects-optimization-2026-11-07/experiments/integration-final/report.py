#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import collections,json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
D=Path(__file__).resolve().parent
rows=json.loads((D/'result/comparisons.json').read_text())
for fx in ['delay','reverb','chorus','flanger','phaser','eq','limiter']:
 fig,axes=plt.subplots(1,2,figsize=(15,7),layout='constrained')
 for ax,ref in zip(axes,['original','round2']):
  subset=[x for x in rows if x['name'].startswith(f'{ref}/standard/{fx}/')]
  for i,x in enumerate(subset):
   m=x['change_percent'];lo=x['ci95_low']/x['before_mean']*100;hi=x['ci95_high']/x['before_mean']*100
   col={'faster':'#128563','slower':'#c76b21','not_detected':'#78868b'}[x['classification']]
   ax.errorbar(m,i,xerr=[[max(0,m-lo)],[max(0,hi-m)]],fmt='o',color=col,markerfacecolor='white' if x['classification']=='not_detected' else col,capsize=2)
  ax.set_yticks(range(len(subset)),['/'.join(x['name'].split('/')[3:]) for x in subset],fontsize=8);ax.invert_yaxis();ax.axvline(0,color='#333',lw=.8);ax.set_title('vs '+ref);ax.set_xlabel('Time change (%)');ax.grid(axis='x',alpha=.2)
 fig.suptitle(fx+' : block bypass / limiter state order')
 fig.supxlabel(f'N=10 paired blocks, 100 ms + 1 full render burn-in, 5 s cooldown. Pointwise 95% CI; filled: Holm p<0.05 ({len(rows)} comparisons).',fontsize=9)
 fig.savefig(D/f'{fx}-cpu.png',dpi=150);plt.close(fig)
 summary=collections.Counter(x['classification'] for x in rows if x['name'].startswith(f'original/standard/{fx}/'))
 print(fx,dict(summary),flush=True)
lines=['# ブロック単位のバイパスとLimiter配置の追加比較','','課題は単体DSP短縮が音源全体の全条件へ伝わらず、Off時等で悪化が残ること。6FXはClipper=NoneかつFX-Offの後段ループだけを短縮し、Limiterはu32版にC順・FX末尾を重ねる。条件は初回/2回目の有意増加点すべてと、Sine・位相変調・無音・コード・音量操作の代表条件。元draftとround2の両方を同じ無作為化計画へ入れる。','','|比較|元 ns/frame|候補 ns/frame|差 ns/frame|変化率|t (df)|Holm p|','|---|---:|---:|---:|---:|---:|---:|']
for x in rows:lines.append(f"|`{x['name']}`|{x['before_mean']:.4f}|{x['after_mean']:.4f}|{x['difference_mean']:+.4f}|{x['change_percent']:+.3f}%|{x['t']:.3f} ({x['df']})|{x['p_holm']:.3g}|")
(D/'RESULTS.md').write_text('\n'.join(lines)+'\n')
