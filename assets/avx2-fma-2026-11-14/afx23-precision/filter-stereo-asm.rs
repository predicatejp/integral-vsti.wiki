#![allow(dead_code)]
#[path="baseline/src/filter.rs"]mod before;
#[path="effects-filter-stereo/src/filter.rs"]mod after;
#[path="effects-filter-compact/src/filter.rs"]mod compact;
#[unsafe(no_mangle)]pub fn compact_filter(s:&mut compact::Filter,x:[f64;2],t:compact::FilterType,p:&compact::FilterParameters,r:f64)->[f64;2]{s.process_sample(x,t,p,r)}
#[unsafe(no_mangle)]pub fn before_svf(s:&mut before::Svf,x:f64,p:&before::FilterParameters,r:f64)->before::SvfOutput{s.process_sample(x,p,r)}
#[unsafe(no_mangle)]pub fn after_svf(s:&mut after::Svf,x:f64,p:&after::FilterParameters,r:f64)->after::SvfOutput{s.process_sample(x,p,r)}
#[unsafe(no_mangle)]pub fn before_filter(s:&mut before::Filter,x:[f64;2],t:before::FilterType,p:&before::FilterParameters,r:f64)->[f64;2]{s.process_sample(x,t,p,r)}
#[unsafe(no_mangle)]pub fn after_filter(s:&mut after::Filter,x:[f64;2],t:after::FilterType,p:&after::FilterParameters,r:f64)->[f64;2]{s.process_sample(x,t,p,r)}
