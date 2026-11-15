from pathlib import Path
import os,subprocess,hashlib,json
r=Path('<experiment>');out=r/'asm/compressor-math-probe';out.mkdir(exist_ok=True)
common=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
windows=['--target=x86_64-pc-windows-msvc','-C','target-feature=+crt-static','-C','linker=<llvm-root>/usr/lib/llvm-19/bin/lld-link','-C','linker-flavor=lld-link','-C','link-arg=-nodefaultlib:ucrt','-C','link-arg=-defaultlib:libucrt','-C','link-arg=/ignore:4099']
for suffix in ['crt/lib/x86_64','sdk/lib/um/x86_64','sdk/lib/ucrt/x86_64']:windows+=['-Lnative=<windows-sdk-root>/'+suffix]
env=dict(os.environ,LD_LIBRARY_PATH='<llvm-root>/usr/lib/x86_64-linux-gnu')
meta={'source_sha256':hashlib.sha256((r/'compressor-math-probe.rs').read_bytes()).hexdigest(),'rustc':subprocess.check_output(['rustc','-Vv'],text=True)}
for name,flags in [('linux',common),('windows.exe',common+windows)]:
 p=out/name;subprocess.run(['rustc',*flags,str(r/'compressor-math-probe.rs'),'-o',str(p)],env=env,check=True)
 meta[name]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'flags':flags}
(out/'metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
