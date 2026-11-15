#![allow(dead_code)]
#[path="DISTORTION_PATH"]mod distortion;
use distortion::{Distortion,DistortionParameters,ClipperType};
#[unsafe(no_mangle)]pub fn sample_hard(d:&mut Distortion,x:[f64;2],g:f64)->[f64;2]{d.process_sample(x,&DistortionParameters{clipper:ClipperType::Hard,gain:g,mix:1.})}
#[unsafe(no_mangle)]pub fn sample_soft(d:&mut Distortion,x:[f64;2],g:f64)->[f64;2]{d.process_sample(x,&DistortionParameters{clipper:ClipperType::Soft,gain:g,mix:1.})}
#[unsafe(no_mangle)]pub fn samples_hard(d:&mut Distortion,x:&[[f64;2]],y:&mut [[f64;2]],g:f64){d.process_samples(x,y,&DistortionParameters{clipper:ClipperType::Hard,gain:g,mix:1.})}
#[unsafe(no_mangle)]pub fn samples_soft(d:&mut Distortion,x:&[[f64;2]],y:&mut [[f64;2]],g:f64){d.process_samples(x,y,&DistortionParameters{clipper:ClipperType::Soft,gain:g,mix:1.})}
