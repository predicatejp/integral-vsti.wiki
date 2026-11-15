from pathlib import Path
import json
import math
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from scipy import stats

p=Path(__file__).resolve().parent
rows=[r for r in json.loads((p/"summary.json").read_text())["new_comparisons"] if r["baseline"]=="first"]
names={0:"Fixed",1:"Feedback",2:"Rate",4:"Short / +95% FB",6:"Bypass",8:"Reset",14:"Short / −95% FB",15:"Long / +95% FB",16:"Rapid Rate"}
fig,(a,b)=plt.subplots(1,2,figsize=(12,5.3),constrained_layout=True)
positions=list(range(len(rows)))
for dx,key,label,color in [(-.18,"before","First candidate","#546662"),(.18,"after","One store removed","#35a382")]:
    means=[r[key+"_mean"] for r in rows]
    errors=[stats.t.ppf(.975,9)*r[key+"_sd"]/math.sqrt(10) for r in rows]
    a.barh([i+dx for i in positions],means,.34,label=label,color=color,xerr=errors,error_kw={"elinewidth":.7},capsize=2)
a.set_yticks(positions,[names[r["case"]] for r in rows]);a.invert_yaxis();a.set_xlabel("ns / stereo frame");a.legend(fontsize=9)
for i,r in enumerate(rows):
    mean=r["difference_mean"];lo,hi=r["difference_ci95"]
    b.errorbar(mean,i,xerr=[[mean-lo],[hi-mean]],fmt="o",color="#168466" if r["classification_holm_15"]=="faster" else "#7f8b87",capsize=3)
b.axvline(0,color="#35403d",lw=.8);b.set_yticks(positions,[names[r["case"]] for r in rows]);b.invert_yaxis()
b.set_xlabel("Paired change (ns / stereo frame; negative is faster)")
for ax in [a,b]:ax.grid(axis="x",alpha=.2);ax.set_axisbelow(True)
fig.suptitle("Flanger: remove the overwritten input store — 48 kHz component screen")
fig.supxlabel("10 shuffled blocks; 3 s cooldown; ≥50 ms burn-in/job. Mean / paired difference ±95% t CI. Green: Holm-15 significant.",fontsize=8.5)
fig.savefig(p/"store-cpu.png",dpi=160)
