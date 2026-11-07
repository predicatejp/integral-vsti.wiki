from pathlib import Path
import collections,json,os
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
assert(HERE/'results/complete.json').exists()
plan=json.loads((HERE/'plan.json').read_text());rows=json.loads((HERE/'results/comparisons.json').read_text());assert len(rows)==264
index={r['name']:r for r in rows};assert set(index)=={x['name']for x in plan['cases']}
candidates=['verified-split','compact','compact-master','compact-slice'];effects=['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']
lines=['# Synth設定配送の共同比較','','第1案の各FXを固定し、Synthのset_parametersだけを置換した。48 kHz、256 frame、4秒相当生成、100ms以上かつ最低1周のburn-in、10ブロック、5秒休止。全264対を単一Holm familyとして補正した。正確性は通常264対とMaster/FX同時変更64対を検証し、Offはbit一致を要求した。','','|候補|有意短縮|差未検出|有意悪化|','|---|---:|---:|---:|']
for c in candidates:
 counts=collections.Counter(x['classification']for x in rows if x['name'].startswith(c+'/'));lines.append(f"|{c}|{counts['faster']}|{counts['not_detected']}|{counts['slower']}|")
lines+=['','FX専用オートメーションでは短縮があっても、Voice設定を動かす条件で悪化が生じた。4案の一律採用は支持しない。これらは第1案に対する配送だけの独立比較であり、元draftに対する最終統合結果ではない。','','全精度328対PASS、性能5280実行を保存した。生値results/raw.jsonl、統計results/comparisons.json、音声audit audio-audit.json、追加同時変更audio-only-plan.json。']
(HERE/'RESULTS.md').write_text('\n'.join(lines)+'\n')
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'plot-cache'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
for kind in ['voice','effect']:
 cases=[]
 for fx in effects:
  cases += [(fx,c['original_case'].split('/48000/',1)[-1])for c in plan['cases']if c['candidate']==candidates[0]and c['effect']==fx and(c['original_case'].split('/48000/',1)[-1].startswith('fx/')==(kind=='effect'))]
 matrix=np.zeros((len(cases),4));significant=np.zeros(matrix.shape,dtype=bool)
 for i,(fx,case)in enumerate(cases):
  for j,candidate in enumerate(candidates):
   row=index[f'{candidate}/standard/{fx}/48000/{case}'];matrix[i,j]=row['change_percent'];significant[i,j]=row['p_holm']is not None and row['p_holm']<.05
 fig,ax=plt.subplots(figsize=(9,max(9,len(cases)*.34)),layout='constrained')
 im=ax.imshow(matrix,cmap='RdBu_r',vmin=-5,vmax=5,aspect='auto')
 for i in range(matrix.shape[0]):
  for j in range(matrix.shape[1]):ax.text(j,i,f'{matrix[i,j]:+.1f}'+('*'if significant[i,j]else''),ha='center',va='center',fontsize=11,color='white'if abs(matrix[i,j])>3.5 else'black')
 ax.set_xticks(range(4),candidates,rotation=15,ha='right',fontsize=11);ax.set_yticks(range(len(cases)),[fx+'/'+case for fx,case in cases],fontsize=11)
 ax.set_title('Synth parameter delivery: '+('ordinary/Voice cases'if kind=='voice'else'effect automation')+'\nPaired mean time change (%), negative is faster')
 fig.colorbar(im,ax=ax,label='Change (%) — color saturated at ±5%',extend='both',shrink=.6)
 fig.supxlabel('N=10 blocks. * Holm-adjusted p<.05 across all 264 comparisons.\nValues are means relative to the first-candidate baseline; audio passed all 328 pairs.',fontsize=10)
 fig.savefig(HERE/f'{kind}-comparison.png',dpi=160);plt.close(fig)
print('shared report saved')
