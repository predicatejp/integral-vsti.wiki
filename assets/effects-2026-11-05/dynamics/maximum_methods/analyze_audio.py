#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import hashlib,json,os,subprocess,tempfile
import numpy as np
ROOT=Path(__file__).resolve().parent
OUT=ROOT.parent/'results/maximum-methods';OUT.mkdir(exist_ok=True)
os.environ.setdefault('MPLCONFIGDIR',str(OUT/'mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

operations=json.loads(subprocess.check_output([str(ROOT/'dynamics-bench'),'operations'],text=True))
(OUT/'operations.json').write_text(json.dumps(operations,indent=2)+'\n')
records=[];arrays={}
with tempfile.TemporaryDirectory()as temp:
 for signal in ['music','stress']:
  for lookahead in [5,10]:
   pair={};meta={}
   for method in ['deque','tree']:
    path=Path(temp)/f'{method}.bin'
    meta[method]=json.loads(subprocess.check_output([str(ROOT/'dynamics-bench'),'render',method,'48000',str(lookahead),signal,'4096',str(path)],text=True))
    pair[method]=np.fromfile(path,dtype='<f8').reshape(-1,5)
   exact=np.array_equal(pair['deque'].view(np.uint64),pair['tree'].view(np.uint64))
   assert exact
   records.append({'signal':signal,'lookahead_ms':lookahead,'samples_per_channel':4096,'exact_bits':bool(exact),'maximum_absolute_output_difference':float(np.max(np.abs(pair['deque'][:,2:4]-pair['tree'][:,2:4]))),'metadata':meta})
   arrays[f'{signal}_{lookahead}']=pair['deque']
np.savez_compressed(OUT/'audio.npz',**arrays)
result={'cases':records,'binary_sha256':hashlib.sha256((ROOT/'dynamics-bench').read_bytes()).hexdigest(),
 'tests':'tests.log: 8 tests; includes existing MaxBox output/gain bits, common State, dynamic parameters, naive maximum, counted/uncounted path, varying chunks, and allocation/deallocation 0.',
 'audio_layout':'One shared array per condition because both methods have identical bits. Columns: inputL,inputR,outputL,outputR,gain.'}
(OUT/'audio-validation.json').write_text(json.dumps(result,indent=2)+'\n')
fig,axes=plt.subplots(2,2,figsize=(12,7),layout='constrained')
for row,signal in enumerate(['music','stress']):
 for col,lookahead in enumerate([5,10]):
  a=arrays[f'{signal}_{lookahead}'];ax=axes[row,col];n=np.arange(len(a))/48
  ax.plot(n,a[:,0],label='Input',alpha=.6);ax.plot(n,a[:,2],label='Deque / tree: identical output')
  ax.set(title=f'{signal}, lookahead {lookahead} ms',xlabel='Time (ms)',ylabel='Amplitude');ax.grid(alpha=.25)
  if row==col==0:ax.legend(fontsize=8)
fig.savefig(OUT/'identical-audio.png',dpi=150);plt.close(fig)
selected=[r for r in operations['cases']if r['rate']==48000]
labels=[f"{r['signal']} / {r['lookahead_ms']} ms"for r in selected];x=np.arange(len(selected))
fig,axes=plt.subplots(1,2,figsize=(12,4.5),layout='constrained')
for i,(label,key) in enumerate([('Deque','deque'),('Segment tree','tree')]):
 axes[0].bar(x+(i-.5)*.35,[r[key]['total_comparisons']/r['frames']for r in selected],.35,label=label)
 axes[1].bar(x+(i-.5)*.35,[r['deque']['maximum_comparisons_per_sample']if key=='deque'else r['tree']['maximum_node_updates_per_sample']for r in selected],.35,label=label)
for ax in axes:ax.set_xticks(x,labels,rotation=15);ax.set_ylabel('Comparisons per stereo frame');ax.grid(axis='y',alpha=.25);ax.legend()
axes[0].set_title('Whole-sequence average: operation counts')
axes[1].set_title('Largest single-frame count: not a time bound')
fig.savefig(OUT/'operation-counts.png',dpi=150);plt.close(fig)
print(json.dumps({'audio_cases':len(records),'all_exact':True,'operation_cases':len(operations['cases'])}))
