from pathlib import Path
import collections,hashlib,json,math,os
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
assert(HERE/'complete.json').exists()
plan=json.loads((HERE/'plan.json').read_text());manifest=json.loads((HERE/'manifest.json').read_text());rows=json.loads((HERE/'comparisons.json').read_text());audio=json.loads((HERE/'audio-summary.json').read_text())
assert len(rows)==len(plan['comparisons'])==157 and all(r['difference_n']==10 for r in rows)
for name,digest in manifest['source_sha256'].items():assert hashlib.sha256((HERE/name).read_bytes()).hexdigest()==digest
for name,digest in manifest['binary_sha256'].items():assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==digest
(HERE/'post-run-verification.json').write_text(json.dumps({'plan_sha256':hashlib.sha256((HERE/'plan.json').read_bytes()).hexdigest(),'source_and_binary_unchanged':True,'comparisons':len(rows)},indent=2)+'\n')
precision={x['variant']:x for x in audio}
def passes(v):
 a=precision[v];return a['normal_max_relative_rms']<=1e-4 and a['long_time_max_relative_rms']<=1e-4 and a['max_ceiling_over']<=1e-9 and a['off_silence_bit_identical']and a['tiny_knee_boundary_pass']is not False
labels={0:'Fixed',1:'Low input',4:'All parameters changing',5:'Off',7:'Silence'}
lines=['# 単体候補の共通文脈比較','','43候補をコピー固定した共通ハーネスで比較した。48 kHz / 8192 stereo-frame入力の反復、150 ms以上かつ最低1周のburn-in、400 ms以上計測、10無作為ブロック、休止5秒。1ブロック141実行。対応157比較を単一Holm familyとし、各group/caseのbaselineを同ブロック内の候補へ共用した。CIは対応差の個別95%信頼区間。負の差は短縮。','','初期screen01〜07の時間とは混合しない。これは旧binaryの再現ではなく、新しく固定したsourceと明示的なburn条件による比較である。case4は全設定を動かす計算負荷診断で、通常の演奏autoの代表とは区別する。','','## 最終候補に関係する比較','','|対照・候補・条件|前 ns/frame|後 ns/frame|差 %|差95% CI ns|Holm p|判定|','|---|---:|---:|---:|---:|---:|---|']
selected=['compressor_exp2','compressor_conservative_peak_flush','limiter_u32']
chosen=[r for r in rows if r['after']in selected]
for r in chosen:lines.append(f"|{r['name']}|{r['before_mean']:.4f}|{r['after_mean']:.4f}|{r['change_percent']:+.3f}|[{r['ci95_low']:+.4f}, {r['ci95_high']:+.4f}]|{r['p_holm']:.5g}|{r['classification']}|")
lines+=['','## 精度判定','','|候補|通常RMS比|長時定数RMS比|最大Ceiling超過|極小Knee境界|総合|','|---|---:|---:|---:|---|---|']
for a in audio:
 knee='—'if a['tiny_knee_boundary_pass']is None else('一致'if a['tiny_knee_boundary_pass']else'不一致')
 lines.append(f"|{a['variant']}|{a['normal_max_relative_rms']:.4g}|{a['long_time_max_relative_rms']:.4g}|{a['max_ceiling_over']:.4g}|{knee}|{'PASS'if passes(a['variant'])else'FAIL'}|")
lines+=['','元draftは極小Knee境界で丸め由来の巨大減衰を作る。今回の比較では元波形との差を制限するため、この挙動を変える候補は速度によらず除外する。参照出力が0で候補が非0の場合は、相対RMSをnullとstatusで表し、最大絶対差を保持した。','','全観測raw.jsonl、全統計comparisons.json/statistics.json、精度audio-errors.json、source/binary/planの指紋manifest.json、計時後照合post-run-verification.jsonを保存した。']
(HERE/'RESULTS.md').write_text('\n'.join(lines)+'\n')
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'plot-cache'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
colors={'faster':'#167c55','slower':'#b63b32','not_detected':'#62767b','undefined':'#777777'}
for fx in ['compressor','limiter']:
 data=[r for r in rows if r['reference']=='draft'and r['after'].startswith(fx+'_')and r['case']in[0,4,5]]
 variants=sorted({r['after']for r in data});index={(r['after'],r['case']):r for r in data}
 matrix=np.array([[index[(v,c)]['change_percent']for c in[0,4,5]]for v in variants]);fig,ax=plt.subplots(figsize=(10,max(8,len(variants)*.34)),layout='constrained')
 im=ax.imshow(matrix,cmap='RdBu_r',vmin=-50,vmax=50,aspect='auto')
 for i,v in enumerate(variants):
  for j,c in enumerate([0,4,5]):
   r=index[(v,c)];star='*'if r['p_holm']is not None and r['p_holm']<.05 else''
   ax.text(j,i,f'{matrix[i,j]:+.1f}{star}',ha='center',va='center',fontsize=11,color='white'if abs(matrix[i,j])>35 else'black')
 ax.set_xticks(range(3),[labels[c]for c in[0,4,5]],fontsize=11)
 ax.set_yticks(range(len(variants)),[v.removeprefix(fx+'_')+(' †'if not passes(v)else'')for v in variants],fontsize=11)
 ax.set_title(f'{fx.title()}: new common-context component comparison\nMean time change (%) vs original draft; negative is faster')
 fig.colorbar(im,ax=ax,label='Change (%) — color saturated at ±50%',extend='both',shrink=.6)
 fig.supxlabel('N=10 blocks; * Holm p<.05 across all 157 comparisons.\n† Precision failure. All-parameters-changing is a diagnostic workload.',fontsize=10)
 fig.savefig(HERE/f'{fx}-candidates.png',dpi=160);plt.close(fig)
fig,ax=plt.subplots(figsize=(11,8),layout='constrained')
for i,r in enumerate(chosen):
 p=r['change_percent'];low=r['ci95_low']/r['before_mean']*100;high=r['ci95_high']/r['before_mean']*100
 ax.errorbar(p,i,xerr=[[max(0,p-low)],[max(0,high-p)]],fmt='o',color=colors[r['classification']],capsize=3)
ax.set_yticks(range(len(chosen)),[r['reference']+'/'+r['after'].removeprefix('compressor_').removeprefix('limiter_')+'/'+labels[r['case']]for r in chosen],fontsize=10);ax.invert_yaxis();ax.axvline(0,color='#333333',lw=1);ax.grid(axis='x',alpha=.2)
ax.set_xlabel('Paired mean time change (%) — negative is faster');ax.set_title('Conservative Compressor and u32 Limiter candidates')
fig.supxlabel('N=10 paired blocks; bars are pointwise 95% CI for difference / observed before mean.\nGreen/red: faster/slower after Holm correction across all 157 comparisons; gray: not detected.',fontsize=9)
fig.savefig(HERE/'selected-candidates.png',dpi=160);plt.close(fig)
print('common report complete',flush=True)
extra=[r for r in rows if r['reference']!='draft'or r['case']not in[0,4,5]]
assert len(extra)==34
fig,ax=plt.subplots(figsize=(12,12),layout='constrained')
for i,r in enumerate(extra):
 p=r['change_percent'];low=r['ci95_low']/r['before_mean']*100;high=r['ci95_high']/r['before_mean']*100
 ax.errorbar(p,i,xerr=[[max(0,p-low)],[max(0,high-p)]],fmt='o',color=colors[r['classification']],capsize=3,markersize=4)
ax.set_yticks(range(len(extra)),[r['reference']+'/'+r['after'].removeprefix('compressor_').removeprefix('limiter_')+'/'+labels[r['case']]+(' †'if not passes(r['after'])else'')for r in extra],fontsize=10)
ax.invert_yaxis();ax.axvline(0,color='#333333',lw=1);ax.grid(axis='x',alpha=.2)
ax.set_xlabel('Paired mean time change (%) — negative is faster');ax.set_title('Additional low-input/silence and alternative-reference comparisons')
fig.supxlabel('N=10 paired blocks; pointwise 95% CI for difference / observed before mean.\nGreen/red: Holm faster/slower across all 157 comparisons; gray: not detected; † precision failure.',fontsize=10)
fig.savefig(HERE/'additional-comparisons.png',dpi=160);plt.close(fig)
coverage={}
for r in rows:
 coverage[r['name']]=('additional-comparisons.png'if r in extra else r['after'].split('_',1)[0]+'-candidates.png')
assert len(coverage)==157
(HERE/'figure-coverage.json').write_text(json.dumps(coverage,indent=2)+'\n')
print('figure coverage 157/157',flush=True)
