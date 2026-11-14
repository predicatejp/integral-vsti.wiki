from pathlib import Path
import subprocess,sys
r=Path('<experiment>');tree=Path(sys.argv[1]);dest=Path(sys.argv[2])
subprocess.run(['python3',str(r/'harness/build-audio.py'),str(tree),str(dest),str(Path(sys.argv[3]) if len(sys.argv)>3 else r/'harness')],check=True)
subprocess.run(['python3',str(r/'harness/build-windows-audio.py'),str(dest)],check=True)
