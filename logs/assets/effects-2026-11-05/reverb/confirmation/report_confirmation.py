from pathlib import Path
import json,hashlib
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
ROOT=Path(__file__).resolve().parents[2];DATA=ROOT/'reverb/results/confirmation';FIG=DATA/'figures';FIG.mkdir(parents=True,exist_ok=True)
registration=json.loads((ROOT/'common/confirmation/registration.json').read_text());summaries={}
base='https://github.com/predicatejp/integral-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation'
lines=['# リバーブ: 3秒burn-inによる独立確認','','[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / 再測定','','初回探索の結果を保存したまま、同じ実行ファイルを使い、各ケースに実時間3秒以上のburn-inを置いて再測定した。10ブロック、ブロック間5秒、各ブロック内の方式とケースの順序を無作為化する。初回と確認の測定値を混ぜず、それぞれの比較族内で対応t検定とHolm補正を行う。','','図の区間は各ペアの差の95%信頼区間を参照側の平均で割った値であり、平均比そのものの信頼区間ではない。多重比較補正は表のp値へ適用する。有意差なしは同等性を意味しない。音響条件が異なる比較は、処理時間が短い側を音質で優れていると判定するものではない。']
for label in [f'RV{i:02}' for i in range(1,9)]:
 path=ROOT/f'common/confirmation/{label}-performance.json'
 if not path.exists():continue
 new=json.loads(path.read_text())
 if new.get('status')!='complete':continue
 oldpath=ROOT/registration['families'][label]['original_result'];old=json.loads(oldpath.read_text())
 assert hashlib.sha256(oldpath.read_bytes()).hexdigest()==registration['families'][label]['original_result_sha256']
 assert new['binary_sha256']==old['binary_sha256'];assert new['plan']['comparisons']==old['plan']['comparisons']
 assert len(new['blocks'])==10 and new['plan']['burn_in_ms']==3000
 oldjobs={j['id']:j for j in old['plan']['jobs']}
 for job in new['plan']['jobs']:
  before=list(oldjobs[job['id']]['argv']);after=list(job['argv']);assert before[:-1]==after[:-1];assert after[-1]=='3000'
 oldaudio={r['job_id']:(r['measurement']['checksum'],r['measurement']['peak'],r['measurement']['rms']) for r in old['blocks'][0]['runs']}
 for block in new['blocks']:
  for r in block['runs']:
   assert (r['measurement']['checksum'],r['measurement']['peak'],r['measurement']['rms'])==oldaudio[r['job_id']]
   assert r['measurement']['burn_in_ns']>=3_000_000_000
 cs=new['analysis']['comparisons'];oc=old['analysis']['comparisons'];summaries[label]={'initial':old['analysis'],'confirmation':new['analysis'],'audio_and_binary_identical':True}
 fig,ax=plt.subplots(figsize=(12,max(4,len(cs)*.37)),layout='constrained');y=np.arange(len(cs))
 for source,offset,color in [(oc,-.12,'#969da4'),(cs,.12,'#287ea5')]:
  d=np.array([c['difference']['mean']/c['before']['mean']*100 for c in source]);lo=np.array([c['ci95'][0]/c['before']['mean']*100 for c in source]);hi=np.array([c['ci95'][1]/c['before']['mean']*100 for c in source]);ax.errorbar(d,y+offset,xerr=[d-lo,hi-d],fmt='o',markersize=4,capsize=2,color=color,label='Initial 10 ms burn-in' if offset<0 else 'Confirmation 3 s burn-in')
 ax.set_yticks(y,[c['reference']+' → '+c['candidate'] for c in cs],fontsize=8);ax.invert_yaxis();ax.axvline(0,color='black',lw=.7);ax.grid(axis='x',alpha=.2);ax.set(xlabel='Paired difference / reference mean (%); individual 95% CI',title=label+': separate randomized 10-block experiments');ax.legend(fontsize=9);fig.savefig(FIG/(label+'-confirmation.png'),dpi=160);plt.close(fig)
 lines += ['',f'## {label}','','[[assets/effects-2026-11-05/reverb/confirmation/'+label+'-confirmation.png|alt='+label+' original and 3-second confirmation]]','','| 比較 | 前 平均±SD ns/frame | 後 平均±SD ns/frame | 差 平均±SD ns/frame | 差の95%CI | t (df=9) | 両側p | Holm p |','| --- | ---: | ---: | ---: | --- | ---: | ---: | ---: |']
 for c in cs:
  a,b,d=c['before'],c['after'],c['difference'];lo,hi=c['ci95'];lines.append(f"| {c['reference']} → {c['candidate']} | {a['mean']:.3f} ± {a['sd']:.3f} | {b['mean']:.3f} ± {b['sd']:.3f} | {d['mean']:+.3f} ± {d['sd']:.3f} | [{lo:+.3f}, {hi:+.3f}] | {c['t']:.3f} | {c['p']:.4g} | {c['p_holm']:.4g} |")
 lines += ['',f'[全生値・中央値・範囲・順序・検定統計量]({base}/{label}-performance.json)、[事前plan]({base}/{label}-plan.json)']
 if label=='RV06':
  callbacks={}
  for name,result in [('initial',old),('confirmation',new)]:
   callbacks[name]={}
   for job in result['plan']['jobs']:
    runs=[next(r['measurement'] for r in block['runs'] if r['job_id']==job['id']) for block in result['blocks']]
    for r in runs:
     durations=r['callback_elapsed_ns']
     assert r['callback_frames']==int(job['argv'][4])
     assert len(durations)==(r['frames']+r['callback_frames']-1)//r['callback_frames']
     assert all(isinstance(v,int) and v>=0 for v in durations)
     assert sum(durations)==r['elapsed_ns'] and r['wall_elapsed_ns']>=r['elapsed_ns']
    p99=np.array([np.quantile(r['callback_elapsed_ns'],.99,method='linear')/1000 for r in runs])
    values=np.array([r['ns_per_frame'] for r in runs])
    callbacks[name][job['id']]={'callback_frames':runs[0]['callback_frames'],'callback_count_per_run':len(runs[0]['callback_elapsed_ns']),'duration_sums_verified':True,'case_id':job['case_id'],'mean_ns_per_frame':float(values.mean()),'sd_ns_per_frame':float(values.std(ddof=1)),'p99_us_each_run':p99.tolist(),'p99_us_median':float(np.median(p99)),'p99_us_min':float(p99.min()),'p99_us_max':float(p99.max()),'observed_max_us':max(max(r['callback_elapsed_ns']) for r in runs)/1000,'latency_samples':runs[0]['latency_samples']}
  (DATA/'RV06-callback-summary.json').write_text(json.dumps(callbacks,indent=2)+'\n')
  fig,axes=plt.subplots(2,3,figsize=(15,8),layout='constrained')
  for col,blocksize in enumerate((32,128,256)):
   jobs=[j['id'] for j in new['plan']['jobs'] if callbacks['confirmation'][j['id']]['callback_frames']==blocksize]
   y=np.arange(len(jobs))
   for name,dy,color in [('initial',-.12,'#969da4'),('confirmation',.12,'#287ea5')]:
    rows=[callbacks[name][j] for j in jobs]
    axes[0,col].errorbar([v['mean_ns_per_frame'] for v in rows],y+dy,xerr=[v['sd_ns_per_frame'] for v in rows],fmt='o',ms=4,color=color,capsize=2,label=name)
    med=np.array([v['p99_us_median'] for v in rows]);lo=np.array([v['p99_us_min'] for v in rows]);hi=np.array([v['p99_us_max'] for v in rows])
    axes[1,col].errorbar(med,y+dy,xerr=[med-lo,hi-med],fmt='o',ms=4,color=color,capsize=2,label=name)
   labels=[callbacks['confirmation'][j]['case_id'].rsplit('_',1)[0] for j in jobs]
   for ax in axes[:,col]:
    ax.set_yticks(y,labels,fontsize=8);ax.invert_yaxis();ax.set_xscale('log');ax.grid(axis='x',alpha=.2)
   axes[0,col].set(title=f'{blocksize}-frame callbacks',xlabel='Mean ns/stereo frame; SD across 10 runs')
   axes[1,col].set(xlabel='Callback p99 (µs); median and min–max across 10 runs')
  axes[0,0].legend(fontsize=8);fig.suptitle('RV06: 96,000-tap convolution, 48 kHz / stereo f64\nInitial ≥10 ms burn-in; confirmation ≥3 s burn-in; 10 runs each', fontsize=13);fig.savefig(FIG/'RV06-callback-confirmation.png',dpi=160);plt.close(fig)
  lines += ['', '### コールバックごとの時間分布', '', '[[assets/effects-2026-11-05/reverb/confirmation/RV06-callback-confirmation.png|alt=Initial and confirmation convolution mean and p99 callback times]]', '', '上段は各実行の平均処理時間を10実行で集計した平均とSD。下段は実行ごとのコールバックp99を10実行で集計した中央値と最小〜最大である。下段の区間は信頼区間ではない。大きい分割へ処理をまとめる効果を、平均時間と1回の呼出しの時間に分けて読む。1実行は4秒分・48kHzで、32/128/256frameの呼出し数は6000/1500/750回。時計の費用やOS割込みも含む測定条件は[RV06](Effects-Reverb-RV06-2026-11-05)に記録している。', '', '| 32frame構成 | 確認 平均ns/frame | 確認 p99中央値µs | 確認 観測maxµs |', '| --- | ---: | ---: | ---: |']
  for row in callbacks['confirmation'].values():
   if row['callback_frames']==32:lines.append(f"| {row['case_id']} | {row['mean_ns_per_frame']:.3f} | {row['p99_us_median']:.3f} | {row['observed_max_us']:.3f} |")
  lines += ['',f'[全バッファ長・実行別p99・観測最大]({base}/RV06-callback-summary.json)。観測最大は実時間実行の上限保証ではない。']

lines+=['','## 再現資料','',f'- [初回と確認の集計・音声照合結果]({base}/summary.json)',f'- [登録内容]({base}/registration.json)',f'- [図・表生成スクリプト]({base}/report_confirmation.py)',f'- [RV06コールバックの独立監査]({base}/RV06-callback-audit.json)',f'- [独立監査スクリプト]({base}/audit_rv06_callbacks.py)','- 初回の実験ソースと音響データは各RVページの再現資料へ収録している。']
(DATA/'summary.json').write_text(json.dumps(summaries,indent=2)+'\n');(ROOT/'reverb/manuscripts/Effects-Reverb-Confirmation-2026-11-05.md').write_text('\n'.join(lines)+'\n');print('completed families',list(summaries))
