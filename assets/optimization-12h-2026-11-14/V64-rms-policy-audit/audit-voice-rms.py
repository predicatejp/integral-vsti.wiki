import hashlib,json,math,pathlib,sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=pathlib.Path(sys.argv[1]);out=r/'results';limit=1e-4
specs=[
 ('E1b stress','Envelope傾き・追加条件','envelope-stress-audio.json'),
 ('C09 coherent','Envelope傾き・高振幅条件','voice-c09-coherent.json'),
 ('C10 exact','Envelope元式へ戻した対照','voice-c10-coherent.json'),
 ('F1 stress','プリワープ9段有理式・追加条件','prewarp-stress-audio.json'),
 ('F1b coherent','プリワープ5/9段有理式・高振幅条件','voice-prewarp-coherent.json'),
 ('M2 coherent','Windows cutoff exp・高振幅条件','cutoff-exp-windows-coherent.json'),
]
def db(x):return 20*math.log10(x) if x else None
rows=[]
for short,label,filename in specs:
 p=out/filename;raw=p.read_bytes();d=json.loads(raw);cases=d['results'];metrics={}
 for key in ['rms','float32_rms','max_abs','float32_max_abs']:
  q=max(cases,key=lambda v:v[key]);metrics[key]={'value':q[key],'dbfs':db(q[key]),'name':q['name'],'rate':q['rate'],'overrides':q.get('overrides',[])}
 rmsbad=[{'name':c['name'],'rate':c['rate'],'rms':c['rms'],'float32_rms':c['float32_rms']} for c in cases if max(c['rms'],c['float32_rms'])>limit]
 peakbad=[{'name':c['name'],'rate':c['rate']} for c in cases if max(c['max_abs'],c['float32_max_abs'])>limit]
 row={'label':label,'short':short,'file':filename,'file_sha256':hashlib.sha256(raw).hexdigest(),'reference_commit':d['implementations']['reference']['commit'],'candidate_commit':d['implementations']['candidate']['commit'],'case_count':len(cases),'metrics':metrics,'absolute_rms_failures':rmsbad,'peak_failures':peakbad,'rms_passed':not rmsbad};rows.append(row)
result={'criterion':'absolute RMS <= 1e-4 in f64 and f32-rounded outputs; peak reported separately','limit':limit,'source_files_modified':False,'comparisons':rows}
(out/'voice-rms-policy-audit.json').write_text(json.dumps(result,indent=2,ensure_ascii=False)+'\n')
fig,axes=plt.subplots(1,2,figsize=(11,4),sharey=True)
for ax,key,title in zip(axes,['rms','float32_rms'],['f64 absolute error RMS','After f32 output rounding']):
 vals=[max(-260,x['metrics'][key]['dbfs'] or -260) for x in rows]
 ax.barh([x['short']for x in rows],[v+265 for v in vals],left=-265,color='#24769c');ax.invert_yaxis();ax.axvline(-80,color='#b33a3a',linestyle='--');ax.set_xlim(-265,-60);ax.set_xlabel('dBFS');ax.set_title(title);ax.grid(axis='x',alpha=.2)
 for i,(x,v) in enumerate(zip(rows,vals)):ax.text(v+2,i,'exact' if x['metrics'][key]['value']==0 else f'{v:.1f}',va='center',fontsize=9)
fig.suptitle('Preserved audio records re-evaluated with absolute RMS');fig.tight_layout();fig.savefig(out/'voice-rms-policy-audit.svg');plt.close(fig)
text='''# Envelope・プリワープの誤差指標の再評価

音声波形は、今回の目標である**絶対誤差RMSが−80 dBFS以下（1e−4以下）**で判定し、ピーク誤差を別に示す。以前の追加peakゲートによる判定を保存済みデータから監査した。基準波形は全件mainの`d937f28ad00e755a1aefd7c0c01dd967464a630a`。参照RMSで除した相対値への置換や、波形の正規化は行っていない。

![絶対誤差RMSの再評価](assets/voice-rms-policy-audit.svg)

| 比較 | 条件数 | f64最大RMS（dBFS） | f32出力最大RMS（dBFS） | f32最大peak（dBFS） | 旧peak超過 | RMS超過 |
|---|---:|---:|---:|---:|---:|---:|
'''
def fmt(x):return '0（完全一致）' if not x else f'{db(x):.2f}'
for q in rows:
 m=q['metrics'];text+=f"| {q['label']} | {q['case_count']} | {fmt(m['rms']['value'])} | {fmt(m['float32_rms']['value'])} | {fmt(m['float32_max_abs']['value'])} | {len(q['peak_failures'])} | {len(q['absolute_rms_failures'])} |\n"
text+='''
保存された上記比較では、**絶対RMSも超えた条件は0件**だった。F1b・C09・M2の旧不合格はpeakだけによるものである。高振幅条件では参照信号が約+100 dBFSまで増幅され、f64の小差がf32への丸め境界を越えると、少数点に大きい絶対差が現れる。RMSとpeakは別々の意味を持つ指標として示す。

C09は元のtanを使用しEnvelopeの傾き変更を含む統合版、C10はそこからEnvelopeを元式へ戻した対照版である。C09の高振幅24条件で生じた最大f32 RMSは−93.36 dBFS、C10は全24条件で完全一致だった。E1b単独の追加348条件も目標を満たしている。

有理式F1の追加348条件とF1bの高振幅18条件は実装が異なるため、1つの試験集合へ混ぜて集計していない。これらは音声誤差の再評価であり、各実装の速度・複雑さ・統合後の結果は個別の性能実験で判断する。

## 最大値の条件と出典

'''
for q in rows:
 m=q['metrics']['float32_rms'];text+=f"- **{q['label']}**：候補`{q['candidate_commit']}`、f32 RMS最大`{m['name']}` / {m['rate']} Hz、{m['value']:.12g}。記録`{q['file']}`、SHA-256 `{q['file_sha256']}`。\n"
text+='''
上表のRMSは旧記録にある左右結合値である。チャンネル別RMSは結合RMSの√2倍以下なので、最大6.23915e−5から求まる上限8.82349e−5も1e−4未満となり、各チャンネルの条件も満たす。最終統合版はチャンネル別RMSを直接記録する。

後段にCompressorを接続した新しい境界検査では、E1b・F1bとも別途RMS超過の反例が見つかった。この表は保存済みの比較条件における指標監査であり、近似式の最終採用を意味しない。

元JSONの`passed`と`peak_limit`は初回の判定記録として保持した。再評価は`voice-rms-policy-audit.json`へ別保存し、入力ファイルのSHA-256・最大値・全超過条件を記録した。
'''
(r/'reports/V64-rms-policy-audit.md').write_text(text)
for q in rows:print(q['short'],q['case_count'],q['metrics']['float32_rms']['value'],len(q['peak_failures']),len(q['absolute_rms_failures']))
