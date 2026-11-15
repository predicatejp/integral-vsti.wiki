#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Render all registered rate/buffer results, without selecting comparisons."""
from pathlib import Path
import csv,json,math
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy import stats
ROOT=Path(__file__).resolve().parent.parent
D=ROOT/'common/rate-buffer'
result=json.loads((D/'performance.json').read_text());assert result['status']=='complete'
jobs=result['plan']['jobs'];summaries=result['analysis']['summaries']
effects=list(dict.fromkeys(j['effect']for j in jobs));rates=[44100,48000,96000];buffers=[32,256]
rows={r['job_id']:r['measurement']for r in result['blocks'][0]['runs']}
source=json.loads((D/'source-manifest.json').read_text())
plt.rcParams.update({'font.size':10,'axes.grid':True,'grid.alpha':.22,'figure.dpi':120,'savefig.dpi':150})
colors=['#2879ad','#e28a27','#389260']
for metric,scale,label,filename in [('time',False,'ns / stereo frame','time.png'),
 ('duty',True,'Estimated fraction of one core (%)','duty.png')]:
 fig,axes=plt.subplots(2,4,figsize=(14,7.4),constrained_layout=True)
 for ax,effect in zip(axes.flat,effects):
  for n,rate in enumerate(rates):
   ids=[f'{effect}_{rate}_{buffer}'for buffer in buffers]
   factor=rate/1e7 if scale else 1.
   values=[summaries[i]['mean']*factor for i in ids]
   errors=[stats.t.ppf(.975,9)*summaries[i]['sd']/math.sqrt(10)*factor for i in ids]
   ax.bar(np.arange(2)+(n-1)*.24,values,.23,yerr=errors,color=colors[n],label=f'{rate/1000:g} kHz',capsize=2)
  ax.set(title=effect,xticks=[0,1],xticklabels=['B32','B256'],ylabel=label,ylim=(0,None))
 axes.flat[0].legend(fontsize=8)
 fig.suptitle('COMMON02: 10 randomized blocks, mean and individual 95% CI',fontsize=13)
 fig.savefig(D/filename);plt.close(fig)
comparisons=result['analysis']['comparisons']
fig,axes=plt.subplots(2,1,figsize=(13,7),constrained_layout=True)
for ax,kind,title in [(axes[0],'rate','Sample rate: reference 48 kHz'),(axes[1],'buffer','Buffer size: reference B256, candidate B32')]:
 selected=[p for p in comparisons if ('B=256→32'in p['question'])==(kind=='buffer')]
 for index,p in enumerate(selected):
  mean=p['difference']['mean'];ci=p['ci95'];reference=p['before']['mean'];color='#246c99'if p['p_holm']is not None and p['p_holm']<.05 else '#858585'
  ax.errorbar(index,100*mean/reference,yerr=[[100*(mean-ci[0])/reference],[100*(ci[1]-mean)/reference]],fmt='o',color=color,markersize=4,capsize=2)
 ax.axhline(0,color='black',lw=.8)
 ax.set(title=title,ylabel='Time change (%)',xticks=range(len(selected)),xticklabels=[p['candidate'].replace('_',' / ')for p in selected])
 ax.tick_params(axis='x',labelrotation=65,labelsize=7)
fig.suptitle('Paired mean differences / reference mean; individual 95% CI; blue: Holm p < .05',fontsize=12)
fig.savefig(D/'paired-effects.png');plt.close(fig)
fields=['effect','rate_hz','buffer_frames','mean_ns','sd_ns','median_ns','min_ns','max_ns','estimated_core_percent','state_bytes','latency_samples','latency_ms']
with (D/'summary.csv').open('w')as f:
 writer=csv.DictWriter(f,fieldnames=fields);writer.writeheader()
 for j in jobs:
  s=summaries[j['id']];m=rows[j['id']]
  writer.writerow({'effect':j['effect'],'rate_hz':j['rate_hz'],'buffer_frames':j['buffer_frames'],
   **{k+'_ns':s[k]for k in ('mean','sd','median','min','max')},'estimated_core_percent':s['mean']*j['rate_hz']/1e7,
   'state_bytes':m['state_bytes'],'latency_samples':m['latency_samples'],'latency_ms':1000*m['latency_samples']/j['rate_hz']})
def num(x):return 'undefined'if x is None else f'{x:.7g}'
table=['# COMMON02 全56比較の統計','',
 '単位は ns/stereo frame、差はcandidate−reference。10ブロック、df=9。95% CIは個別比較の区間。Holmは事前登録56比較全体。', '',
 '| 比較 | before mean / SD / median / min / max | after mean / SD / median / min / max | 差 mean / SD / median / min / max | CI95 | t | p | Holm p | Shapiro p | lag1 |',
 '| --- | --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: |']
for p in comparisons:
 groups=[' / '.join(num(p[g][k])for k in ('mean','sd','median','min','max'))for g in ('before','after','difference')]
 table.append('| '+' | '.join([p['question'],*groups,' / '.join(map(num,p['ci95'])),num(p['t']),num(p['p']),num(p['p_holm']),num(p['shapiro_p']),num(p['lag1'])])+' |')
(D/'statistics.md').write_text('\n'.join(table)+'\n')
equal=[]
for effect in effects:
 for rate in rates:
  a=rows[f'{effect}_{rate}_32'];b=rows[f'{effect}_{rate}_256']
  keys=('checksum','peak','rms','frames','channels','state_bytes','latency_samples')
  equal.append({'effect':effect,'rate_hz':rate,'all_equal':all(a[k]==b[k]for k in keys)})
assert all(r['all_equal']for r in equal)
(D/'buffer-equivalence.json').write_text(json.dumps(equal,indent=2)+'\n')
memory=['| 対象 | 44.1 kHz state bytes | 48 kHz state bytes | 96 kHz state bytes | 追加遅延 samples (44.1/48/96k) |','| --- | ---: | ---: | ---: | --- |']
for effect in effects:
 m=[rows[f'{effect}_{rate}_256']for rate in rates]
 memory.append('| '+' | '.join([effect,*[str(x['state_bytes'])for x in m],' / '.join(str(x['latency_samples'])for x in m)])+' |')
significant=sum(p['p_holm']is not None and p['p_holm']<.05 for p in comparisons)
detected=[p for p in comparisons if p['p_holm']is not None and p['p_holm']<.05]
findings='レートを変えた32比較では、ns/frame差にHolm補正後の有意差を検出しなかった。同等性を証明する結果ではない。B256→32で差を検出したのは次の3条件だった。\n\n'
findings+='\n'.join(f"- {p['question']}: {100*(p['mean_ratio']-1):+.3f}%（{p['difference']['mean']:+.6f} ns/frame）、Holm p={p['p_holm']:.5g}"for p in detected)
residuals=[(100*(run['measurement']['ns_per_frame']/summaries[run['job_id']]['median']-1),block['number'],run['job_id'])for block in result['blocks']for run in block['runs']]
largest=max(residuals)
findings+=f'\n\n同case中央値からの最大偏差はblock {largest[1]}の{largest[2]}で+{largest[0]:.2f}%だった。この値も削除せず、平均・SD・対応差・信頼区間へ含めた。'
text='''# サンプルレート・ブロック長による主要8エフェクタの負荷（COMMON02）

[調査索引](Effects-2026-11-05) / [追加実験](Effects-Extension-2026-11-06)

48 kHz中心の測定だけで、44.1/96 kHzや小さい処理ブロックの負荷まで代表できるかを調べた。同じ実装・音響設定を維持し、8方式×3レート×2ブロック長の全48条件を測定した。

## 処理時間

![1frameあたりの処理時間](rate-buffer/time.png)

![実時間1秒当たりの推定処理割合](rate-buffer/duty.png)

上図は左右1組あたりの時間、下図は `ns/frame × sample rate / 10^7` による単一コアの推定占有率（%）。短い処理を単独実行した測定であり、DAWのCPUメーターの実測値とは区別する。サンプルレートが上がると、1frameの時間が同じでも1秒の処理量は増える。検定対象はns/frameの差であり、レート倍率込みの推定占有率の差を同じp値で検定したとは扱わない。

![対応比較の効果量](rate-buffer/paired-effects.png)

10ブロックの対応差を評価し、登録した全56比較をHolm補正した。有意差ありはSIGNIFICANT件。図の縦線は個別比較の95%信頼区間で、族全体の同時信頼区間ではない。百分率の区間は差の区間を観測したreference平均で割った表示であり、比そのものの信頼区間ではない。

FINDINGS

全48条件の[平均・SD・中央値・範囲・メモリ・遅延CSV](rate-buffer/summary.csv)、全56比較の[t値・p値・対応差・区間・補助診断](rate-buffer/statistics.md)、全480実行の[生測定](rate-buffer/performance.json)から個々の値を確認できる。

## 状態量と追加遅延

MEMORYTABLE

state bytesは処理器が所有する領域であり、入力と観測用出力の配列を含まない。元試作の集計範囲には、外側enumを含むDelay系列と、選択中の内部componentを返すReverb/Dynamicsという差があるため、厳密なプロセス常駐メモリではない。FDNの素数遅延長、Delay系列の2の冪の確保容量により、メモリはレートに単純比例せず段差を生じる。

ブロック長だけを変えた全24組で、出力checksum・peak・RMS・状態量・追加遅延が一致した（[照合](rate-buffer/buffer-equivalence.json)）。ディレイの375msなど意図された効果の遅延と、上表の追加処理遅延は区別する。EQ/Phaserの追加遅延0は群遅延0を意味しない。Limiterは5msを整数へ丸めるため44.1kHzでは221sample、約5.011msになる。

入力・準備・出力配列は音声秒数に比例して大きくなる。全区間へ出力を書き込む測定なので、レートによるキャッシュ／メモリ書込みの変化も含む。[出力バッファを再利用する比較](Effects-Reverb-RV12-2026-11-05)と併せて読む。

## 条件と解釈

Reverbは8本Householder FDN、RT60=2秒、damping=6 kHz。Delayは375ms+0.37sample、feedback=0.6、mix=0.5。Chorusは計2tap（左右各1tap）、center=20ms、depth=2ms、基本LFO=0.7Hz（第2tapは0.83倍）、mix=0.5。Flangerは左右共通の1読出し位置、center=2.5ms、depth=2ms、LFO=0.25Hz、feedback=0.7、mix=0.5。Delay/Chorus/Flangerの読み出しは線形補間。Phaserは固定6段正規化格子、EQはTDF2の3band、CompressorはPeakLog/Max、Limiterは5ms Max/Box。

各レートで時間パラメータ・フィルタ係数・入力を生成する。Delayの固定0.37sampleの端数や、遅延線の整数丸めはレート間で完全に同じ連続時間系を表すものではない。別の入力fixtureを使うエフェクタ間の数値を、同一入力での方式優劣とは扱わない。

EQはLowShelf 120Hz/+6dB/Q=1/√2、Bell 1200Hz/−8dB/Q=1.2、HighShelf 7000Hz/+4dB/Q=1/√2を直列に通し、Dry混合はしない。Phaserの段周波数は `1000×2^[2(i/5−1/2)] Hz`（i=0〜5、500〜2000Hz）、帰還0、Dry/Wet各0.5。両者とも測定中の係数再設計は行わない。

Compressorはthreshold−18dB、ratio4:1、knee6dB、attack10ms、release100ms、makeup0dB、入力倍率1。左右絶対値の最大から静的dB減衰を求め、その減衰量へ時間応答を適用する。時間は63.2%時定数。Limiterはceiling−1dB、input gain+6dB、release100ms、lookahead5ms。`D=round(0.005fs)` として最大値窓とBox平均はD+1点、音声遅延はD点。両者の入力は55/110/165Hzを1/0.4/0.2倍で加算し、`exp(−5×fract(2t))`を掛けたBass信号、右chは左の0.9倍。

計測はCPU0、3秒以上のburn-in、4秒分の音声、全条件を無作為化した10ブロック、間隔5秒。計測中は他の重い作業を停止した。前日の同一方式と今回の絶対値を比較して変更効果とは判断せず、今回のブロック内対応比較を使用する。B32/256はRustの処理呼出しの分割頻度を変えており、平均ns/frameから個別callbackの最大時間や締切保証は導けない。

## 再現

- [条件登録](rate-buffer/plan.json)、[元実験と実行ファイルの対応](rate-buffer/origins.json)、[凍結ソース](rate-buffer/source.tar.gz)
- [図表生成コード](report_rate_buffer.py)、[独立展開・ビルド・出力検証](reproduce_rate_buffer.py)
- [再現一式](rate-buffer/reproduction.tar.gz)、[独立再現結果](rate-buffer/reproduction-audit.json)
'''.replace('SIGNIFICANT',str(significant)).replace('MEMORYTABLE','\n'.join(memory)).replace('FINDINGS',findings)
(ROOT/'common/Rate-Buffer.md').write_text(text)
print('48 summaries, 56 comparisons, 24 output-equivalence checks and 3 figures written')
