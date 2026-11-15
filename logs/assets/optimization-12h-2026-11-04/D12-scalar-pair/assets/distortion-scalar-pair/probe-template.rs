#![allow(dead_code)]
#[path="DISTORTION_PATH"] mod distortion;
use distortion::{Distortion,DistortionParameters,ClipperType};
#[unsafe(no_mangle)]
pub fn call_hard(d:&mut Distortion,left:f64,right:f64,gain:f64)->f64{let p=DistortionParameters{clipper:ClipperType::Hard,gain,mix:1.};let out=d.process_sample([left,right],&p);out[0]+out[1]}
#[unsafe(no_mangle)]
pub fn call_soft(d:&mut Distortion,left:f64,right:f64,gain:f64)->f64{let p=DistortionParameters{clipper:ClipperType::Soft,gain,mix:1.};let out=d.process_sample([left,right],&p);out[0]+out[1]}
