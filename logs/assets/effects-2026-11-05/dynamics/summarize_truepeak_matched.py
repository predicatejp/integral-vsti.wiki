#!/usr/bin/env python3
from pathlib import Path
import os,json
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results/truepeak-matched';os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results/mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.load(open(ROOT/'results/DX07-performance.json'));stats=j['analysis']['summaries'];rows=j['analysis']['comparisons'];fig,ax=plt.subplots(figsize=(11,4));x=np.arange(len(rows));width=.36
for i,key,label in [(0,'reference','Sample detector'),(1,'candidate','ITU 4x sidechain')]:
 ids=[r[key]for r in rows];ax.bar(x+(i-.5)*width,[stats[k]['mean']for k in ids],width,yerr=[2.262157*stats[k]['sd']/np.sqrt(10)for k in ids],capsize=3,label=label)
ax.set_xticks(x,[r['reference'].split('.')[-1]+' / '+r['reference'].split('.')[-2]+' ms'for r in rows]);ax.set(ylabel='ns / stereo frame',title='DX07: matched +6 dB input gain, 10 blocks, mean and 95% CI');ax.legend();ax.grid(axis='y',alpha=.2);fig.tight_layout();fig.savefig(OUT/'cpu.png',dpi=160);plt.close(fig)
text='''## CPU結果（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

15条件を各ブロック内で無作為化した10ブロック、5秒cooldown、seed2026110507。準備2秒、測定4秒分、burn-inは実時間10ms以上かつ全区間1周以上。全6ペアをHolm補正した。

![Gainを統一したCPU費用](../../results/truepeak-matched/cpu.png)

| 条件 | sample ns/frame | 4倍検出 ns/frame | 比率 | 差95%CI | Holm p |
|---|---:|---:|---:|---|---:|
'''
for c in rows:
 r=stats[c['reference']]['mean'];a=stats[c['candidate']]['mean'];text+=f"| {c['reference'].split('.')[-1]} / {c['reference'].split('.')[-2]}ms | {r:.3f} | {a:.3f} | {c['mean_ratio']:.3f} | [{c['ci95'][0]:+.3f}, {c['ci95'][1]:+.3f}] | {c['p_holm']:.3g} |\n"
text+='''
Sample検出は9.21〜9.58ns/frame、4倍検出は23.69〜24.31ns/frameで、比率2.48〜2.64だった。全6条件で処理時間の増加を検出した。これは同じInput Gain・ceiling・releaseの下で、検出精度と6sampleの整列遅延を増やす費用である。共有bypassは約0.44〜0.47ns/frameで、差し引いていない。

[全試行・環境・検定・実効設定](../../results/DX07-performance.json)、[図表生成](../../summarize_truepeak_matched.py)。DX02の設定差を含む比較を保持し、検出方式のCPU費用を判断する際は本表を使う。
'''
p=ROOT/'manuscripts/limiter/TruePeakMatched.md';s=p.read_text();marker='## CPU結果';s=s[:s.index(marker)].rstrip()+'\n'if marker in s else s;p.write_text(s+'\n'+text)
