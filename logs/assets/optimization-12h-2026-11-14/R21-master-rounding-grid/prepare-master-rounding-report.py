from pathlib import Path
import json,math,shutil
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');d=json.loads((r/'results/master-rounding-grid/results.json').read_text());rows=d['rows'];assert len(rows)==12
labels=['f64 peak','f32 peak','f32 worst RMS'];keys=['peak64','peak32','worst_rms32'];fig,ax=plt.subplots(figsize=(8.2,3.7),layout='constrained')
for i,platform in enumerate(['linux','windows']):
 group=[x for x in rows if x['platform']==platform];v=[20*math.log10(max(float(x[k]) for x in group)) for k in keys];ax.plot(range(3),v,'o-',label=platform+' native' if i==0 else 'Windows MSVC / Wine 11',color=['#257b68','#366db1'][i]);
 for j,y in enumerate(v):ax.annotate(f'{y:.2f}',(j,y),xytext=(7,5 if i==0 else -13),textcoords='offset points',fontsize=9)
ax.axhline(-80,color='#b84435',linestyle='--',label='−80 dBFS');ax.set_xticks(range(3),labels);ax.set_ylim(-220,-45);ax.set_ylabel('Absolute error (dBFS)');ax.set_title('Master exponent replacement: high-level f32 rounding');ax.grid(alpha=.15);ax.legend(loc='lower right');fig.savefig(r/'results/master-rounding-grid.svg',metadata={'Date':None});fig.savefig(r/'renders/master-rounding-grid.png',dpi=140);plt.close(fig)
shutil.copyfile(r/'results/master-rounding-grid/results.json',r/'results/master-rounding-grid.json')
report=['# R21：Master指数換算とfloat32丸め境界','','## 改善対象と判断','','Master VolumeのpowfをLinuxのexp2／Windowsのexpへ置換すると設定操作を短縮できるが、大振幅出力でfloat32の隣接値へ丸め分かれる可能性を確認する。A16は採用しない。f64差とRMS差は−80 dBFS未満だが、この調査で採用条件としている最大絶対差を2条件が超えた。可聴差を示すものではない。','','![音量換算の最大誤差](master-rounding-grid.svg)','','## 条件','','- 固定mainの音源で、32同時発音・同位相の3 Sine・各Osc +12dB・Q=10、LP2/HP2/BP2の固定cutoffと29sampleごとのcutoff変更、計6条件を生成する。Master=0dBとして取り出した値を再利用する。','- 48kHz・127sample/block・1秒。左右が同一なので左48,000sampleを用いる。音源が実際に生成した大振幅を使用し、外部で入力の増幅はしない。','- GUIの−59.9〜+12.0dB・0.1dB刻み720値と、固定seedから得る正規化10,000値、計10,720設定を比較する。正規化→dB→gain→sample乗算→f32変換の順序は本体と同じ。','- LinuxとWindows MSVC/Wine11でそれぞれ元波形を生成し、計6,174,720,000組の比較。測定lockは共有、CPU16〜31へ固定し、速度測定とは同時実行しない。','- RMSは設定ごとに48,000sampleで求め、下表にはそのRMSの最大値を示す。','','| 環境 | 条件 | f32最大差 | f32最悪RMS | 1e−4超sample数 |','| --- | --- | ---: | ---: | ---: |']
for x in rows:report.append(f"| {x['platform']} | {x['case']} | {float(x['peak32']):.9g} | {float(x['worst_rms32']):.9g} | {x['count32_over']} |")
report+=['','最大反例はWindowsのBP2・cutoff変更で0.0009765625（−60.21dBFS）、その設定のRMSは4.4574e−6（−107.02dBFS）。LinuxはHP2・cutoff変更で0.0001220703125（−78.27dBFS）、RMS5.5717e−7（−125.08dBFS）。元出力が0dBFSを大きく超える検証条件であり、出力の正規化や時間合わせを行わず絶対差を評価した。','','Masterの換算は元のpowfへ戻し、設定配送・波形読出し・Windowsカットオフ共有による短縮を維持する。以前の有限ケースでの「f32完全一致」はその測定範囲での結果であり、全入力での一致を意味しない。']
(r/'reports/R21-master-rounding-grid.md').write_text('\n'.join(report)+'\n')
c=dict(id='R21-master-rounding-grid',kind='microbenchmark',file='master-rounding-grid.json',title='Master指数換算とfloat32丸め境界',problem='音量係数の微小差が大振幅のfloat32丸めで絶対誤差上限を超えないか確認する。',change='実際のmain音源の6波形に10,720設定を適用し、両OSでf64/f32のpeakと設定別RMSを比較。',result='A16不採用。f32 peakはLinux−78.27dBFS、Windows−60.21dBFSで上限超過。最悪RMSはそれぞれ−125.08/−107.02dBFS。',custom_report='reports/R21-master-rounding-grid.md',custom_figure='results/master-rounding-grid.svg',data_label='音量設定と波形の組合せ検証',standard_harness=False,sources=['master-rounding-grid.rs','run-master-rounding-grid.py','prepare-master-rounding-grid.py','harness-coherent-volume/audio-main.rs','prepare-master-rounding-report.py']);(r/'reports/R21-master-rounding-grid.json').write_text(json.dumps(c,ensure_ascii=False,indent=2)+'\n')
for name in ['A11-master-exp2','A15-master-exp-linux','A15-master-exp-windows','A16-master-platform-exp']:
 p=r/'reports'/(name+'.json')
 if p.exists():
  c=json.loads(p.read_text());c['result']='不採用。追加R21の大振幅float32丸め試験で最大絶対誤差の上限を超えた。'+c['result'];p.write_text(json.dumps(c,ensure_ascii=False,indent=2)+'\n')
p=r/'reports/exp-audio-report.py';s=p.read_text();needle="lines=[";print('exp report needs final decision update separately')
