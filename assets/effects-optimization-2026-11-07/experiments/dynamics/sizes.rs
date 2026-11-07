#![allow(dead_code)]
#[path="compressor/baseline.rs"]mod c0;
#[path="../../after/compressor/src/compressor.rs"]mod c1;
#[path="limiter/baseline.rs"]mod l0;
#[path="../../after/limiter/src/limiter.rs"]mod l1;
fn main(){println!("{{\"compressor_before\":{},\"compressor_after\":{},\"limiter_before\":{},\"limiter_after\":{}}}",size_of::<c0::Compressor>(),size_of::<c1::Compressor>(),size_of::<l0::Limiter>(),size_of::<l1::Limiter>());}
