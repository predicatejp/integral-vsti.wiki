// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
#![allow(dead_code)]
mod compressor_f64;mod compressor_f32;mod limiter_f64;mod limiter_mixed;
use std::hint::black_box;
// This research-only guard changes the executing thread's SSE floating-point mode.
// SSE2 is part of x86_64. Preserve all unrelated bits and restore on scope exit.
struct FloatMode(u32);
impl FloatMode {
 #[allow(deprecated)] fn new(flush:bool)->Self{unsafe{let old=std::arch::x86_64::_mm_getcsr();let mask=(1<<15)|(1<<6);std::arch::x86_64::_mm_setcsr(if flush{old|mask}else{old&!mask});Self(old)}}
 #[allow(deprecated)] fn value()->u32{unsafe{std::arch::x86_64::_mm_getcsr()}}
}
impl Drop for FloatMode{#[allow(deprecated)]fn drop(&mut self){unsafe{std::arch::x86_64::_mm_setcsr(self.0)}}}
macro_rules! implementation{($module:ident,$float:ty,$core:ident,$component:ident,$precision:literal,$ctor:expr)=>{mod $module{
 use super::*;
 pub fn run(method:&str,flush:bool)->String{
  let guard=FloatMode::new(flush);let constructor=$ctor;let mut p=constructor(method);let mut fresh=constructor(method);
  let ones=vec![[1.0 as $float;2];256];let zeros=vec![[0.0 as $float;2];256];let mut output=vec![[0.0 as $float;2];256];let mut records=Vec::new();let mut nonzero_silent_samples=0_usize;
  for frame in (0..48000).step_by(256){let n=(48000-frame).min(256);p.process_samples(black_box(&ones[..n]),black_box(&mut output[..n]));black_box(&output);}
  let(a,b)=p.diagnostic_state();records.push(format!("{{\"second\":0,\"values\":{a:?},\"subnormal\":{b:?}}}"));
  for second in 1..=120{for frame in(0..48000).step_by(256){let n=(48000-frame).min(256);p.process_samples(black_box(&zeros[..n]),black_box(&mut output[..n]));if second>1{nonzero_silent_samples+=output[..n].iter().flatten().filter(|&&v|v!=0.0).count();}black_box(&output);}let(a,b)=p.diagnostic_state();records.push(format!("{{\"second\":{second},\"values\":{a:?},\"subnormal\":{b:?}}}"));}
  let probe=vec![[1e-5 as $float;2];256];let mut reference=vec![[0.0 as $float;2];256];let mut maximum_error=0.0_f64;let mut maximum_relative_error=0.0_f64;
  for frame in(0..12000).step_by(256){let n=(12000-frame).min(256);p.process_samples(&probe[..n],&mut output[..n]);fresh.process_samples(&probe[..n],&mut reference[..n]);for(&a,&b)in output[..n].iter().flatten().zip(reference[..n].iter().flatten()){maximum_error=maximum_error.max((a as f64-b as f64).abs());if b!=0.0{maximum_relative_error=maximum_relative_error.max((a as f64/b as f64-1.0).abs());}}}
  let result=format!("{{\"precision\":\"{}\",\"component\":\"{}\",\"method\":\"{method}\",\"flush\":{flush},\"mxcsr\":{},\"rate\":48000,\"silent_seconds\":120,\"nonzero_samples_after_first_silent_second\":{nonzero_silent_samples},\"probe_maximum_error\":{maximum_error},\"probe_maximum_relative_error\":{maximum_relative_error},\"states\":[{}]}}",$precision,stringify!($component),FloatMode::value(),records.join(","));drop(guard);result
 }
}}}
macro_rules! comp_constructor{($c:ident,$float:ty)=>{|name:&str|{use $c::{Compressor,CompressorMethod as M,StereoLink as L};Compressor::new(match name{"peaklog"=>M::PeakLog,"peaklinear"=>M::PeakLinear,"rmsiir"=>M::RmsIir,"rmswindow"=>M::RmsWindow,"gainlinear"=>M::PeakLinearGain,"decoupled"=>M::PeakLogDecoupled,_=>panic!()},if name.starts_with("rms"){L::MaximumAfterDetector}else{L::Maximum},48000.0 as $float,10.0 as $float)}}}
macro_rules! lim_constructor{($c:ident,$float:ty)=>{|name:&str|{use $c::{Limiter,LimiterMethod as M,StereoLink as L};Limiter::new(if name=="box"{M::MaxBox}else{M::InverseBox},L::Maximum,48000.0 as $float,5.0 as $float)}}}
implementation!(c64,f64,compressor_f64,Compressor,"f64",comp_constructor!(compressor_f64,f64));
implementation!(c32,f32,compressor_f32,Compressor,"f32",comp_constructor!(compressor_f32,f32));
implementation!(l64,f64,limiter_f64,Limiter,"f64",lim_constructor!(limiter_f64,f64));
implementation!(lmix,f32,limiter_mixed,Limiter,"mixed",lim_constructor!(limiter_mixed,f32));
fn main(){let mut rows=Vec::new();for flush in[false,true]{for method in["peaklog","peaklinear","rmsiir","rmswindow","gainlinear","decoupled"]{rows.push(c64::run(method,flush));rows.push(c32::run(method,flush));}for method in["box","invbox"]{rows.push(l64::run(method,flush));rows.push(lmix::run(method,flush));}}println!("{{\"cases\":[{}]}}",rows.join(","));}
