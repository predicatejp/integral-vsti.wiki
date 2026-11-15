from pathlib import Path
import subprocess
r=Path('<experiment>')
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
subprocess.run(['rustc',*flags,str(r/'master-gain-probe.rs'),'-o',str(r/'master-gain-probe-linux')],check=True)
flags+=['--target=x86_64-pc-windows-msvc','-C','target-feature=+crt-static','-C','linker=<llvm-root>/usr/lib/llvm-19/bin/lld-link','-C','linker-flavor=lld-link','-C','link-arg=-nodefaultlib:ucrt','-C','link-arg=-defaultlib:libucrt','-C','link-arg=/ignore:4099']
for suffix in ['crt/lib/x86_64','sdk/lib/um/x86_64','sdk/lib/ucrt/x86_64']:flags+=['-Lnative=<windows-sdk-root>/'+suffix]
subprocess.run(['rustc',*flags,str(r/'master-gain-probe.rs'),'-o',str(r/'master-gain-probe-windows.exe')],check=True)
