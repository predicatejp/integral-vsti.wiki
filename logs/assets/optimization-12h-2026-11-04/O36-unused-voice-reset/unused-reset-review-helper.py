from pathlib import Path
import json,subprocess,tempfile,shutil,re,sys
root=Path(sys.argv[1]);tree=Path(sys.argv[2]);out=Path(sys.argv[3]);out.mkdir(parents=True,exist_ok=True);label=sys.argv[4] if len(sys.argv)>4 else 'synth-bounds-review'
allocator=r'''
struct ReviewAllocator;
static TRACK_ALLOC: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
static ALLOCATIONS: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
static DEALLOCATIONS: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
unsafe impl std::alloc::GlobalAlloc for ReviewAllocator {
 unsafe fn alloc(&self,l:std::alloc::Layout)->*mut u8 {if TRACK_ALLOC.load(std::sync::atomic::Ordering::Relaxed){ALLOCATIONS.fetch_add(1,std::sync::atomic::Ordering::Relaxed);} unsafe{std::alloc::System.alloc(l)}}
 unsafe fn dealloc(&self,p:*mut u8,l:std::alloc::Layout){if TRACK_ALLOC.load(std::sync::atomic::Ordering::Relaxed){DEALLOCATIONS.fetch_add(1,std::sync::atomic::Ordering::Relaxed);} unsafe{std::alloc::System.dealloc(p,l)}}
 unsafe fn alloc_zeroed(&self,l:std::alloc::Layout)->*mut u8 {if TRACK_ALLOC.load(std::sync::atomic::Ordering::Relaxed){ALLOCATIONS.fetch_add(1,std::sync::atomic::Ordering::Relaxed);} unsafe{std::alloc::System.alloc_zeroed(l)}}
 unsafe fn realloc(&self,p:*mut u8,l:std::alloc::Layout,n:usize)->*mut u8 {if TRACK_ALLOC.load(std::sync::atomic::Ordering::Relaxed){ALLOCATIONS.fetch_add(1,std::sync::atomic::Ordering::Relaxed);} unsafe{std::alloc::System.realloc(p,l,n)}}
}
#[global_allocator] static REVIEW_ALLOCATOR: ReviewAllocator=ReviewAllocator;
'''
test=r'''
#[test]
fn independent_voice_bounds_and_rt_review() {
 fn note(id:i32,channel:i16,pitch:i16)->Note {Note{id,channel,pitch}}
 let mut r=0x41fe7c69304218b9u64;
 fn pick(r:&mut u64,n:usize)->usize{*r=r.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);(*r>>32)as usize%n}
 let mut actual=Synthesizer::new();let mut values=parameters::sine_preset();
 actual.set_parameters(values);let mut reference=actual.clone();let mut last=note(0,0,60);
 let sizes=[0,1,2,7,31,32,33,63,127];
 let mut active_count_differences=0usize;let mut first_count_difference=usize::MAX;let mut samples=0usize;let mut bit_diffs=0usize;let mut max_error=0.0f64;let mut max_error_f32=0.0f64;
 let(mut bounds,mut poly_up,mut poly_down,mut stops,mut rate_changes,mut accepted,mut rejected)=(0usize,0usize,0usize,0usize,0usize,0usize,0usize);
 crate::TRACK_ALLOC.store(true,std::sync::atomic::Ordering::SeqCst);
 for step in 0..30000 {
  let old_poly=actual.state.polyphony;
  if step%5==0 {let poly=[1.,2.,3.,7.,16.,31.,32.][pick(&mut r,7)];values[8]=parameters::to_normalized(8,poly);}
  if step%7==0 {for i in [0,23,26]{values[i]=parameters::to_normalized(i,pick(&mut r,5)as f64)}values[12]=parameters::to_normalized(12,pick(&mut r,3)as f64);values[6]=parameters::to_normalized(6,(1+pick(&mut r,7))as f64);values[7]=parameters::to_normalized(7,[0.,1e-6,25.,100.][pick(&mut r,4)]);}
  if step%11==0 {for i in [1,2,3,5,14,15,16,18]{values[i]=parameters::to_normalized(i,[0.,0.1,1.,10.,100.,10000.][pick(&mut r,6)])}for i in [4,17]{values[i]=parameters::to_normalized(i,[0.,0.7,1.][pick(&mut r,3)])}}
  if step%13==0 {for i in [29,30]{values[i]=parameters::to_normalized(i,[0.,0.001,37.,100.,200.][pick(&mut r,5)])}for i in [22,25,28]{values[i]=parameters::to_normalized(i,[-60.,-18.,0.,12.][pick(&mut r,4)])}}
  if step%17==0 {values[31]=parameters::to_normalized(31,pick(&mut r,3)as f64);values[32]=parameters::to_normalized(32,[0.,6.,24.,48.][pick(&mut r,4)]);values[33]=parameters::to_normalized(33,[0.,50.,100.][pick(&mut r,3)]);values[9]=parameters::to_normalized(9,pick(&mut r,7)as f64);values[10]=parameters::to_normalized(10,[-2400.,0.,1200.,4800.,9600.][pick(&mut r,5)]);values[11]=parameters::to_normalized(11,[0.5,1.,10.][pick(&mut r,3)]);}
  if step%19==0 {for i in [24,27]{values[i]=parameters::to_normalized(i,[-2400.,-10.,0.,10.,2400.][pick(&mut r,5)])}values[20]=parameters::to_normalized(20,pick(&mut r,101)as f64);values[21]=parameters::to_normalized(21,pick(&mut r,201)as f64-100.);}
  let rate=[44100.,44100.1,48000.,96000.,192000.][pick(&mut r,5)];
  let event=pick(&mut r,10);let next=note(step as i32,pick(&mut r,16)as i16,(24+pick(&mut r,85))as i16);let velocity=[0.,0.4,1.][pick(&mut r,3)];
  for s in [&mut actual,&mut reference] {
   if step%23==0 {s.set_sample_rate(rate)}
   s.set_parameters(values);
   match event {
    0|1|2|3=>{assert!(s.note_on(next,0.,velocity));},
    4=>s.note_off(last),
    5=>{s.stop();},
    6=>{s.stop();assert!(s.note_on(next,0.,velocity));},
    7=>{s.note_off(last);assert!(s.note_on(next,0.,velocity));},
    8=>{assert!(s.note_on(next,0.,velocity));s.note_off(next);},
    _=>{assert!(!s.note_on(note(-1,16,128),f32::NAN,1.));}
   }
  }
  accepted+=usize::from(matches!(event,0|1|2|3|6|7|8));rejected+=usize::from(event==9);stops+=usize::from(event==5||event==6);rate_changes+=usize::from(step%23==0);
  if matches!(event,0|1|2|3|6|7|8){last=next;}
  poly_up+=usize::from(actual.state.polyphony>old_poly);poly_down+=usize::from(actual.state.polyphony<old_poly);
  assert!(actual.state.used_voices<=actual.state.polyphony && actual.state.polyphony<=32 && actual.state.next_oscillator_id<actual.state.polyphony);
  for v in &actual.state.voices[actual.state.used_voices..]{assert!(!v.is_active());}
  bounds+=1;
  let count=sizes[pick(&mut r,sizes.len())];let mut buffer=[[0.;2];127];actual.generate_samples(&mut buffer[..count]);
  for actual in &buffer[..count] {
   let used=reference.state.used_voices;reference.state.used_voices=reference.state.polyphony;
   for v in &mut reference.state.voices {v.state.oscillators_prepared=0;}
   let expected=reference.generate_sample();reference.state.used_voices=used;
   for ch in 0..2 {assert!(actual[ch].is_finite()&&expected[ch].is_finite());let delta=(actual[ch]-expected[ch]).abs();max_error=max_error.max(delta);max_error_f32=max_error_f32.max(((actual[ch]as f32)as f64-(expected[ch]as f32)as f64).abs());bit_diffs+=usize::from(actual[ch].to_bits()!=expected[ch].to_bits());}
   samples+=1;
  }
  if actual.active_voice_count()!=reference.active_voice_count(){active_count_differences+=1;first_count_difference=first_count_difference.min(step);}
 }
 crate::TRACK_ALLOC.store(false,std::sync::atomic::Ordering::SeqCst);
 let allocations=crate::ALLOCATIONS.load(std::sync::atomic::Ordering::Relaxed);let deallocations=crate::DEALLOCATIONS.load(std::sync::atomic::Ordering::Relaxed);
 println!("RESULT intervals={bounds} samples={samples} max_error={max_error:e} max_error_f32={max_error_f32:e} bit_differences={bit_diffs} allocations={allocations} deallocations={deallocations} poly_up={poly_up} poly_down={poly_down} stops={stops} rate_changes={rate_changes} accepted_notes={accepted} rejected_notes={rejected} active_count_differences={active_count_differences} first_count_difference={first_count_difference}");
 assert_eq!(allocations,0);assert_eq!(deallocations,0);
}
'''
with tempfile.TemporaryDirectory(prefix='synth-bounds-review-',dir=root)as temp:
 d=Path(temp);shutil.copytree(tree/'src',d/'src');(d/'benchmarks').mkdir();(d/'benchmarks/standard.rs').write_text((root/'unused-reset-review-harness.rs').read_text()+allocator)
 p=d/'src/random.rs';s=p.read_text().replace('use std::{collections::hash_map::RandomState as SeedSource, hash::BuildHasher};','use std::sync::atomic::{AtomicU64,Ordering}; static REVIEW_SEED:AtomicU64=AtomicU64::new(1);').replace('let source = SeedSource::new();\n        Self::from_seed(std::array::from_fn(|i| source.hash_one(i)))','let n=REVIEW_SEED.fetch_add(1,Ordering::Relaxed);Self::from_seed([n,n.wrapping_mul(0x9e3779b97f4a7c15),n^0xdeadbeef,n.wrapping_add(42)])');p.write_text(s)
 p=d/'src/voice.rs';p.write_text(p.read_text().replace('    oscillators_prepared: u8,','    pub(super) oscillators_prepared: u8,'))
 p=d/'src/synth.rs';s=p.read_text();at=s.rfind('}');p.write_text(s[:at]+test+s[at:])
 subprocess.run(['rustc','--edition=2024','--test','-A','warnings','-C','opt-level=2','benchmarks/standard.rs','-o',str(d/'test')],cwd=d,check=True)
 run=subprocess.run([str(d/'test'),'independent_voice_bounds_and_rt_review','--nocapture'],text=True,capture_output=True);(out/f'{label}.log').write_text(run.stdout+run.stderr);print(run.stdout[-5000:]);run.check_returncode()
 line=next(v[v.index('RESULT '):] for v in run.stdout.splitlines()if 'RESULT ' in v);vals={k:float(v)if'e' in v else int(v)for k,v in re.findall(r'(\w+)=([^ ]+)',line)}
 (out/f'{label}.json').write_text(json.dumps({'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip(),'seed_hex':'41fe7c69304218b9','initial_random_seed':'n=1..; [n,n*0x9e3779b97f4a7c15,n^0xdeadbeef,n+42]' ,'comparison':'series vs scalar with every polyphony slot processed and all oscillator preparation bits cleared before each sample','allocation_scope':'parameter/note/rate/stop boundaries and generation after construction, Rust GlobalAlloc counts alloc/alloc_zeroed/realloc/dealloc',**vals},indent=2)+'\n')
