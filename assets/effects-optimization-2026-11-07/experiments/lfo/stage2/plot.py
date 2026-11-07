from pathlib import Path
import json
import math
import statistics
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from scipy import stats

p = Path(__file__).resolve().parent
data = json.loads((p / "stage2-bench.json").read_text())
assert "end_utc" in data and len(data["runs"]) == 250
cases = [0,1,2,12,13]
names = ["base","rational","rational_inline_set","rational_noinline_coefficients","dependent_b"]
labels = ["Round-1 reference", "P/Q", "P/Q + inline setter", "P/Q + separate coefficients", "b = (1-a) sqrt(t)"]
colors = ["#465653","#dd8350","#eab785","#5a9283","#95b6ad"]
fig, ax = plt.subplots(figsize=(11.2,4.5), constrained_layout=True)
for i,(name,label,color) in enumerate(zip(names,labels,colors)):
    means=[];errors=[]
    for case in cases:
        values=[r["ns_per_frame"] for r in data["runs"] if r["variant"]==name and r["case"]==case]
        assert len(values)==10
        means.append(statistics.mean(values))
        errors.append(stats.t.ppf(.975,9)*statistics.stdev(values)/math.sqrt(10))
    ax.bar([x+(i-2)*.155 for x in range(5)],means,.145,label=label,color=color,
           yerr=errors,capsize=2,error_kw={"elinewidth":.8})
ax.set_xticks(range(5),["Fixed","Center (Hz)","Rate","Center (normalized)","Mix + Center conversion"])
ax.set_ylabel("Time (ns / stereo frame)")
ax.set_ylim(0,23)
ax.grid(axis="y",alpha=.2);ax.set_axisbelow(True)
ax.set_title("Phaser coefficient alternatives — component screening, 48 kHz")
ax.legend(ncol=3,loc="upper left",fontsize=8.5)
fig.supxlabel("10 shuffled paired blocks; 3 s cooldown; ≥50 ms burn-in/job; 4 s generated; mean ±95% t CI",fontsize=9)
fig.savefig(p/"stage2-cpu.png",dpi=160)
