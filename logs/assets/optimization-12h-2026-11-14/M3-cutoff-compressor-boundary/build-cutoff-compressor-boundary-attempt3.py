from pathlib import Path
import json,os,subprocess,hashlib
r=Path('<experiment>');source=r/'cutoff-exp-compressor-boundary.rs';out=r/'cutoff-exp-compressor-boundary-attempt3.exe'
flags=json.loads((r/'results/effects-e73-compressor-chain.metadata.json').read_text())['targets']['windows']['flags']
subprocess.run(['rustc',*flags,str(source),'-o',str(out)],env=dict(os.environ,LD_LIBRARY_PATH='<llvm-root>/usr/lib/x86_64-linux-gnu'),check=True)
(r/'results/cutoff-exp-compressor-build-attempt3.json').write_text(json.dumps(dict(probe_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),binary_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),flags=flags),indent=2)+'\n')
