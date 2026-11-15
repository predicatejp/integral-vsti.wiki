#!/usr/bin/env python3
from pathlib import Path
import os,json
ROOT=Path(__file__).resolve().parent
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
SIGNALS=['bass','pad','drums']
def publish(study,folder,page,methods,ids,caption):
 j=json.load(open(ROOT/'results'/f'{study}-performance.json'));stats=j['analysis']['summaries'];fig,axs=plt.subplots(1,len(SIGNALS),figsize=(13,4),sharey=True)
 for ax,signal in zip(axs,SIGNALS):
  keys=[ids(m,signal)for m in methods];x=np.arange(len(keys));ax.bar(x,[stats[k]['mean']for k in keys],yerr=[2.262157*stats[k]['sd']/np.sqrt(10)for k in keys],capsize=2);ax.set_xticks(x,methods,rotation=45,ha='right');ax.set_title(signal);ax.grid(axis='y',alpha=.2)
 axs[0].set_ylabel('ns / stereo frame');fig.suptitle(f'{study}: 10 blocks, mean and 95% CI, 48 kHz / 256 frames');fig.tight_layout();fig.savefig(ROOT/'results'/folder/'cpu.png',dpi=160);plt.close(fig)
 text='## CPU費用（初回10ms以上のburn-in）\n\n同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。\n\n'+caption+'\n\n'+f'![処理時間](../../results/{folder}/cpu.png)\n\n| 比較 | 対応差平均 (ns/frame) | 対応差95%CI | Holm p |\n|---|---:|---|---:|\n'
 for c in j['analysis']['comparisons']:
  text+=f"| {c['reference']} → {c['candidate']} | {c['difference']['mean']:+.4f} | [{c['ci95'][0]:+.4f}, {c['ci95'][1]:+.4f}] | {c['p_holm']:.3g} |\n"
 text+=f'\n差はcandidate−reference、正は処理時間の増加。全測定値・各sideの統計・t値・自由度・順序は[元JSON](../../results/{study}-performance.json)へ保存した。[図表生成](../../summarize_followup_performance.py)。\n'
 path=ROOT/'manuscripts'/'compressor'/page;s=path.read_text();marker='## CPU費用';s=s[:s.index(marker)].rstrip()+'\n'if marker in s else s;path.write_text(s+'\n'+text)
publish('DX03','compressor-followup','Calibrated.md',['peaklog','peaklinear','rmsiir','rmswindow','gainlinear','decoupled'],lambda m,s:f'comp.{m}.max.matched.{s}', '基準音の減衰を揃えた6方式と、C1/C6の同じcontrolsでの比較を含む27条件を10ブロックで無作為順に実行した。seed2026110503、5秒cooldown。24比較を1族としてHolm補正した。C6のC1に対する追加費用は、校正済み条件で0.552〜0.700ns/frame、同一controlsで0.777〜0.906ns/frameで、6比較とも有意だった。図は校正済み6方式、表は事前登録した全24比較を示す。共有bypassは差し引かない。[固定plan](../../performance-compressor-followup-plan.json)。')
# Stereo link displays IIR and window separately to avoid a misleading averaged bar.
j=json.load(open(ROOT/'results/DX04-performance.json'));stats=j['analysis']['summaries'];fig,axs=plt.subplots(2,3,figsize=(13,7),sharey=True);links=['max','after','energy','independent']
for row,method in enumerate(['rmsiir','rmswindow']):
 for ax,signal in zip(axs[row],SIGNALS):
  keys=[f'comp.{method}.{link}.{signal}'for link in links];ax.bar(range(4),[stats[k]['mean']for k in keys],yerr=[2.262157*stats[k]['sd']/np.sqrt(10)for k in keys],capsize=2);ax.set_xticks(range(4),links,rotation=30);ax.set_title(f'{method} / {signal}');ax.grid(axis='y',alpha=.2)
 axs[row,0].set_ylabel('ns / stereo frame')
fig.suptitle('DX04: 10 blocks, mean and 95% CI, 48 kHz / 256 frames');fig.tight_layout();fig.savefig(ROOT/'results/stereo-link/cpu.png',dpi=160);plt.close(fig)
text='''## CPU費用（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

RMS2方式×4link×3入力とbypass3を同じbinaryで比較した。10ブロック、5秒cooldown、各ブロック内27条件を無作為化、seed2026110504。全18比較をHolm補正した。

![左右連動位置の費用](../../results/stereo-link/cpu.png)

RMS IIRのmax-afterはmax-beforeに対し、Bassで+0.115ns/frame（Holm p=0.0253）、PadとDrumsでは有意差を検出しなかった。窓RMSでは+0.945〜1.171ns/frameとなり、3入力とも有意だった。左右別の検出状態を維持する費用と、gain computerを共有する効果を分けて読める。independentではgain computerとARも左右別になる。

| 比較 | 対応差平均 (ns/frame) | 対応差95%CI | Holm p |
|---|---:|---|---:|
'''
for c in j['analysis']['comparisons']:text+=f"| {c['reference']} → {c['candidate']} | {c['difference']['mean']:+.4f} | [{c['ci95'][0]:+.4f}, {c['ci95'][1]:+.4f}] | {c['p_holm']:.3g} |\n"
text+='\n差はcandidate−reference、正は処理時間の増加。共有bypassは差し引かない。[全試行・統計・環境](../../results/DX04-performance.json)、[固定plan](../../performance-stereo-link-plan.json)、[図表生成](../../summarize_followup_performance.py)。\n'
p=ROOT/'manuscripts/compressor/StereoLink.md';s=p.read_text();marker='## CPU費用';s=s[:s.index(marker)].rstrip()+'\n'if marker in s else s;p.write_text(s+'\n'+text)
