from pathlib import Path
import json,csv,hashlib,subprocess
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');d=r/'results';id='E64-phaser-exp-audio';meta={'build':json.loads((r/'asm/phaser-exp-audio/metadata.json').read_text()),'execution':json.loads((d/'effects-e64-audio-run.metadata.json').read_text()),'implementations':{},'by_group':{}}
for key,name in [('before','snapshots/c23-delay-feedback'),('after','effects-c23-phaser-windows-exp')]:
 p=r/name;h=hashlib.sha256()
 for f in sorted((p/'src').rglob('*')):
  if f.is_file():h.update(f.relative_to(p).as_posix().encode()+b'\0');h.update(f.read_bytes())
 meta['implementations'][key]={'tree':name,'commit':subprocess.check_output(['git','-C',str(p),'rev-parse','HEAD'],text=True).strip(),'source_sha256':h.hexdigest()}
rows=list(csv.DictReader((d/'effects-e64-phaser-exp-windows-audio.csv').open()));labels=[]
for amp in [1,100000]:
 for eq in ['false','true']:
  rr=[a for a in rows if float(a['amplitude'])==amp and a['eq']==eq];labels.append(f'{amp:g}\nEQ {eq}');meta['by_group'][f'amp{amp}-eq{eq}']={k:max(float(a[k])for a in rr)for k in ['output_peak','peak_f64','rms_f64','peak_f32','rms_f32']}
fig,axs=plt.subplots(1,3,figsize=(11,3.6),layout='constrained')
for ax,metric in zip(axs,['peak_f64','peak_f32','rms_f32']):
 values=[a[metric]for a in meta['by_group'].values()];ax.bar(range(4),[max(x,1e-16)for x in values],color=['#4379a7','#8ab1d0','#bf7835','#dfb27e']);ax.set_yscale('log');ax.axhline(1e-4,c='#bd3333',ls='--');ax.set_xticks(range(4),labels);ax.set_title(metric);ax.set_ylabel('Maximum error across group');ax.grid(axis='y',alpha=.2)
 for i,x in enumerate(values):ax.annotate('0'if x==0 else f'{x:.2g}',(i,max(x,1e-16)),xytext=(0,4),textcoords='offset points',ha='center',fontsize=8)
fig.suptitle('Windows phaser: exp2 to exp coefficient conversion')
fig.savefig(d/'effects-e64-phaser-exp-audio.svg');(d/'effects-e64-phaser-exp-audio.metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
p=d/(id+'-candidate.patch');p.write_bytes(subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(r/'effects-c23-phaser-windows-exp'),'diff','d937f28','HEAD','--','src']))
body='''# E64: Windows Phaserの指数換算と誤差

Windowsのexp2がexpより遅いという数学関数比較を受け、Phaserが64sampleごとに行う音程倍率の換算を調べた。Windowsだけexp2(x)をexp(x×ln2)へ置き換え、Linuxは従来式を維持する。これは**音声精度実験**で、DSP速度測定は行っていない。

![Phaser指数換算の精度](effects-e64-phaser-exp-audio.svg)

4sample rate（44.1/48/96/192kHz）×入力振幅1/1e5×EQ有無、16条件320万frameを各OSで比較した。Phaser全設定を97sampleごとに更新し、Feedbackは±0.95、resetも通す。最大EQは全帯域+18dB、Q=10、Master+12dB。Windows MSVCの静的CRTをWine11で実行し、FTZ/DAZを有効化した。

|入力と後段|f64 peak誤差|f32 peak誤差|最大f32 RMS誤差|
|---|---:|---:|---:|
|振幅1・EQなし|2.44e−12|2.91e−11|4.60e−14|
|振幅1・最大EQ|7.46e−10|0|0|
|振幅1e5・EQなし|2.43e−7|9.77e−4|1.54e−6|
|振幅1e5・最大EQ|7.32e−5|0.5|8.84e−4|

Linuxは全条件でbit一致。Windowsの通常振幅では十分小さい差だが、最大観測出力1.05e9の条件でf32 RMSも1e−4を超えた。64sampleに1回の数学関数を置換する利益上限は小さく、この案は不採用とした。係数だけの誤差ではなく、帰還状態と後段EQを通した値で判断した。

基準C23 `6ffe564`、候補`e8f09b2`。全ソース・binary hash、コンパイラflagsは測定情報にある。ソース差分は固定main d937f28へ適用する。
'''
(r/'reports'/f'{id}.md').write_text(body)
c={'id':id,'kind':'microbenchmark','file':'effects-e64-phaser-exp-audio.metadata.json','title':'Windows Phaserの指数換算と誤差','problem':'64sampleごとのexp2費用を省けるか検証。','change':'Windowsだけexp(x ln2)へ換算。','result':'高出力のf32 RMS超過で不採用。','custom_report':f'reports/{id}.md','custom_figure':'results/effects-e64-phaser-exp-audio.svg','data_label':'全測定値・環境・ソースhash','standard_harness':False,'sources':['results/effects-c23-before.patch',f'results/{id}-candidate.patch','phaser-exp-audio-check.rs','build-phaser-exp-audio.py','run-phaser-exp-audio.py','prepare-phaser-exp-report.py','results/effects-e64-phaser-exp-linux-audio.csv','results/effects-e64-phaser-exp-windows-audio.csv']};(r/'reports'/f'{id}.json').write_text(json.dumps(c,ensure_ascii=False,indent=2)+'\n')
