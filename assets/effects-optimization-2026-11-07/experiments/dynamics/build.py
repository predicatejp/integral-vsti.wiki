from pathlib import Path
import subprocess
root=Path(__file__).resolve().parent
s=(root/'harness-template.rs').read_text()+(root/'soak-fragment.rs').read_text()
modules=[];dispatch=[]
for fx,macro,typ in [('compressor','comp','Compressor'),('limiter','limit','Limiter')]:
 for p in sorted((root/fx).glob('*.rs')):
  name=fx+'_'+p.stem
  modules.append(f'{macro}!({name},"{fx}/{p.name}");')
  dispatch.append(f'"{name}"=>if mode=="error"{{error::<{name}::{typ},{fx}_baseline::{typ}>(variant,{str(fx=="limiter").lower()})}}else if mode=="soak"{{soak::<{name}::{typ},{fx}_baseline::{typ}>(variant,{str(fx=="limiter").lower()})}}else{{bench::<{name}::{typ}>(variant,case)}},')
s=s.replace('// MODULES','\n'.join(modules)).replace('// DISPATCH','\n'+'\n'.join(dispatch))
# experiments/dynamics is two levels below task root
(root/'harness.rs').write_text(s)
subprocess.run(['rustc','--edition=2024','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(root/'harness.rs'),'-o',str(root/'harness')],check=True)
