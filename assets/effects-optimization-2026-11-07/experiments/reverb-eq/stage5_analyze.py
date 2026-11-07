from pathlib import Path
import json
import numpy as np
from scipy import stats

R=Path(__file__).resolve().parent/'stage5'
observations=json.loads((R/'performance-observations.json').read_text())
rows=[]
for mode in ['fixed','decay','damping']:
    subset={(r['block'],r['side']):r['ns'] for r in observations if r['mode']==mode}
    assert len(subset)==20
    a=np.array([subset[(i,'before')] for i in range(10)])
    b=np.array([subset[(i,'after')] for i in range(10)])
    d=b-a;test=stats.ttest_rel(b,a);ci=test.confidence_interval()
    def describe(v):return dict(mean=float(v.mean()),sd=float(v.std(ddof=1)),median=float(np.median(v)),minimum=float(v.min()),maximum=float(v.max()))
    rows.append(dict(mode=mode,blocks=10,unit='ns/stereo frame',
                     before_name='Pade[3/3]/4',after_name='Pade[2/2]/8',
                     before=describe(a),after=describe(b),difference=describe(d),
                     difference_ci95=[float(ci.low),float(ci.high)],
                     t=float(test.statistic),p=float(test.pvalue),
                     shapiro_p=float(stats.shapiro(d).pvalue),
                     percent_change=float((b.mean()/a.mean()-1)*100)))
last=0.
for i,row in enumerate(sorted(rows,key=lambda r:r['p'])):
    last=max(last,min(1.,(3-i)*row['p']));row['holm_p']=last
(R/'comparison-summary.json').write_text(json.dumps(rows,indent=2))
lines=['# Padé係数2方式の直接比較','',
       '対照はPadé[3/3]/4、候補はPadé[2/2]/8。両方とも第1候補のf64共通リング・State・サンプル処理を使用し、Decay係数の式だけが異なる。',
       '10ブロック、ブロック内全条件shuffle、各実行100 ms以上と最低1周のburn-in、4秒相当生成の測定、ブロック間5秒。CPUを固定し共通計時ロックを使用した。',
       '95%信頼区間は比較単位のpointwise区間。3条件の対応t検定へHolm補正を適用した。差が明確でなければ、精度余裕が大きく二乗2回で済むPadé[3/3]/4を選ぶ方針を事前に定めた。','',
       '| 条件 | Padé[3/3]/4 ns | Padé[2/2]/8 ns | 変化 | 対応差95%CI (ns/frame) | Holm p |',
       '|---|---:|---:|---:|---|---:|']
for r in rows:
    lo,hi=r['difference_ci95']
    lines.append(f"| {r['mode']} | {r['before']['mean']:.4f} | {r['after']['mean']:.4f} | {r['percent_change']:+.2f}% | [{lo:+.4f}, {hi:+.4f}] | {r['holm_p']:.4g} |")
lines+=['','[係数領域とRustテスト](domain-and-tests.md)で精度・安定性・テストの基準を説明する。']
(R/'README.md').write_text('\n'.join(lines)+'\n')
print(json.dumps(rows,indent=2))
