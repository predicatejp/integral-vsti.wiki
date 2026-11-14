from pathlib import Path
import json,math,hashlib,sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
r=Path(sys.argv[1]);groups=[('standard',123),('stress',348),('effects',270),('coherent',90)];records=[];allrows=[];sources=[];snapshots={}
def db(x):return 20*math.log10(x)if x else None
def worst(rows,key):
 w=max(rows,key=lambda q:max(q[key])if isinstance(q[key],list)else q[key]);v=max(w[key])if isinstance(w[key],list)else w[key]
 return dict(value=v,dbfs=db(v),name=w['name'],case=w['case'],rate=w['rate'],overrides=w['overrides'])
for platform in ['linux','windows']:
 for group,expected in groups:
  rows=[]
  for rate in [44100,48000,96000]:
   p=r/'results'/f'c36-final-{platform}-{group}-{rate}.json';raw=p.read_bytes();d=json.loads(raw);assert d['rms_limit']==1e-4
   assert d['implementations']['reference']['commit']=='d937f28ad00e755a1aefd7c0c01dd967464a630a'
   assert d['implementations']['candidate']['commit']=='e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80'
   assert all(v['passed']for v in d['results'])
   rows+=d['results'];sources.append(dict(file=str(p.relative_to(r)),sha256=hashlib.sha256(raw).hexdigest()))
   snapshots[platform+'-'+group]=d['implementations']
  assert len(rows)==expected
  silent=[q for q in rows if q['reference_rms']==0];assert all(q['max_abs']==0 for q in silent)
  q=dict(platform=platform,group=group,cases=len(rows),passed=sum(x['passed']for x in rows),silence_cases=len(silent),silence_preserved=all(x['max_abs']==0 for x in silent),zero_difference_cases=sum(x['max_abs']==0 for x in rows),rms_f64=worst(rows,'rms_channels'),rms_f32=worst(rows,'float32_rms_channels'),peak_f64=worst(rows,'max_abs'),peak_f32=worst(rows,'float32_max_abs'))
  records.append(q);allrows +=[dict(platform=platform,group=group,**x)for x in rows]
summary=dict(reference_commit='d937f28ad00e755a1aefd7c0c01dd967464a630a',candidate_commit='e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80',public_commit='94aa1ab3cb7e8263e5b4f9422c38e535a8016528',criterion='per-channel absolute RMS <= 1e-4, expected silence exact zero; peak reported',cases=len(allrows),passed=sum(x['passed']for x in allrows),silence_cases=sum(q['silence_cases']for q in records),silence_preserved=all(q['silence_preserved']for q in records),worst_f64=worst(allrows,'rms_channels'),worst_f32=worst(allrows,'float32_rms_channels'),records=records,implementations=snapshots,sources=sources)
(r/'results/c36-final-audio-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
fig,axes=plt.subplots(1,2,figsize=(10,4),sharey=True)
for ax,metric,title in zip(axes,['rms','peak'],['Absolute error RMS by channel','Peak error (reported separately)']):
 for i,(platform,color)in enumerate([('linux','#24769c'),('windows','#d7792b')]):
  vals=[]
  for group,_ in groups:
   q=next(x for x in records if x['platform']==platform and x['group']==group);v=max(q[metric+'_f64']['value'],q[metric+'_f32']['value']);vals.append(max(-340,db(v)or-340))
  ax.barh(np.arange(4)+(i-.5)*.32,[v+345 for v in vals],left=-345,height=.3,color=color,label=platform)
  for j,v in enumerate(vals):ax.text(v+2,j+(i-.5)*.32,f'{v:.1f}'if v>-340 else'exact',va='center',fontsize=8)
 ax.set_xlim(-345,-65);ax.set_yticks(range(4),[x for x,_ in groups]);ax.invert_yaxis();ax.set_xlabel('dBFS');ax.set_title(title);ax.grid(axis='x',alpha=.2)
 if metric=='rms':ax.axvline(-80,color='#a22',linestyle='--')
axes[0].legend(fontsize=8);fig.suptitle('Final C36 audio validation: 1,662 conditions');fig.tight_layout();fig.savefig(r/'results/c36-final-audio.svg');plt.close(fig)
text='''# 最終C36の音声精度検証

基準main `d937f28ad00e755a1aefd7c0c01dd967464a630a` と最終C36 `e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80` を比較した。公開用コミット`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`のsrcは実測C36と同一である。Linux x86_64 GNUとWindows x86_64 MSVCの**合計1,662条件が成功**した。判定は左右チャンネルごとの絶対誤差RMS≤1e−4（−80 dBFS以下）、無音を期待する条件は出力0の維持とした。peakは独立した参考値として記録する。

![最終音声精度](assets/c36-final-audio.svg)

| OS | 条件群 | 件数 | f64最大RMS | f32出力最大RMS | 最大peak | 無音条件 |
|---|---|---:|---:|---:|---:|---:|
'''
for q in records:text+=f"| {q['platform']} | {q['group']} | {q['cases']} | {q['rms_f64']['value']:.12g} | {q['rms_f32']['value']:.12g} | {max(q['peak_f64']['value'],q['peak_f32']['value']):.12g} | {q['silence_cases']} |\n"
text+='''
## 検査条件

標準41ケース、追加stress116ケース、Effectsの順序・設定変更90ケース、位相を揃えた高振幅/音量操作30ケースを、44.1/48/96 kHzでそれぞれ検査した。各条件のmanifestに従い演奏・ブロック長・音声時間を変更前後で固定し、同じ初期乱数を与えた。標準は4秒音声、追加条件はmanifest記載の時間を使用した。大振幅の波形も正規化せず比較した。WindowsバイナリはWine 11で実行し、2種類の検査driverに別prefixを割り当てた。

再現には公開用コミット`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`と固定mainをcheckoutし、保存したharnessとmanifestを用いる。

`harness/check-audio-rms.py`で左右別のf64差とf32出力へ丸めた後の差を計算した。全信号の有限性、期待サンプル数、基準が無音のときの出力0を確認した。各rate・条件群の境界で共有測定ロックを解放し、CPU16〜31で検査した。音声を解析後に削除し、既存の基準wave cacheは同じbinary SHA/条件のキーで再利用した。

元JSONに全ケースのRMS・peak・波形SHA-256・条件・ソースcommit・ソース/ハーネス/バイナリhashを保存し、`c36-final-audio-summary.json`へ入力JSONのSHA-256付きで集約した。初回Miri設定差と数式候補の下流境界反例は独立した検査資料へ記録した。
'''
(r/'reports/V66-final-audio.md').write_text(text)
config=dict(id='V66-final-audio',kind='microbenchmark',file='c36-final-audio-summary.json',title='最終C36の音声精度検証',problem='統合後DSPの波形誤差と静音を両対応OSで確認する。',change='標準・stress・Effects状態遷移・高振幅音量条件を3rateで実行し、左右別RMSを比較する。',result='1,662条件すべて成功。最大値・静音条件は本文表に記録。',custom_report='reports/V66-final-audio.md',custom_figure='results/c36-final-audio.svg',data_label='全条件・左右別RMS・peak・実装hash',standard_harness=False,sources=[s['file']for s in sources]+['check-c36-final-audio.py','check-c36-coherent-audio.py','harness/check-audio-rms.py','report-c36-final-audio.py','results/c36-final-audio-runs.json','results/c36-final-coherent-runs.json'])
(r/'reports/V66-final-audio.json').write_text(json.dumps(config,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({k:summary[k]for k in ['cases','passed','silence_cases','silence_preserved','worst_f64','worst_f32']}))
