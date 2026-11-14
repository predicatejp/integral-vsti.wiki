from pathlib import Path
import json,math
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');d=r/'results';m=json.loads((d/'effects-rms-audit.json').read_text());summary=m['summary']
plt.rcParams.update({'font.size':9,'svg.fonttype':'none'})
fig,ax=plt.subplots(figsize=(10,6.3),layout='constrained')
for j,dtype,color,marker in [(0,'f64','#28698b','o'),(1,'f32','#bf7540','s')]:
 xs=[];ys=[]
 for i,s in enumerate(summary):
  value=s[dtype]['max_absolute_rms'];x=20*math.log10(value)if value else -325;y=i+(j-.5)*.23;xs.append(x);ys.append(y)
  if value==0:ax.annotate('exact',(x,y),xytext=(5,0),textcoords='offset points',va='center',fontsize=7,color=color)
 ax.scatter(xs,ys,label=f'{dtype} error RMS',color=color,marker=marker,s=34)
ax.axvspan(-80,-30,color='#b6332e',alpha=.06);ax.axvline(-80,color='#aa3830',ls='--',label='−80 dBFS threshold')
ax.set_yticks(range(len(summary)),[s['experiment']for s in summary]);ax.invert_yaxis();ax.set_xlim(-335,-30);ax.set_xlabel('Maximum per-case absolute error RMS (dBFS; full scale = 1)');ax.set_title('RMS audit of existing effect precision experiments');ax.grid(axis='x',alpha=.18);ax.spines[['top','right']].set_visible(False);ax.legend(loc='lower left',ncols=3)
fig.savefig(d/'effects-rms-audit.svg');fig.savefig(r/'renders/effects-rms-audit.png',dpi=130)
def value(x):return '0 (−∞ dBFS)'if x==0 else f'{x:.9g} ({20*math.log10(x):.2f} dBFS)'
lines=['# エフェクト精度実験のRMS判定監査','','今回のユーザー指定は音声誤差−80 dBFS以下である。AGENTSの波形比較におけるRMS評価の原則に従い、この監査ではfull scale=1に対する**ケースごとのabsolute error RMS ≤ 1e−4**を主判定とする。参照音声の音量で正規化し直さない。追加していたpeak条件は主判定から外し、単発誤差を診断する数値として残す。','','![既測定ケースの最大RMS](effects-rms-audit.svg)','','## 結果','','下表の最大値は条件ごとのRMSの最大で、複数ケースの連結RMSではない。f64/f32の測定数が異なるのは、Distortion単体144条件ではf64だけを記録し、後段EQの各12条件で両精度を記録したため。全ケースの入力条件、元CSV行、RMS、合否は同梱CSV/JSONへ残した。','','| 候補 | f64 / f32測定ケース | 最大absolute RMS f64 | 最大absolute RMS f32 | RMS不合格 f64 / f32 |','| --- | ---: | ---: | ---: | ---: |']
for s in summary:
 a=s['f64'];b=s['f32'];lines.append(f'| {s["experiment"]} | {a["tested_cases"]} / {b["tested_cases"]} | {value(a["max_absolute_rms"])} | {value(b["max_absolute_rms"])} | {a["failed_cases"]} / {b["failed_cases"]} |')
lines += ['', 'E24、E55、E58、E62、E63は既測定ケースのRMS条件を通過した。peakだけを理由にRMS精度不合格とは扱わない。E58/E62/E63のDSP性能は別の評価項目であり、ここでの精度通過を採用決定には置き換えない。E64 Windows、E60 Windows、E61 LinuxはRMSの反例があるため撤回・不採用を維持する。','','## RMS超過の条件','']
for c in m['cases']:
 if c['rms_f64_passes'] is False or c['rms_f32_passes'] is False:
  lines.append(f'- {c["experiment"]}: `{c["source"]}` 行 `{c["source_row"]}`、条件 `{json.dumps(c["condition"],ensure_ascii=False)}`。f64 RMS={c["rms_f64"]:.9g}、f32 RMS={c["rms_f32"]:.9g}。')
lines += ['', 'E60は2段Compressorへ128sampleの矩形を入力した記録を用いた。E61は既知の境界入力を128sample中96sample連続させ、同じCompressor状態で実行してRMSを追加記録した。いずれもKnee≈1e−200、Attack/Release=0で、単発peakだけによる判定ではない。','','## 集計の区別','','各元probeは左右を含む全channel-sampleについて二乗誤差の平均平方根を計算する。既存CSVのover_limit_samplesやabove32はpeak閾値を超えたsample数であり、RMS不合格のケース数ではない。元の数値・比較ソース・コンパイラー情報は保持し、この監査で判定の解釈を訂正した。精度走査の条件やサンプルを除外していない。','','図のexactは誤差0。横軸の−325 dBFSは表示用の下端で、測定値ではない。各入力CSVのSHAを監査JSONへ保存し、ケース別CSVを再生成できる監査スクリプトを添付した。']
(r/'reports/Effects-RMS-audit.md').write_text('\n'.join(lines)+'\n')
c={'id':'Effects-RMS-audit','kind':'microbenchmark','file':'effects-rms-audit.json','title':'既存エフェクト精度実験をRMSで監査','problem':'保守的に追加したpeak条件と、ユーザー指定のRMS音声精度条件を区別して採否を訂正する。','change':'全保存CSVをケース単位で再集計し、absolute RMS<=1e-4を判定。E61の既知境界を連続矩形でも確認。','result':'E24/E55/E58/E62/E63は既測定RMS条件を通過。E60/E61/E64にはRMS超過の反例があり撤回維持。','custom_report':'reports/Effects-RMS-audit.md','custom_figure':'results/effects-rms-audit.svg','data_label':'ケース別absolute RMSの監査結果','standard_harness':False,'sources':['audit-effects-rms.py','prepare-effects-rms-audit-report.py','results/effects-rms-audit-cases.csv','compressor-log2-boundary-wave.rs','check-compressor-log2-boundary-wave-limited.py','results/effects-e61-compressor-boundary-wave-limited.csv','results/effects-e61-compressor-boundary-wave-limited.metadata.json']}
(r/'reports/Effects-RMS-audit.json').write_text(json.dumps(c,ensure_ascii=False,indent=2)+'\n')
print('RMS audit report ready',len(m['cases']),'cases')
