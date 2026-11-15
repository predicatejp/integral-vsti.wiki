#![allow(dead_code)]
#[path="<experiment>/baseline/src/compressor.rs"] mod compressor;
#[path="<experiment>/baseline/src/float_mode.rs"] mod float_mode;
use compressor::{Compressor,CompressorParameters};
#[path="<experiment>/c10-relaxed-layout-fma/src/compressor.rs"] mod after_compressor;
fn after_parameters(p:CompressorParameters)->after_compressor::CompressorParameters {
    after_compressor::CompressorParameters { threshold_db:p.threshold_db, ratio:p.ratio, attack_ms:p.attack_ms, release_ms:p.release_ms, knee_db:p.knee_db, makeup_db:p.makeup_db, mix:p.mix }
}

use std::io::Write;
fn read(path:&str)->Vec<[f64;2]>{
    let bytes=std::fs::read(path).unwrap();assert_eq!(bytes.len()%16,0);
    bytes.chunks_exact(16).map(|b|[f64::from_le_bytes(b[..8].try_into().unwrap()),f64::from_le_bytes(b[8..].try_into().unwrap())]).collect()
}
fn parameters(norm:f64,knee:f64)->CompressorParameters{CompressorParameters{threshold_db:norm*60.-60.,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:(std::hint::black_box(knee)/24.)*24.,makeup_db:0.,mix:1.}}

fn main(){
    let _mode=float_mode::FloatMode::flush_subnormals();
    let args:Vec<_>=std::env::args().collect();let a=read(&args[1]);let b=read(&args[2]);assert_eq!(a.len(),b.len());
    let rate:f64=args[3].parse().unwrap();let norm:f64=args[4].parse().unwrap();let knee:f64=args[5].parse().unwrap();
    let mut p=parameters(norm,0.);p.knee_db=knee;
    let mut x=Compressor::new(p);let mut y=after_compressor::Compressor::new(after_parameters(p));assert!(x.prepare(rate)&&y.prepare(rate));
    let mut fa=std::io::BufWriter::new(std::fs::File::create(&args[6]).unwrap());
    let mut fb=std::io::BufWriter::new(std::fs::File::create(&args[7]).unwrap());
    for(&a,&b)in a.iter().zip(&b){for v in x.process_sample(a){fa.write_all(&v.to_le_bytes()).unwrap();}for v in y.process_sample(b){fb.write_all(&v.to_le_bytes()).unwrap();}}
    fa.flush().unwrap();fb.flush().unwrap();
}
