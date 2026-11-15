from pathlib import Path
import json,re,csv,math,subprocess
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');d=r/'results';m=json.loads((d/'effects-e73-compressor-chain.metadata.json').read_text());matches=re.findall(r'^knee=(\S+) tested=(\d+) over_limit=(\d+) peak=(\S+)',m['targets']['windows']['summary'],re.M);rows=[{'knee_db':float(k),'tested':int(n),'over_limit':int(b),'peak_error':float(p)}for k,n,b,p in matches];assert len(rows)==6;m['by_knee']=rows
wave=list(csv.DictReader((d/'effects-e73-compressor-chain-wave.csv').open()));errors=[float(v['error'])for v in wave];m['waveform']['peak_error']=max(map(abs,errors));m['waveform']['rms_error']=math.sqrt(sum(x*x for x in errors)/len(errors));m['waveform']['rms_error_dbfs']=20*math.log10(m['waveform']['rms_error']);m['decision']='Reject E60: upstream gain error is amplified by existing tiny-Knee detector discontinuity. Keep existing detector behavior.';(d/'effects-e73-compressor-chain.metadata.json').write_text(json.dumps(m,indent=2)+'\n')
plt.rcParams.update({'font.size':10,'svg.fonttype':'none','svg.hashsalt':'compressor-chain-boundary'});fig,ax=plt.subplots(1,2,figsize=(10.8,3.5),layout='constrained')
ax[0].bar(range(6),[a['peak_error']for a in rows],color=['#477d9b','#bf4b45','#477d9b','#477d9b','#477d9b','#477d9b']);ax[0].set_yscale('log');ax[0].axhline(1e-4,color='#a43a35',ls='--',label='-80 dBFS');ax[0].set_xticks(range(6),['0','1e-200','1e-12','1e-6','0.1','6']);ax[0].set_xlabel('Second compressor Knee (dB)');ax[0].set_ylabel('Peak absolute difference');ax[0].set_title('555,129 boundary conditions per Knee');ax[0].set_ylim(1e-17,1);ax[0].grid(axis='y',alpha=.2);ax[0].legend();ax[0].annotate('2,047 failures\npeak 0.039805',(1,rows[1]['peak_error']),xytext=(1.5,.02),fontsize=9)
x=[int(a['sample'])for a in wave];ax[1].plot(x,[float(a['before'])for a in wave],label='Original exp2',c='#35749b');ax[1].plot(x,[float(a['after'])for a in wave],label='Candidate exp',c='#bd4942',ls='--');ax[1].set_xlabel('Sample');ax[1].set_ylabel('Output amplitude');ax[1].set_title(f'128-frame example: RMS {m["waveform"]["rms_error_dbfs"]:.2f} dBFS');ax[1].grid(alpha=.2);ax[1].legend();fig.suptitle('Windows compressor gain conversion: downstream boundary amplification');fig.savefig(d/'effects-e73-compressor-chain.svg');fig.savefig(r/'renders/effects-e73-compressor-chain.png',dpi=120)
patch=d/'effects-e73-compressor-exp.patch';patch.write_bytes(subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(r/'effects-c23-compressor-windows-exp'),'diff','6ffe564','860faaa','--','src/compressor.rs']))
body='''# E73: 2段CompressorのKnee境界と指数換算の誤差

E60のWindows向けgain計算を、2段のCompressorで比較した。1段目の微小な出力差が後段の極小Kneeで増幅され、音声誤差の目標を超える反例が見つかったため、**E60のexp置換は不採用**とする。これは音声精度の検証で、速度の実験は[E60](Optimization-12h-E60-compressor-windows-exp-2026-11-14)を参照する。

![2段Compressorの境界検証](effects-e73-compressor-chain.svg)

## 条件

基準C23 `6ffe564844c9d03e7b6540e64f5abd5d2ff84105` とE60 `860faaa1ca07311f26909ca630a7df99f74e2171` のCompressorを使用した。Windows x86_64 MSVC・静的CRTの実行コードをWine 11で動かし、FTZ/DAZを有効化した。

両段のRatio=4、Attack=Release=0 ms、Makeup=0 dB、Mix=100%。1段目のKnee=0、Threshold正規化値を0〜1の20,001点、入力を0.1／0.3／1／3とした。80,004条件のうち、候補間の出力が異なり、後段Thresholdの−60〜0 dBに収まる61,681条件を選んだ。後段Thresholdは基準出力のdB値から求めた正規化値と、その±4 ULPを使い、実際のパラメーターと同じ正規化値から実単位への計算を通す。各Kneeについて555,129条件を照合した。

| 後段Knee (dB) | 最大絶対差 | 1e−4超過条件 |
| ---: | ---: | ---: |
'''
for a in rows:body+=f'| {a["knee_db"]:.6g} | {a["peak_error"]:.10g} | {a["over_limit"]} / {a["tested"]} |\n'
body+='''
LinuxではE60が元の式を維持するため、1段目の80,004条件がbit一致した。WindowsではKnee≈1e−200に限って2,047条件が許容差を超え、最大差は0.039804988（約−28.00 dBFS）となった。

## 連続波形の再現

図右は、1段目Threshold正規化値0.00055、2段目0.290172604559971736、2段目Knee≈1e−200の例。128 sampleのうちsample 16〜111へ入力3を与え、前後を0とした。1段目の出力差は約8.67e−18だが、2段目は0.0074219464と0に分かれる。全128 sampleの誤差peakは0.0074219464、RMSは0.0064275941（−43.84 dBFS）であり、単発のf32丸め差だけではない。

旧検出式は線形振幅のlower_gain判定とlog10からのover計算を組み合わせている。境界の丸めによりoverがわずかに負でもsoft-kneeの二乗式へ入り、非常に小さい正Kneeで割ることで大きい減衰量になる場合がある。1段目のgain換算差がこの既存の不連続へ入力を移動させる。単体gainの誤差や一般的な741条件の比較が小さくても、今回の誤差目標を満たす根拠には十分でなかった。

既存のKnee境界の動作を変えてこの最適化を成立させる修正は行わず、E60を撤回する。走査CSVは最初の40反例、波形CSVは全128 sampleを保持し、全件数と最大値は測定JSONへ記録した。
'''
(r/'reports/E73-compressor-chain-boundary.md').write_text(body)
c={'id':'E73-compressor-chain-boundary','kind':'microbenchmark','file':'effects-e73-compressor-chain.metadata.json','title':'2段CompressorのKnee境界と指数換算の誤差','problem':'微小なgain換算差が後段の既存検出境界で増幅されないか確認する。','change':'E60の2段Compressorを範囲内設定で比較し、後段Knee0〜6dBの境界を走査。','result':'E60不採用。Knee≈1e−200で2047/555129条件が誤差1e−4を超え、最大0.039805。連続128sampleのRMS差も0.006428。','custom_report':'reports/E73-compressor-chain-boundary.md','custom_figure':'results/effects-e73-compressor-chain.svg','data_label':'境界走査・連続波形の検証記録','standard_harness':False,'sources':['results/effects-c23-before.patch','results/effects-e73-compressor-exp.patch','compressor-exp-chain-boundary.rs','check-compressor-exp-chain.py','compressor-exp-chain-wave.rs','check-compressor-exp-chain-wave.py','prepare-compressor-chain-report.py','results/effects-e73-compressor-chain-windows.csv','results/effects-e73-compressor-chain-wave.csv']};(r/'reports/E73-compressor-chain-boundary.json').write_text(json.dumps(c,ensure_ascii=False,indent=2)+'\n')
print('E73 report ready; figure',len((d/'effects-e73-compressor-chain.svg').read_bytes()),'bytes')
