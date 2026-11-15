#!/usr/bin/env python3
from pathlib import Path
import json,os
ROOT=Path(__file__).resolve().parent;os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.load(open(ROOT/'results'/'truepeak-audio'/'metrics.json'));rows=j['limiter_tests'];signals=['quarter-rate','high-tone','low-high','hf-burst','multitone'];out=ROOT/'results'/'truepeak-audio'
fig,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,delay in zip(axs,[1,5]):
 selected=[v for v in rows if v['detector']=='itu4'and v['lookahead_ms']==delay and v['margin_db']==0];x=np.arange(len(signals));ax.bar(x-.18,[v['true_above_nominal_db']for v in selected],.36,label='Steady / isolated burst');ax.bar(x+.18,[v['onset_above_nominal_db']for v in selected],.36,label='Including onset');ax.set_xticks(x,signals,rotation=25,ha='right');ax.axhline(0,color='k',ls=':');ax.set_title(f'4x sidechain, lookahead {delay} ms');ax.legend(fontsize=8);ax.grid(axis='y',alpha=.2)
axs[0].set_ylabel('Reconstructed 64x peak above nominal ceiling (dB)');fig.tight_layout();fig.savefig(out/'limiter-onset.png',dpi=160);plt.close(fig)
fig,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,delay in zip(axs,[1,5]):
 for name in signals:
  selected=[v for v in rows if v['detector']=='itu4'and v['lookahead_ms']==delay and v['signal']==name];ax.plot([v['margin_db']for v in selected],[v['onset_above_nominal_db']for v in selected],'o-',label=name)
 ax.set(xlabel='Additional internal headroom (dB)',title=f'Including onset, lookahead {delay} ms');ax.axhline(0,color='k',ls=':');ax.grid(alpha=.2);ax.legend(fontsize=8)
axs[0].set_ylabel('Reconstructed 64x peak above nominal ceiling (dB)');fig.tight_layout();fig.savefig(out/'limiter-headroom-onset.png',dpi=160);plt.close(fig)
p=ROOT/'manuscripts'/'limiter'/'TruePeak.md';s=p.read_text();s=s.replace('今回の60条件では、sample検出による最大超過3.837 dBが、4倍sidechainで0.155 dBまで減った。','定常区間と独立バーストの評価では、sample検出による最大超過3.837 dBが、4倍sidechainで0.155 dBまで減った。評価窓を開始直後まで広げた追加確認では、4倍方式にも最大0.389 dBの超過が残った。')
start=s.index('## 追加headroom');end=s.index('## 再現資料',start)
text='''## 開始直後を含めた追加評価

上の定常信号は後半0.5秒を、hf-burstは孤立バースト全体を評価した。追加評価は同じ保存波形を使い、開始直後から終端128サンプル手前までを観測する。終端の除外は観測窓の切出しを0につなぐ人工的な再構成ピークを避けるためである。開始時の0履歴は実際の立上りとして含める。入力信号や処理器を追加・変更した試験ではなく、評価区間を広げた別の観測条件として記録する。

![開始直後を含む比較](../../results/truepeak-audio/limiter-onset.png)

4倍sidechain・追加余裕0 dB・先読み1 ms:

| 信号 | 定常区間／独立バースト | 開始直後込み |
|---|---:|---:|
'''
for name in signals:
 v=next(v for v in rows if v['detector']=='itu4'and v['lookahead_ms']==1 and v['margin_db']==0 and v['signal']==name);text+=f"| {name} | {v['true_above_nominal_db']:+.4f} dB | {v['onset_above_nominal_db']:+.4f} dB |\n"
text+='''
19 kHz音の開始時が最大超過となった。定常波で小さな誤差でも、過渡音まで同じ上限を満たすとは限らない。

## 追加headroom

![定常区間でのheadroom](../../results/truepeak-audio/limiter-headroom.png)

![開始直後を含むheadroom](../../results/truepeak-audio/limiter-headroom-onset.png)

| 追加余裕 | 定常区間／独立バーストの最大 | 開始直後込みの最大 |
|---|---:|---:|
'''
for margin in [0,.3,.7]:
 selected=[v for v in rows if v['detector']=='itu4'and v['margin_db']==margin];text+=f"| {margin:.1f} dB | {max(v['true_above_nominal_db']for v in selected):+.4f} dB | {max(v['onset_above_nominal_db']for v in selected):+.4f} dB |\n"
text+='''
0.7 dBの追加余裕で今回の信号群は開始直後も上限を下回った。任意信号への保証値として外挿せず、音量低下と引き換えの実測結果として扱う。方式を選ぶ際は、要求する上限精度、追加遅延、検出器のCPU費用を一緒に評価する。

'''
s=s[:start]+text+s[end:];s=s.split('\n追加評価図は')[0];s+='\n追加評価図は[生成コード](../../summarize_truepeak.py)で再現できる。[共通core117条件と純遅延9条件の検証値](../../results/truepeak-audio/validation.json)、[検証コード](../../validate_truepeak.py)も保存した。\n';p.write_text(s)
