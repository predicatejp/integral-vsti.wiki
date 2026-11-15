from pathlib import Path
import json
import statistics
from scipy import stats

p=Path(__file__).resolve().parent
data=json.loads((p/"bench.json").read_text());assert data["complete"]
rows=[]
for label in ["original","first"]:
    for case in sorted({r["case"] for r in data["runs"] if r["baseline"]==label}):
        a=sorted([r for r in data["runs"] if r["baseline"]==label and r["case"]==case and r["variant"]=="base"],key=lambda r:r["block"])
        b=sorted([r for r in data["runs"] if r["baseline"]==label and r["case"]==case and r["variant"]=="single"],key=lambda r:r["block"])
        assert [r["block"] for r in a]==[r["block"] for r in b]==list(range(10))
        x=[r["ns_per_frame"] for r in a];y=[r["ns_per_frame"] for r in b];d=[q-v for q,v in zip(y,x)]
        test=stats.ttest_rel(y,x);ci=test.confidence_interval()
        rows.append({"baseline":label,"case":case,"blocks":10,"before_mean":statistics.mean(x),"after_mean":statistics.mean(y),
            "before_sd":statistics.stdev(x),"after_sd":statistics.stdev(y),"before_median":statistics.median(x),"after_median":statistics.median(y),
            "before_min":min(x),"before_max":max(x),"after_min":min(y),"after_max":max(y),
            "difference_mean":statistics.mean(d),"difference_sd":statistics.stdev(d),"difference_median":statistics.median(d),
            "difference_min":min(d),"difference_max":max(d),"difference_ci95":[ci.low,ci.high],
            "change_percent":100*statistics.mean(d)/statistics.mean(x),"t":float(test.statistic),"df":int(test.df),"p":float(test.pvalue),
            "minimum_burn_rounds":min(r["burn_rounds"] for r in a+b),"data":"bench.json"})
old=json.loads((p.parent/"screening-summary.json").read_text())
previous=[r for r in old["timing"] if r["effect"]=="flanger" and r["variant"]=="single_write"]
errors=json.loads((p/"error.json").read_text())["runs"]
previous_adjusted=0.0
for rank,row in enumerate(sorted(rows,key=lambda r:r["p"])):
    previous_adjusted=max(previous_adjusted,min(1.0,(len(rows)-rank)*row["p"]))
    row["p_holm_15"]=previous_adjusted
    row["classification_holm_15"]=("faster" if row["difference_mean"]<0 else "slower") if previous_adjusted<0.05 else "not_detected"
output={"purpose":"one store removed only; first and original are separate paired baselines", "time_unit":"ns/stereo frame",
        "new_audio_cases":len(errors),"new_audio_all_bit_identical":all(r["exact"] for r in errors),
        "new_audio_all_finite":all(r["finite"] for r in errors),"new_comparisons":rows,
        "previous_original_normal_comparisons":previous,"inference":"Holm correction across all 15 new paired comparisons; previous normal comparisons are a separate historical series; whole-Synth confirmation is separate"}
(p/"summary.json").write_text(json.dumps(output,indent=2)+"\n")
for r in rows:print(r["baseline"],r["case"],f'{r["before_mean"]:.5f}->{r["after_mean"]:.5f}',f'{r["change_percent"]:+.2f}%',f'p={r["p"]:.4g}')
