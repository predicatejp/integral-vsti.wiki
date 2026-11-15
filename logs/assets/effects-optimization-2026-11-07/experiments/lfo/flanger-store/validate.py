from pathlib import Path
import hashlib
import json
import os
import subprocess

p=Path(__file__).resolve().parent
root=p.parents[2];repo=root/"after/flanger"
env=os.environ|{"CARGO_TARGET_DIR":str(root/"build/linux"),"CARGO_BUILD_JOBS":"1",
    "CPATH":str(Path("/tmp")/"sample-vsti-x11/root/usr/include"),
    "LIBRARY_PATH":str(Path("/tmp")/"sample-vsti-x11/root/usr/lib/x86_64-linux-gnu")}
results=[]
for name,command in [("fmt",["cargo","fmt","--check"]),
                     ("test",["cargo","test","--lib"]),
                     ("clippy",["cargo","clippy","--all-targets","--","-D","warnings"])]:
    with (p/f"cargo-{name}.log").open("w") as log:
        result=subprocess.run(command,cwd=repo,env=env,stdout=log,stderr=subprocess.STDOUT)
    results.append({"name":name,"command":command,"exit_code":result.returncode})
    print(name,result.returncode,flush=True)
    if result.returncode:raise SystemExit(result.returncode)
(p/"product-checks.json").write_text(json.dumps({"source_sha256":hashlib.sha256((repo/"src/flanger.rs").read_bytes()).hexdigest(),"checks":results},indent=2)+"\n")
