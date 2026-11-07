from pathlib import Path
import argparse
import hashlib
import json
import random
import subprocess
import time
import fcntl

p=Path(__file__).resolve().parent
a=argparse.ArgumentParser();a.add_argument("mode",choices=["error","bench"]);args=a.parse_args()
if args.mode=="bench":
    guard=(p.parents[2]/"perf.lock").open("a");fcntl.flock(guard,fcntl.LOCK_EX)
rng=random.Random(20261107131)
plan={"mode":args.mode,"seed":20261107131,"blocks":10 if args.mode=="bench" else 1,
      "burn_in_seconds":.05 if args.mode=="bench" else 0,"cooldown_seconds":3 if args.mode=="bench" else 0,
      "seconds":4,"source_sha256":{str(f.relative_to(p)):hashlib.sha256(f.read_bytes()).hexdigest()
      for f in p.glob("*/variants/*.rs")},"runs":[]}
jobs=[]
for label in ["first","original"]:
    cases=list(range(11))+[14,15,16] if args.mode=="error" and label=="first" else [14,15,16]
    if args.mode=="bench":cases=[0,1,2,4,6,8,14,15,16] if label=="first" else [4,6,8,14,15,16]
    for case in cases:
        for rate in ([44100,48000,96000,192000] if args.mode=="error" else [48000]):
            for variant in (["single"] if args.mode=="error" else ["base","single"]):
                jobs.append((label,case,rate,variant))
plan["jobs"]=jobs
for block in range(plan["blocks"]):
    order=jobs.copy();rng.shuffle(order)
    for label,case,rate,variant in order:
        result=subprocess.check_output([str(p/label/"harness"),args.mode,"flanger",variant,str(case),str(rate),"4"],text=True)
        plan["runs"].append({"block":block,"baseline":label,"case":case,"rate":rate,"variant":variant,**json.loads(result)})
    (p/f"{args.mode}.json").write_text(json.dumps(plan,indent=2)+"\n")
    print(args.mode,block+1,len(plan["runs"]),flush=True)
    if block+1<plan["blocks"]:time.sleep(plan["cooldown_seconds"])
plan["complete"]=True
(p/f"{args.mode}.json").write_text(json.dumps(plan,indent=2)+"\n")
