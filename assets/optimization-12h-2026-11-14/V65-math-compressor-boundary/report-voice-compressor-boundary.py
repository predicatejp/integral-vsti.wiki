from pathlib import Path
import csv,json,math,re,sys,hashlib,shutil
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
r=Path(sys.argv[1]);all_data={};summaries=[]
def value(row):return max(row['rms_l'],row['rms_r'],row['f32_rms_l'],row['f32_rms_r'])
def db(v):return 20*math.log10(v) if v else -340.
for label in ['envelope','prewarp']:
 p=r/'results'/f'voice-{label}-compressor-boundary.json';d=json.loads(p.read_text());assert d['completed_cases']==12
 rows=[];points=[]
 for case in d['results']:
  assert len(case['rows'])%6==0 and len(case['rows'])<=48
  for row in case['rows']:rows.append(dict(rate=case['rate'],case=case['case'],**row))
  m=re.search(r'input_rms=\[([^]]+)\]',case['scan']);input_rms=max(map(float,m.group(1).split(',')))
  points.append(dict(rate=case['rate'],case=case['case'],input_rms=input_rms,output_rms=max([value(v)for v in case['rows']],default=0),candidate_thresholds=len(case['rows'])//6))
 worst=max(rows,key=value);bad=[v for v in rows if value(v)>1e-4]
 control=max([value(v)for v in rows if v['knee']!=1e-200],default=0)
 summary=dict(candidate=label,before=d['implementations']['before']['commit'],after=d['implementations']['after']['commit'],conditions=12,threshold_knee_pairs=len(rows),failed_threshold_knee_pairs=len(bad),failed_conditions=sum(x['output_rms']>1e-4 for x in points),worst=worst,control_max_rms=control,points=points,input_json=p.name,input_sha256=hashlib.sha256(p.read_bytes()).hexdigest())
 summaries.append(summary);all_data[label]=d
(r/'results/voice-math-compressor-boundary-summary.json').write_text(json.dumps(summaries,indent=2)+'\n')
labels=[f"{x['rate']/1000:g}k {x['case']}" for x in summaries[0]['points']];y=np.arange(12)
fig,(a,b,c)=plt.subplots(1,3,figsize=(15,6),gridspec_kw={'width_ratios':[1,1,1.1]})
for i,(s,color)in enumerate(zip(summaries,['#24769c','#d7792b'])):
 a.barh(y+(i-.5)*.32,[max(0,db(x['input_rms'])+340)for x in s['points']],left=-340,height=.3,color=color,label=s['candidate'])
 b.barh(y+(i-.5)*.32,[max(0,db(x['output_rms'])+150)for x in s['points']],left=-150,height=.3,color=color)
a.set_yticks(y,labels,fontsize=8);a.invert_yaxis();a.set_xlim(-340,-180);a.set_xlabel('Input error RMS (dBFS)');a.legend(fontsize=8)
b.set_yticks(y,[]);b.invert_yaxis();b.set_xlim(-150,-65);b.axvline(-80,color='#a22',linestyle='--');b.set_xlabel('After Compressor error RMS (dBFS)')
s=summaries[0];w=s['worst'];stem=f"{w['rate']}-{w['case']}";trace=r/'results/voice-envelope-compressor-boundary'/(stem+'-trace.csv')
t=np.genfromtxt(trace,delimiter=',',names=True);x=t['frame']-t['frame'][len(t)//2]
c.plot(x,t['before_l'],marker='o',markersize=3,label='C36');c.plot(x,t['after_l'],marker='x',label='Envelope slope');c.set_xlabel('Frame offset around selected boundary');c.set_ylabel('Output amplitude');c.legend(fontsize=8);c.grid(alpha=.2)
a.set_title('Unmodified signal scale');b.set_title('Fixed threshold, full 4 s');c.set_title('Boundary response example')
fig.suptitle('Small upstream errors amplified by a tiny-knee Compressor');fig.tight_layout();fig.savefig(r/'results/voice-math-compressor-boundary.svg');plt.close(fig)
text='''# Envelope・プリワープ変更の下流境界検査

C36を基点に、Envelopeの準備済み傾き式と、SVFプリワープの5/9段有理式をそれぞれ独立に適用した。通常の音声出力に生じた差を、両側とも同じmain版Compressorへ通して調べた。**両案とも4秒間のチャンネル別絶対誤差RMSが1e−4を超える条件があるため、元の数式を維持する。**

![上流の微小差と下流Compressorの応答](assets/voice-math-compressor-boundary.svg)

| 候補 | 音声条件数 | RMS超過条件 | 全4秒の最大誤差RMS | 最大RMS（dBFS） | 対照Kneeの最大RMS |
|---|---:|---:|---:|---:|---:|
'''
for s in summaries:text+=f"| {s['candidate']} | {s['conditions']} | {s['failed_conditions']} | {value(s['worst']):.12g} | {db(value(s['worst'])):.2f} | {s['control_max_rms']:.12g} |\n"
text+='''
最悪条件は44.1 kHzのSaw Bass、固定Threshold −28.03456969016035 dB、Ratio 4、Attack/Release 0 ms、Makeup 0 dB、Mix 100%、Knee 1e−200 dB。その直前の入力誤差RMSはEnvelope案が約1.17e−16、プリワープ案が約9.40e−17である。ピーク差約0.03965を含む出力全体のRMSは約1.89e−4（−74.48 dBFS）になる。Knee=0、1e−12、1e−6、0.1、6 dBの対照では、この検査の全条件がRMS目標内だった。

## 条件と再現

基点はC36 `e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80`。Saw Bass・Slow Pad・Cutoff Amount automation・Reverb Mix automationを44.1/48/96 kHzで各4秒、128 frameブロック、準備2秒として出力した。上流FX/EQ/LimiterはOff、Masterは0 dBとし、同じ初期乱数と演奏を与えた。Windows MSVC最適化バイナリをWine 11で実行した。

Thresholdは途中で変更しない。入力の左右最大振幅に差がある点（0.03〜1）から正規化Thresholdを求め、その近傍±4 ULPを走査し、瞬時差が大きい最大8個の異なるThresholdを選ぶ。それぞれを全4秒へ固定し、左右を分けてf64およびf32丸め後のRMS・peakを集計する。局所的な瞬時差をRMSの代用にしていない。波形ファイルは集計後に削除し、SHA-256・CSV・境界周辺17 frameのtraceを保存した。

'''
for s in summaries:text+=f"- {s['candidate']}: `{s['after']}`、{s['threshold_knee_pairs']}組の固定Threshold/Knee、うちRMS超過{s['failed_threshold_knee_pairs']}組。入力記録`{s['input_json']}`、SHA-256 `{s['input_sha256']}`。\n"
text+='''
## 実行品質

最初の2 driverを同じWine prefixで並行実行した際、片方のcleanupが他方へ干渉した可能性があり、終了コード0にもかかわらず一部CSVの行数が6の倍数にならなかった。初回結果を`-attempt1`として保存し、採否用の全12条件をそれぞれ独立prefix・順次実行で再取得した。再取得にはCSV完結行数のassertを追加し、全件成功した。このページは再取得結果だけを集計している。
'''
(r/'reports/V65-math-compressor-boundary.md').write_text(text)
config=dict(id='V65-math-compressor-boundary',kind='microbenchmark',file='voice-math-compressor-boundary-summary.json',title='Envelope・プリワープ変更の下流境界検査',problem='通常波形では許容内の微小差が、後段の有効な設定で増幅されないか調べる。',change='C36から2つの数式案を独立に作り、Windowsの固定Threshold Compressorへ全4秒音声を通す。',result='両案とも最大RMS約1.89e−4で不採用。元式を維持。',custom_report='reports/V65-math-compressor-boundary.md',custom_figure='results/voice-math-compressor-boundary.svg',data_label='全12条件・固定Threshold/Kneeの結果',standard_harness=False,sources=['check-voice-compressor-boundary.py','report-voice-compressor-boundary.py','cutoff-exp-compressor-boundary.rs','build-voice-math-audio.py','results/voice-envelope-compressor-boundary.json','results/voice-prewarp-compressor-boundary.json'])
published=r/'results/voice-boundary-published';published.mkdir(exist_ok=True)
for label in ['envelope','prewarp']:
 for suffix in ['', '-attempt1']:
  for p in (r/'results'/f'voice-{label}-compressor-boundary{suffix}').glob('*'):
   dest=published/(label+suffix+'-'+p.name);shutil.copyfile(p,dest);config['sources'].append(str(dest.relative_to(r)))
 config['sources'] += [f'results/voice-{label}-compressor-boundary-attempt1.json',f'results/voice-{label}-compressor-boundary.wallclock.json',f'results/voice-{label}-compressor-boundary-run.log',f'results/voice-c36-{label}-rms.patch']
 meta=published/(label+'-windows-build.json');shutil.copyfile(r/f'harness/voice-c36-{label}-audio/windows-metadata.json',meta);config['sources'].append(str(meta.relative_to(r)))
meta=published/'before-windows-build.json';shutil.copyfile(r/'harness/voice-c36-before-audio/windows-metadata.json',meta);config['sources'].append(str(meta.relative_to(r)))
assert len({Path(p).name for p in config['sources']})==len(config['sources'])
(r/'reports/V65-math-compressor-boundary.json').write_text(json.dumps(config,indent=2,ensure_ascii=False)+'\n')
print(json.dumps([{k:s[k]for k in ['candidate','threshold_knee_pairs','failed_threshold_knee_pairs','failed_conditions','control_max_rms']}for s in summaries]))
