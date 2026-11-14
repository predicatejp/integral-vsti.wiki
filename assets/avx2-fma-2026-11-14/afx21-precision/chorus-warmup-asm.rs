#![allow(dead_code)]
#[path="baseline/src/chorus.rs"] mod before;
#[path="effects-chorus-warmup/src/chorus.rs"] mod after;
#[unsafe(no_mangle)] pub fn before(s:&mut before::Chorus,x:[f64;2])->[f64;2]{s.process_sample(x)}
#[unsafe(no_mangle)] pub fn after(s:&mut after::Chorus,x:[f64;2])->[f64;2]{s.process_sample(x)}
