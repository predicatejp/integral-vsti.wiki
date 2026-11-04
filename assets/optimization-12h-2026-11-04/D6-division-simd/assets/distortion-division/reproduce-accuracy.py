#!/usr/bin/env python3
"""Usage: python3 reproduce-accuracy.py BEFORE AFTER [HARNESS]"""
from pathlib import Path
import shutil,subprocess,sys,tempfile
before,after=map(Path,sys.argv[1:3])
with tempfile.TemporaryDirectory() as directory:
    root=Path(directory)
    for name,repository in [("before",before),("after",after)]:
        shutil.copytree(repository/"src/distortion",root/name)
    shutil.copy2(Path(__file__).with_name(sys.argv[3] if len(sys.argv)>3 else "soft-accuracy.rs"),root/"main.rs")
    subprocess.run(["rustc","--edition=2024","-O","main.rs","-o","accuracy"],cwd=root,check=True)
    subprocess.run([str(root/"accuracy")],cwd=root,check=True)
