// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
#[path="before/soft.rs"]mod before;
#[path="after/soft.rs"]mod after;
fn main(){for b in [1e3,1e6,1e9,1e12,1e15]{for delta in [0.001,0.01,0.1,1.]{let a=0.;let c=b+delta;let eval=|f:fn(f64)->[f64;4],s:fn(f64,f64,f64,f64,f64,f64)->f64|s(a,b,c,f(a)[0],f(b)[0],f(c)[0]);let x=eval(before::eval,before::second);let y=eval(after::eval,after::second);println!("b={b},delta={delta},before={x},after={y},error={}",(x-y).abs());}}}
