from pathlib import Path
import hashlib,json,random,shutil,subprocess
HERE=Path(__file__).resolve().parent;D=HERE.parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
old=set()
for n in range(1,8):old.update(x['variant']for x in json.loads((D/f'performance-screen{n:02}.json').read_text()))
variants={v:D/v.split('_',1)[0]/(v.split('_',1)[1]+'.rs')for v in old}
variants['compressor_peak_flush']=D/'peak-flush/compressor.rs';variants['limiter_u32']=ROOT/'after/limiter/src/limiter.rs'
source=HERE/'source';source.mkdir(exist_ok=True);origins={};modules=[];dispatch=[]
for name,p in sorted(variants.items()):
 fx,variant=name.split('_',1);target=source/fx/(variant+'.rs');target.parent.mkdir(exist_ok=True);shutil.copy2(p,target)
 origins[str(target.relative_to(HERE))]={'origin':str(p.relative_to(ROOT)),'sha256':sha(target)}
 macro,typ=('comp','Compressor')if fx=='compressor'else('limit','Limiter')
 modules.append(f'{macro}!({name},"{fx}/{variant}.rs");')
 dispatch.append(f'"{name}"=>if mode=="error"{{error::<{name}::{typ},{fx}_baseline::{typ}>(variant,{str(fx=="limiter").lower()})}}else{{bench::<{name}::{typ}>(variant,case)}},')
fm=ROOT/'before/compressor/src/float_mode.rs';shutil.copy2(fm,source/'float_mode.rs');origins['source/float_mode.rs']={'origin':str(fm.relative_to(ROOT)),'sha256':sha(fm)}
template=(D/'harness-template.rs').read_text().replace('../../before/compressor/src/float_mode.rs','float_mode.rs')
start=template.index('fn bench<');end=template.index('fn main()',start)
bench='''fn bench<E:Effect>(name:&str,case:usize){
 let rate=48000.;let input=inputs(rate,case,8192);let mut output=vec![[0.;2];input.len()];let mut fx=E::new(rate,case);
 let warm=Instant::now();let mut warm_cycles=0_u64;
 loop {
  render(black_box(&mut fx),rate,case,black_box(&input),black_box(&mut output));black_box(&output);warm_cycles+=1;
  if warm.elapsed()>=Duration::from_millis(150){break;}
 }
 let burn_in_ns=warm.elapsed().as_nanos();
 let start=Instant::now();let mut cycles=0;
 loop {
  render(black_box(&mut fx),rate,case,black_box(&input),black_box(&mut output));black_box(&output);cycles+=1;
  if start.elapsed()>=Duration::from_millis(400){break;}
 }
 let elapsed=start.elapsed().as_nanos();let frames=cycles*input.len();
 println!("{{\\\"variant\\\":\\\"{name}\\\",\\\"case\\\":{case},\\\"burn_in_ns\\\":{burn_in_ns},\\\"burn_in_cycles\\\":{warm_cycles},\\\"elapsed_ns\\\":{elapsed},\\\"frames\\\":{frames},\\\"ns_per_frame\\\":{}}}",elapsed as f64/frames as f64);
}
'''
s=template[:start]+bench+template[end:];s=s.replace('// MODULES','\n'.join(modules)).replace('// DISPATCH','\n'+'\n'.join(dispatch))
(source/'harness.rs').write_text(s)
flags=['--edition=2024','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
subprocess.run(['rustc',*flags,str(source/'harness.rs'),'-o',str(HERE/'harness')],check=True)
jobs=[];comparisons=[]
for v in sorted(variants):
 cases=[0,4,5]
 if v in ['compressor_baseline','compressor_initial_adopted','compressor_initial_zero','compressor_peak_flush']:cases += [1,7]
 for c in cases:
  jobs.append({'group':'common','variant':v,'case':c,'binary':str((HERE/'harness').relative_to(ROOT))})
  if not v.endswith('_baseline'):
   comparisons.append({'name':f'draft/{v}/case{c}','group':'common','before':v.split('_')[0]+'_baseline','after':v,'case':c,'reference':'draft'})
  if v in ['compressor_initial_slope','compressor_initial_f32_ln','compressor_initial_zero','compressor_peak_flush','limiter_u32']:
   baseline='compressor_initial_adopted'if v.startswith('compressor_')else'limiter_queue_wrap_scaled_exp2all'
   comparisons.append({'name':f'first/{v}/case{c}','group':'common','before':baseline,'after':v,'case':c,'reference':'first'})
rng=random.Random(2026110716);orders=[]
for _ in range(10):
 order=list(range(len(jobs)));rng.shuffle(order);orders.append(order)
plan={'purpose':'New common-context comparison of all initial named candidates plus u32/peak-flush, using copied frozen source and explicit minimum-one-cycle burn-in. This is not replay of historical screen01-07 binaries.','blocks':10,'burn_ms':150,'measurement_ms':400,'cool_seconds':5,'cpu':6,'seed':2026110716,'paired_baseline_reuse':'Each case baseline is measured once per block and paired with each candidate in the same block; all comparisons share one Holm family.','jobs':jobs,'comparisons':comparisons,'orders':orders}
(HERE/'plan.json').write_text(json.dumps(plan,indent=2)+'\n')
(HERE/'source-origins.json').write_text(json.dumps(origins,indent=2)+'\n')
manifest={'plan_sha256':sha(HERE/'plan.json'),'generator_sha256':sha(Path(__file__)),'flags':flags,'source_sha256':{str(p.relative_to(HERE)):sha(p)for p in sorted(source.rglob('*.rs'))},'binary_sha256':{str((HERE/'harness').relative_to(ROOT)):sha(HERE/'harness')},'source_origins_sha256':sha(HERE/'source-origins.json')}
(HERE/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
print(json.dumps({'variants':len(variants),'jobs_per_block':len(jobs),'comparisons':len(comparisons),'blocks':10}))
