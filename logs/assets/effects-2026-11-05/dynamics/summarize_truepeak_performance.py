#!/usr/bin/env python3
from pathlib import Path
import json,os
ROOT=Path(__file__).resolve().parent;os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.load(open(ROOT/'results'/'DX02-performance.json'));stats=j['analysis']['summaries'];rows=[]
for delay in [1,5]:
 for signal in ['bass','pad','drums']:
  ref=f'limit.box.max.{delay}.{signal}';cand=f'tp.itu.max.{delay}.{signal}';c=next(v for v in j['analysis']['comparisons']if v['reference']==ref and v['candidate']==cand);rows.append((delay,signal,ref,cand,c))
fig,ax=plt.subplots(figsize=(10,4));x=np.arange(len(rows));width=.36
for i,side in enumerate([2,3]):
 ids=[r[side]for r in rows];ax.bar(x+(i-.5)*width,[stats[k]['mean']for k in ids],width,yerr=[stats[k]['sd']*2.262157/np.sqrt(10)for k in ids],capsize=3,label='Sample detector'if i==0 else'4x ITU-coefficient detector')
ax.set_xticks(x,[f'{r[1]} / {r[0]} ms'for r in rows]);ax.set(ylabel='ns / stereo frame',title='DX02: 10 blocks, mean and 95% CI, 48 kHz / 256 frames');ax.legend();ax.grid(axis='y',alpha=.2);fig.tight_layout();fig.savefig(ROOT/'results'/'truepeak-audio'/'cpu.png',dpi=160);plt.close(fig)
text='''## CPU費用（DX02の設定差を含む記録）

DX02のfactory条件を監査すると、sample側のInput Gainは+6dB、4倍sidechain側は0dBだった。以下はその条件での元記録として保持する。音響renderは両側に同じパラメーターを明示適用している。CPU追加費用は[入力Gainを統一したDX07](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-Matched-2026-11-05)で再評価する。

同じDX02 binaryにsample検出のBox referenceと4倍sidechainを実装し、3信号×2先読み長を比較した。10ブロック、各ブロック内15条件の順序を無作為化、5秒cooldown、48kHz/256frames/4秒分、CPU0固定。seedは2026110502。6比較を1族としてHolm補正した。全出力を書き込む共通bypassは約0.45〜0.46ns/frameで、表から差し引いていない。

![CPU費用](../../results/truepeak-audio/cpu.png)

| 信号 / lookahead | sample | 4倍sidechain | 比率 | 対応差95%CI | Holm p |
|---|---:|---:|---:|---|---:|
'''
for delay,signal,ref,cand,c in rows:text+=f"| {signal} / {delay}ms | {stats[ref]['mean']:.3f} | {stats[cand]['mean']:.3f} | {c['mean_ratio']:.3f} | [{c['ci95'][0]:.3f}, {c['ci95'][1]:.3f}] | {c['p_holm']:.3g} |\n"
text+='''
単位はns/stereo frame。4倍sidechainは約23.7〜24.1ns/frame、sample検出は約9.2〜9.7ns/frameだった。これは検出方式とInput Gainが共に異なる条件の費用である。追加費用の同条件比較には[DX07](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-Matched-2026-11-05)を使う。24ns/frameは48kHzの1インスタンスで、計測対象DSPだけなら1論理CPUの約0.115%に相当する計算量である。実ホスト全体のCPU表示とは分けて扱う。

DX02は共有coreの検出値入力を分離し、未使用heapを省いた試作である。117条件で初回coreとbit一致を確認した。初回DX01とはbinaryの構成も異なり、DX02内部にもInput Gainの差がある。追加費用の同条件比較にはDX07を使う。

4相×12個の係数は論理的に384bytesの共有定数。状態・delay・queueの実容量は各試行JSONのstate_bytesへ記録し、共有入出力配列とコードのサイズを加算していない。

[全試行・環境・検定](../../results/DX02-performance.json)、[固定plan](../../performance-truepeak-plan.json)、[図表生成](../../summarize_truepeak_performance.py)。

'''
p=ROOT/'manuscripts'/'limiter'/'TruePeak.md';s=p.read_text();marker='## CPU費用';
if marker in s:s=s[:s.index(marker)].rstrip()+'\n'
s+='\n'+text;p.write_text(s)
