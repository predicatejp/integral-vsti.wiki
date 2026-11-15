#![allow(dead_code)]
use std::{hint::black_box,time::{Instant,Duration}};
#[path="../../before/compressor/src/float_mode.rs"] mod float_mode;
trait Effect: Sized {
 fn new(rate:f64,case:usize)->Self;
 fn update(&mut self,rate:f64,case:usize,n:usize);
 fn sample(&mut self,x:[f64;2],dry:[f64;2])->[f64;2];
 fn reset(&mut self);
 fn ceiling(case:usize,n:usize)->f64 {10_f64.powf(lp(case,n).ceiling_db/20.)}
}
#[derive(Clone,Copy)]struct CP{enabled:bool,threshold_db:f64,ratio:f64,attack_ms:f64,release_ms:f64,knee_db:f64,makeup_db:f64,mix:f64}
#[derive(Clone,Copy)]struct LP{enabled:bool,ceiling_db:f64,release_ms:f64,input_gain_db:f64}
fn cp(case:usize,n:usize)->CP {
 let mut p=CP{enabled:true,threshold_db:-18.,ratio:4.,attack_ms:10.,release_ms:100.,knee_db:6.,makeup_db:0.,mix:1.};
 match case {
 2=>{p.knee_db=0.;p.attack_ms=0.;p.release_ms=0.;},
 3=>{p.threshold_db=-60.;p.ratio=20.;p.knee_db=24.;p.makeup_db=24.;p.mix=0.7;},
 4=>{let v=(n%2048)as f64/2047.;p.threshold_db=-60.+60.*v;p.ratio=1.+19.*v;p.knee_db=24.*(1.-v);p.attack_ms=100.*v;p.release_ms=500.*v;p.makeup_db=24.*v;p.mix=1.-v;p.enabled=n%5000<3500;},
 16=>{p.attack_ms=10000.;p.release_ms=10000.;},
 17=>{p.attack_ms=0.;p.release_ms=10000.;},
 5=>p.enabled=false,
 9=>{let v=((n/257)%7)as f64/6.;p.threshold_db=-60.+60.*v;p.ratio=1.+19.*v;p.knee_db=24.*v;p.attack_ms=if n%4096<2048{0.}else{10000.};p.release_ms=p.attack_ms;p.makeup_db=24.*v;p.mix=v;},
 _=>{}
 }p
}
fn lp(case:usize,n:usize)->LP {
 let mut p=LP{enabled:true,ceiling_db:-1.,release_ms:100.,input_gain_db:6.};
 match case {2=>p.release_ms=0.,3=>{p.ceiling_db=-24.;p.input_gain_db=24.;p.release_ms=10000.;},4=>{let v=(n%2048)as f64/2047.;p.ceiling_db=-24.+24.*v;p.input_gain_db=24.*v;p.release_ms=500.*v;p.enabled=n%5000<3500;},5=>p.enabled=false,9=>{let v=((n/257)%7)as f64/6.;p.ceiling_db=-24.+24.*v;p.input_gain_db=24.*v;p.release_ms=if n%4096<2048{0.}else{10000.};},_=>{}}p
}
macro_rules! comp {($m:ident,$path:literal)=>{
 #[path=$path] mod $m;
 impl Effect for $m::Compressor {
 fn new(rate:f64,case:usize)->Self{let p=cp(case,0);Self::new($m::CompressorParameters{enabled:p.enabled,threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix},rate)}
 fn update(&mut self,rate:f64,case:usize,n:usize){let p=cp(case,n);self.set_parameters($m::CompressorParameters{enabled:p.enabled,threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix},rate)}
 fn sample(&mut self,x:[f64;2],_: [f64;2])->[f64;2]{self.process_sample(x)}
 fn reset(&mut self){self.reset()}
 }
};}
macro_rules! limit {($m:ident,$path:literal)=>{
 #[path=$path] mod $m;
 impl Effect for $m::Limiter {
 fn new(rate:f64,case:usize)->Self{let p=lp(case,0);Self::new($m::LimiterParameters{enabled:p.enabled,ceiling_db:p.ceiling_db,release_ms:p.release_ms,input_gain_db:p.input_gain_db},rate)}
 fn update(&mut self,rate:f64,case:usize,n:usize){let p=lp(case,n);self.set_parameters($m::LimiterParameters{enabled:p.enabled,ceiling_db:p.ceiling_db,release_ms:p.release_ms,input_gain_db:p.input_gain_db},rate)}
 fn sample(&mut self,x:[f64;2],dry:[f64;2])->[f64;2]{self.process_sample(x,dry)}
 fn reset(&mut self){self.reset()}
 }
};}
comp!(compressor_baseline,"compressor/baseline.rs");
comp!(compressor_cached,"compressor/cached.rs");
comp!(compressor_cached_exp2,"compressor/cached_exp2.rs");
comp!(compressor_cached_exp2_log,"compressor/cached_exp2_log.rs");
comp!(compressor_current,"compressor/current.rs");
comp!(compressor_exp,"compressor/exp.rs");
comp!(compressor_exp2,"compressor/exp2.rs");
comp!(compressor_exp2_all,"compressor/exp2_all.rs");
comp!(compressor_exp2_gain_all,"compressor/exp2_gain_all.rs");
comp!(compressor_exp2_gain_cheb4,"compressor/exp2_gain_cheb4.rs");
comp!(compressor_exp2_gain_cheb5,"compressor/exp2_gain_cheb5.rs");
comp!(compressor_exp2_gain_cheb6,"compressor/exp2_gain_cheb6.rs");
comp!(compressor_exp2_gain_ln,"compressor/exp2_gain_ln.rs");
comp!(compressor_exp2_gain_log2,"compressor/exp2_gain_log2.rs");
comp!(compressor_f32_state,"compressor/f32_state.rs");
comp!(compressor_f32_trans_ln,"compressor/f32_trans_ln.rs");
comp!(compressor_f32_transcendentals,"compressor/f32_transcendentals.rs");
comp!(compressor_initial_adopted,"compressor/initial_adopted.rs");
comp!(compressor_initial_f32_ln,"compressor/initial_f32_ln.rs");
comp!(compressor_initial_slope,"compressor/initial_slope.rs");
comp!(compressor_initial_zero,"compressor/initial_zero.rs");
comp!(compressor_log_poly,"compressor/log_poly.rs");
limit!(limiter_baseline,"limiter/baseline.rs");
limit!(limiter_baseline_exp2all,"limiter/baseline_exp2all.rs");
limit!(limiter_baseline_exp2gain,"limiter/baseline_exp2gain.rs");
limit!(limiter_baseline_gaincache,"limiter/baseline_gaincache.rs");
limit!(limiter_current,"limiter/current.rs");
limit!(limiter_enabled_gain,"limiter/enabled_gain.rs");
limit!(limiter_f32_mean,"limiter/f32_mean.rs");
limit!(limiter_mean_recip,"limiter/mean_recip.rs");
limit!(limiter_queue_mask,"limiter/queue_mask.rs");
limit!(limiter_queue_mask_u8,"limiter/queue_mask_u8.rs");
limit!(limiter_queue_wrap,"limiter/queue_wrap.rs");
limit!(limiter_queue_wrap_mean,"limiter/queue_wrap_mean.rs");
limit!(limiter_queue_wrap_scaled,"limiter/queue_wrap_scaled.rs");
limit!(limiter_queue_wrap_scaled_exp2all,"limiter/queue_wrap_scaled_exp2all.rs");
limit!(limiter_queue_wrap_scaled_exp2gain,"limiter/queue_wrap_scaled_exp2gain.rs");
limit!(limiter_queue_wrap_scaled_exp2gain_headtail,"limiter/queue_wrap_scaled_exp2gain_headtail.rs");
limit!(limiter_queue_wrap_scaled_gaincache,"limiter/queue_wrap_scaled_gaincache.rs");
limit!(limiter_queue_wrap_scaled_headtail,"limiter/queue_wrap_scaled_headtail.rs");
limit!(limiter_queue_wrap_scaled_u8,"limiter/queue_wrap_scaled_u8.rs");
limit!(limiter_queue_wrap_scaled_u8_exp2all,"limiter/queue_wrap_scaled_u8_exp2all.rs");
limit!(limiter_queue_wrap_scaled_u8_exp2all_headtail,"limiter/queue_wrap_scaled_u8_exp2all_headtail.rs");
limit!(limiter_queue_wrap_scaled_u8_exp2gain,"limiter/queue_wrap_scaled_u8_exp2gain.rs");
limit!(limiter_scaled,"limiter/scaled.rs");
limit!(limiter_wrap,"limiter/wrap.rs");
fn inputs(rate:f64,case:usize,length:usize)->Vec<[f64;2]>{
 let mut seed=123456789_u64;(0..length).map(|n|{seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;let noise=(seed>>11)as f64/((1_u64<<52)as f64)-1.;let phase=n as f64/rate;let source=0.7*(std::f64::consts::TAU*55.*phase).sin()+0.3*(std::f64::consts::TAU*111.*phase).sin()+0.1*noise;let value=match case{1=>source*1e-4,6=>noise*4.,7=>0.,8=>if n<length/4{source}else{0.},10=>1.-(n%1024)as f64/1024.,11=>(n%1024)as f64/1024.,12=>1.,13=>if n%241==0{4.}else{0.},14=>source*1e80,15=>if n%256==0{2.}else{0.},16=>1.,17=>if n<1000{1.}else{0.05},_=>source};[value,value*0.37]}).collect()
}
fn error<E:Effect,B:Effect>(name:&str,limiter:bool){
 let strict=std::env::var_os("ALLOW_ERROR_FAILURE").is_none();let cases=std::env::var("CASE_COUNT").map(|x|x.parse().unwrap()).unwrap_or(16);
 for rate in [44100.,48000.,96000.,192000.] {for case in std::env::var("CASE_START").map(|x|x.parse().unwrap()).unwrap_or(0)..cases {
 let input=inputs(rate,case,rate as usize);let mut a=E::new(rate,case);let mut b=B::new(rate,case);let(mut diff,mut reference,mut max_abs,mut mismatches,mut ceiling_over)=(0.,0.,0_f64,0_u64,0_f64);
 for (n,&x) in input.iter().enumerate(){if case==4||case==9{a.update(rate,case,n);b.update(rate,case,n);}if n==input.len()/2&&case==9{a.reset();b.reset();}let y=a.sample(x,x);let r=b.sample(x,x);for ch in 0..2{assert!(y[ch].is_finite());let d=y[ch]-r[ch];diff+=d*d;reference+=r[ch]*r[ch];max_abs=max_abs.max(d.abs());mismatches+=u64::from(y[ch].to_bits()!=r[ch].to_bits());if limiter&&lp(case,n).enabled{ceiling_over=ceiling_over.max(y[ch].abs()-E::ceiling(case,n));}}}
 let rel=if reference>0.{(diff/reference).sqrt()}else{assert_eq!(diff,0.);0.};if strict {assert!(rel<=1e-4,"{name} {case} {rate} {rel}");assert!(ceiling_over<1e-9);}if case==5||case==7{assert_eq!(mismatches,0);}
 println!("{{\"variant\":\"{name}\",\"rate\":{rate},\"case\":{case},\"relative_rms\":{rel:.16e},\"max_absolute\":{max_abs:.16e},\"different_samples\":{mismatches},\"ceiling_over\":{ceiling_over:.16e}}}");
 }}
}
#[inline(never)]fn render<E:Effect>(fx:&mut E,rate:f64,case:usize,input:&[[f64;2]],output:&mut [[f64;2]]) {for (n,(x,y))in input.iter().zip(output).enumerate(){if case==4{fx.update(rate,case,n);}*y=fx.sample(*x,*x);}}
fn bench<E:Effect>(name:&str,case:usize){let rate=48000.;let input=inputs(rate,case,8192);let mut output=vec![[0.;2];input.len()];let mut fx=E::new(rate,case);let warm=Instant::now();while warm.elapsed()<Duration::from_millis(150){render(black_box(&mut fx),rate,case,black_box(&input),black_box(&mut output));black_box(&output);}let start=Instant::now();let mut cycles=0;while start.elapsed()<Duration::from_millis(400){render(black_box(&mut fx),rate,case,black_box(&input),black_box(&mut output));black_box(&output);cycles+=1;}let elapsed=start.elapsed().as_nanos();let frames=cycles*input.len();println!("{{\"variant\":\"{name}\",\"case\":{case},\"elapsed_ns\":{elapsed},\"frames\":{frames},\"ns_per_frame\":{}}}",elapsed as f64/frames as f64);}
fn main(){let _mode=float_mode::FloatMode::flush_subnormals();let args:Vec<_>=std::env::args().collect();let mode=&args[1];let variant=&args[2];let case=args.get(3).map(|x|x.parse().unwrap()).unwrap_or(0);match variant.as_str(){
"compressor_baseline"=>if mode=="error"{error::<compressor_baseline::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_baseline::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_baseline::Compressor>(variant,case)},
"compressor_cached"=>if mode=="error"{error::<compressor_cached::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_cached::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_cached::Compressor>(variant,case)},
"compressor_cached_exp2"=>if mode=="error"{error::<compressor_cached_exp2::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_cached_exp2::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_cached_exp2::Compressor>(variant,case)},
"compressor_cached_exp2_log"=>if mode=="error"{error::<compressor_cached_exp2_log::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_cached_exp2_log::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_cached_exp2_log::Compressor>(variant,case)},
"compressor_current"=>if mode=="error"{error::<compressor_current::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_current::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_current::Compressor>(variant,case)},
"compressor_exp"=>if mode=="error"{error::<compressor_exp::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp::Compressor>(variant,case)},
"compressor_exp2"=>if mode=="error"{error::<compressor_exp2::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2::Compressor>(variant,case)},
"compressor_exp2_all"=>if mode=="error"{error::<compressor_exp2_all::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_all::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_all::Compressor>(variant,case)},
"compressor_exp2_gain_all"=>if mode=="error"{error::<compressor_exp2_gain_all::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_gain_all::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_gain_all::Compressor>(variant,case)},
"compressor_exp2_gain_cheb4"=>if mode=="error"{error::<compressor_exp2_gain_cheb4::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_gain_cheb4::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_gain_cheb4::Compressor>(variant,case)},
"compressor_exp2_gain_cheb5"=>if mode=="error"{error::<compressor_exp2_gain_cheb5::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_gain_cheb5::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_gain_cheb5::Compressor>(variant,case)},
"compressor_exp2_gain_cheb6"=>if mode=="error"{error::<compressor_exp2_gain_cheb6::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_gain_cheb6::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_gain_cheb6::Compressor>(variant,case)},
"compressor_exp2_gain_ln"=>if mode=="error"{error::<compressor_exp2_gain_ln::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_gain_ln::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_gain_ln::Compressor>(variant,case)},
"compressor_exp2_gain_log2"=>if mode=="error"{error::<compressor_exp2_gain_log2::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_exp2_gain_log2::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_exp2_gain_log2::Compressor>(variant,case)},
"compressor_f32_state"=>if mode=="error"{error::<compressor_f32_state::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_f32_state::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_f32_state::Compressor>(variant,case)},
"compressor_f32_trans_ln"=>if mode=="error"{error::<compressor_f32_trans_ln::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_f32_trans_ln::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_f32_trans_ln::Compressor>(variant,case)},
"compressor_f32_transcendentals"=>if mode=="error"{error::<compressor_f32_transcendentals::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_f32_transcendentals::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_f32_transcendentals::Compressor>(variant,case)},
"compressor_initial_adopted"=>if mode=="error"{error::<compressor_initial_adopted::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_initial_adopted::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_initial_adopted::Compressor>(variant,case)},
"compressor_initial_f32_ln"=>if mode=="error"{error::<compressor_initial_f32_ln::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_initial_f32_ln::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_initial_f32_ln::Compressor>(variant,case)},
"compressor_initial_slope"=>if mode=="error"{error::<compressor_initial_slope::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_initial_slope::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_initial_slope::Compressor>(variant,case)},
"compressor_initial_zero"=>if mode=="error"{error::<compressor_initial_zero::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_initial_zero::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_initial_zero::Compressor>(variant,case)},
"compressor_log_poly"=>if mode=="error"{error::<compressor_log_poly::Compressor,compressor_baseline::Compressor>(variant,false)}else if mode=="soak"{soak::<compressor_log_poly::Compressor,compressor_baseline::Compressor>(variant,false)}else{bench::<compressor_log_poly::Compressor>(variant,case)},
"limiter_baseline"=>if mode=="error"{error::<limiter_baseline::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_baseline::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_baseline::Limiter>(variant,case)},
"limiter_baseline_exp2all"=>if mode=="error"{error::<limiter_baseline_exp2all::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_baseline_exp2all::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_baseline_exp2all::Limiter>(variant,case)},
"limiter_baseline_exp2gain"=>if mode=="error"{error::<limiter_baseline_exp2gain::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_baseline_exp2gain::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_baseline_exp2gain::Limiter>(variant,case)},
"limiter_baseline_gaincache"=>if mode=="error"{error::<limiter_baseline_gaincache::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_baseline_gaincache::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_baseline_gaincache::Limiter>(variant,case)},
"limiter_current"=>if mode=="error"{error::<limiter_current::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_current::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_current::Limiter>(variant,case)},
"limiter_enabled_gain"=>if mode=="error"{error::<limiter_enabled_gain::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_enabled_gain::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_enabled_gain::Limiter>(variant,case)},
"limiter_f32_mean"=>if mode=="error"{error::<limiter_f32_mean::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_f32_mean::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_f32_mean::Limiter>(variant,case)},
"limiter_mean_recip"=>if mode=="error"{error::<limiter_mean_recip::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_mean_recip::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_mean_recip::Limiter>(variant,case)},
"limiter_queue_mask"=>if mode=="error"{error::<limiter_queue_mask::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_mask::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_mask::Limiter>(variant,case)},
"limiter_queue_mask_u8"=>if mode=="error"{error::<limiter_queue_mask_u8::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_mask_u8::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_mask_u8::Limiter>(variant,case)},
"limiter_queue_wrap"=>if mode=="error"{error::<limiter_queue_wrap::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap::Limiter>(variant,case)},
"limiter_queue_wrap_mean"=>if mode=="error"{error::<limiter_queue_wrap_mean::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_mean::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_mean::Limiter>(variant,case)},
"limiter_queue_wrap_scaled"=>if mode=="error"{error::<limiter_queue_wrap_scaled::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_exp2all"=>if mode=="error"{error::<limiter_queue_wrap_scaled_exp2all::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_exp2all::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_exp2all::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_exp2gain"=>if mode=="error"{error::<limiter_queue_wrap_scaled_exp2gain::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_exp2gain::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_exp2gain::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_exp2gain_headtail"=>if mode=="error"{error::<limiter_queue_wrap_scaled_exp2gain_headtail::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_exp2gain_headtail::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_exp2gain_headtail::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_gaincache"=>if mode=="error"{error::<limiter_queue_wrap_scaled_gaincache::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_gaincache::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_gaincache::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_headtail"=>if mode=="error"{error::<limiter_queue_wrap_scaled_headtail::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_headtail::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_headtail::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_u8"=>if mode=="error"{error::<limiter_queue_wrap_scaled_u8::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_u8::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_u8::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_u8_exp2all"=>if mode=="error"{error::<limiter_queue_wrap_scaled_u8_exp2all::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_u8_exp2all::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_u8_exp2all::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_u8_exp2all_headtail"=>if mode=="error"{error::<limiter_queue_wrap_scaled_u8_exp2all_headtail::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_u8_exp2all_headtail::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_u8_exp2all_headtail::Limiter>(variant,case)},
"limiter_queue_wrap_scaled_u8_exp2gain"=>if mode=="error"{error::<limiter_queue_wrap_scaled_u8_exp2gain::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_queue_wrap_scaled_u8_exp2gain::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_queue_wrap_scaled_u8_exp2gain::Limiter>(variant,case)},
"limiter_scaled"=>if mode=="error"{error::<limiter_scaled::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_scaled::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_scaled::Limiter>(variant,case)},
"limiter_wrap"=>if mode=="error"{error::<limiter_wrap::Limiter,limiter_baseline::Limiter>(variant,true)}else if mode=="soak"{soak::<limiter_wrap::Limiter,limiter_baseline::Limiter>(variant,true)}else{bench::<limiter_wrap::Limiter>(variant,case)},
 _=>panic!("unknown")}}
fn soak<E:Effect,B:Effect>(name:&str,limiter:bool){
 for rate in [44100.,48000.,96000.,192000.] {
 let length=(rate*120.)as usize;let mut a=E::new(rate,9);let mut b=B::new(rate,9);let mut seed=12345_u64;let(mut diff,mut reference,mut maximum,mut over)=(0.,0.,0_f64,0_f64);
 for n in 0..length {if n%64==0{a.update(rate,9,n);b.update(rate,9,n);}seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;let mut v=(seed>>11)as f64/((1_u64<<52)as f64)-1.;if n%(rate as usize*5)>rate as usize*2{v*=1e-3;}let x=[v,0.37*v];let y=a.sample(x,x);let r=b.sample(x,x);for ch in 0..2{let d=y[ch]-r[ch];diff+=d*d;reference+=r[ch]*r[ch];maximum=maximum.max(d.abs());assert!(y[ch].is_finite());if limiter{over=over.max(y[ch].abs()-E::ceiling(9,n/64*64));}}}
 let relative=(diff/reference).sqrt();println!("{{\"variant\":\"{name}\",\"rate\":{rate},\"seconds\":120,\"frames\":{length},\"relative_rms\":{relative:.16e},\"max_absolute\":{maximum:.16e},\"ceiling_over\":{over:.16e}}}");assert!(relative<=1e-4);assert!(over<1e-9);
 }
}
