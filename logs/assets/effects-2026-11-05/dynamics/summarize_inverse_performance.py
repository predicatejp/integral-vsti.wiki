#!/usr/bin/env python3
from pathlib import Path
import json,os
ROOT=Path(__file__).resolve().parent;os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results/mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.load(open(ROOT/'results/DX05-performance.json'));stats=j['analysis']['summaries'];methods=['box','triangle','invbox','invtriangle'];signals=['bass','pad','drums'];fig,axs=plt.subplots(2,3,figsize=(13,7),sharey=True)
for row,delay in enumerate([1,5]):
 for ax,signal in zip(axs[row],signals):
  keys=[f'limit.{m}.max.{delay}.{signal}'for m in methods];ax.bar(range(4),[stats[k]['mean']for k in keys],yerr=[2.262157*stats[k]['sd']/np.sqrt(10)for k in keys],capsize=3,color=['#3b795f','#75a58e','#d08039','#e6ae73']);ax.set_xticks(range(4),methods,rotation=30);ax.set_title(f'{signal} / {delay} ms');ax.grid(axis='y',alpha=.2)
 axs[row,0].set_ylabel('ns / stereo frame')
fig.suptitle('DX05: 10 blocks, mean and 95% CI; all observed trials retained');fig.tight_layout();fig.savefig(ROOT/'results/inverse-limiter/cpu.png',dpi=160);plt.close(fig)
fig,ax=plt.subplots(figsize=(9,4));key='limit.invtriangle.max.1.bass';values=[]
for b in j['blocks']:values.append(next(r['measurement']['ns_per_frame']for r in b['runs']if r['job_id']==key))
ax.plot(range(1,11),values,'o-');ax.set(xlabel='Block',ylabel='ns / stereo frame',title='Inverse Triangle, 1 ms, Bass: every preregistered trial');ax.grid(alpha=.2);fig.tight_layout();fig.savefig(ROOT/'results/inverse-limiter/outlier-all-trials.png',dpi=160);plt.close(fig)
text='''## CPU費用（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

3信号×4方式×2先読み長とbypass3の27条件を10ブロックで測った。48kHz/256frames、準備2秒、測定4秒分、10ms以上のburn-in、ブロック間5秒、seed2026110505。Input Gainは両方式とも+6dB、ceiling−1dB、release100ms。18比較をHolm補正した。

![処理時間](../../results/inverse-limiter/cpu.png)

逆振幅方式が振幅方式より速いという結果は得られなかった。Inverse Boxは対応するBoxに対し、平均で約0.106〜0.256ns/frame増加した。6条件中4条件で有意な増加だった。Inverse Triangleは5条件で約0.192〜0.361ns増加、残るBass/1msは平均+1.670nsと広い区間になった。この差は検出・回復曲線も変わる方式間の費用である。

![大きい値を含む全10試行](../../results/inverse-limiter/outlier-all-trials.png)

Bass/1ms/Inverse Triangleは10試行のうち1試行が24.183ns/frameとなり、平均11.476、中央値10.060、SD4.469nsだった。事前固定した10試行を全て残し、この条件の対応比較では有意差を検出しなかった。都合のよい値への差し替えや試行除外は行わない。

| 比較 | 平均差ns/frame | 対応差95%CI | Holm p |
|---|---:|---|---:|
'''
for c in j['analysis']['comparisons']:text+=f"| {c['reference']} → {c['candidate']} | {c['difference']['mean']:+.4f} | [{c['ci95'][0]:+.4f}, {c['ci95'][1]:+.4f}] | {c['p_holm']:.3g} |\n"
text+='\n差はcandidate−reference。共有bypassは差し引かない。[全試行・順序・統計](../../results/DX05-performance.json)、[固定plan](../../performance-inverse-limiter-plan.json)、[図表生成](../../summarize_inverse_performance.py)。\n'
p=ROOT/'manuscripts/limiter/InverseDomain.md';s=p.read_text();marker='## CPU費用';s=s[:s.index(marker)].rstrip()+'\n'if marker in s else s;p.write_text(s+'\n'+text)
