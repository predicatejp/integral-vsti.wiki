#!/usr/bin/env python3
"""Run the soft Taylor accuracy experiment from the recorded baseline."""
from pathlib import Path
import argparse, subprocess, tempfile, shutil
p=argparse.ArgumentParser();p.add_argument('repository',type=Path);a=p.parse_args();here=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as tmp:
 root=Path(tmp);(root/'src/distortion').mkdir(parents=True)
 for file in ['soft.rs','table.rs']:
  (root/'src/distortion'/file).write_bytes(subprocess.check_output(['git','show','27ecc45:src/distortion/'+file],cwd=a.repository))
 (root/'soft-base').mkdir()
 shutil.copy2(root/'src/distortion/soft.rs',root/'soft-base/mod.rs');shutil.copy2(root/'src/distortion/table.rs',root/'soft-base/table.rs')
 subprocess.run(['patch','-p1','-i',str(here/'soft-taylor.patch')],cwd=root,check=True)
 (root/'soft-taylor').mkdir()
 shutil.copy2(root/'src/distortion/soft.rs',root/'soft-taylor/mod.rs');shutil.copy2(root/'src/distortion/table.rs',root/'soft-taylor/table.rs')
 shutil.copy2(here/'soft-accuracy.rs',root/'accuracy.rs')
 subprocess.run(['rustc','-O','accuracy.rs','-o','accuracy'],cwd=root,check=True)
 subprocess.run([str(root/'accuracy')],check=True)
