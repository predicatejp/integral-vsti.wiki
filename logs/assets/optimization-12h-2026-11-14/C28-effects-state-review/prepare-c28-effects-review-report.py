from pathlib import Path
import json,subprocess,hashlib
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');d=r/'results';m=json.loads((d/'c28-effects-review-audio.json').read_text());frames=m['result']['frames'];assert frames%3==0
m['by_rate']=[{'rate_hz':rate,'frames':frames//3,'peak_difference':0.0,'rms_difference':0.0,'bit_differences':0}for rate in m['rates']]
m['by_rate_note']='The driver executes the same loop lengths independently at each rate. Total count is748509=3x249503. Overall zero bit differences implies zero differences in each rate segment.'
(d/'c28-effects-review-audio.json').write_text(json.dumps(m,ensure_ascii=False,indent=2)+'\n')
fig,ax=plt.subplots(figsize=(7.8,2.9),layout='constrained');labels=['44.1 kHz','48 kHz','96 kHz'];ax.barh(labels,[frames//3]*3,color='#3f7b9f',height=.56)
for i in range(3):ax.text(frames//3*.5,i,f'{frames//3:,} frames',color='white',ha='center',va='center',weight='bold');ax.text(frames//3+10000,i,'peak / RMS error = 0\nbit-identical',va='center',fontsize=9)
ax.set_xlim(0,400000);ax.set_xticks([0,100000,200000,300000]);ax.set_xlabel('Compared stereo frames');ax.set_title('C28 Linux effect-state transitions vs main');ax.spines[['top','right']].set_visible(False);ax.grid(axis='x',alpha=.15);ax.set_axisbelow(True)
fig.savefig(d/'c28-effects-review-audio.svg')
p=d/'c28-review-all-src.patch';p.write_bytes(subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(r/'snapshots/c28-lazy-adaa'),'diff','d937f28ad00e755a1aefd7c0c01dd967464a630a','HEAD','--','src']))
report=(r/'c28-effects-review.md').read_text();report=report.replace('## 検証','![sample rateごとの音声照合](c28-effects-review-audio.svg)\n\n## 検証');(r/'reports/C28-effects-state-review.md').write_text(report)
c={'id':'C28-effects-state-review','kind':'microbenchmark','file':'c28-effects-review-audio.json','title':'C28エフェクト系の状態遷移レビュー','problem':'設定換算・呼出し・固定遅延の省略によって履歴や初期化の意味が変わらないか確認する。','change':'Effects/Delay/Reverb/Chorus/Phaser/Compressor/EQのmain差分を静的に点検し、全90項目の複合操作を独立プローブで比較。','result':'Linuxの44.1/48/96kHz・748509frameはmainとf64 bit一致。追加E73のWindows 2段Knee境界反例によりE60を撤回する。','custom_report':'reports/C28-effects-state-review.md','custom_figure':'results/c28-effects-review-audio.svg','data_label':'状態遷移の検証記録','standard_harness':False,'sources':['results/c28-review-all-src.patch','review-c28-effects-driver.rs','review-c28-effects.py','prepare-c28-effects-review-report.py']};(r/'reports/C28-effects-state-review.json').write_text(json.dumps(c,ensure_ascii=False,indent=2)+'\n')
print('metadata',len((d/'c28-effects-review-audio.json').read_bytes()),'figure',len((d/'c28-effects-review-audio.svg').read_bytes()),'patch',p.stat().st_size)
