"""Build the saved deterministic audio harness against a clean source checkout."""
from pathlib import Path
import argparse
import hashlib
import json
import shutil
import subprocess

p=argparse.ArgumentParser(description=__doc__)
p.add_argument('side',choices=['reference','candidate'])
p.add_argument('tree',type=Path)
p.add_argument('destination',type=Path)
p.add_argument('--family',choices=['standard','coherent-volume'],default='standard')
p.add_argument('--windows',action='store_true',help='Use an installed x86_64 MSVC toolchain in a Windows developer shell.')
a=p.parse_args()
assets=Path(__file__).resolve().parent;tree=a.tree.resolve();dest=a.destination.resolve()
assert not dest.exists(), 'Use a new output directory'
dest.mkdir(parents=True);shutil.copytree(tree/'src',dest/'src');(dest/'benchmarks').mkdir()
h=hashlib.sha256()
for f in sorted((dest/'src').rglob('*')):
 if f.is_file():h.update(f.relative_to(dest/'src').as_posix().encode()+b'\0');h.update(f.read_bytes())
source_hash=h.hexdigest()
source=(assets/f'{a.side}-{a.family}-audio.rs.txt').read_bytes()
random=(assets/f'{a.side}-{a.family}-random.rs.txt').read_bytes()
(dest/'benchmarks/audio.rs').write_bytes(source);(dest/'src/random.rs').write_bytes(random)
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
features=[] if a.side=='reference'else['+avx2','+fma']
if a.windows:flags+=['--target=x86_64-pc-windows-msvc'];features.insert(0,'+crt-static')
if features:flags+=['-C','target-feature='+','.join(features)]
output=dest/('audio.exe'if a.windows else'audio')
command=['rustc',*flags,'benchmarks/audio.rs','-o',str(output)]
subprocess.run(command,cwd=dest,check=True)
metadata=dict(source_sha256=source_hash,
 suite_sha256=hashlib.sha256((assets/'standard.rs.txt').read_bytes()).hexdigest(),
 harness_sha256=hashlib.sha256((assets/f'reference-{a.family}-audio.rs.txt').read_bytes()).hexdigest(),
 compiled_harness_sha256=hashlib.sha256(source).hexdigest(),
 random_initialization_sha256=hashlib.sha256(random).hexdigest(),
 flags=flags,binary_sha256=hashlib.sha256(output.read_bytes()).hexdigest())
(dest/'metadata.json').write_text(json.dumps(metadata,indent=2)+'\n')
print(output)
