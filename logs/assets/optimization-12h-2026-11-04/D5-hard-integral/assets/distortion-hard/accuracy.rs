// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
#[path="float_mode.rs"] mod float_mode;
mod before {pub fn hard_second(a: f64, b: f64, c: f64) -> f64 {
    if a >= 1. {
        return 1.;
    }
    if c <= -1. {
        return -1.;
    }
    if a >= -1. && c <= 1. {
        return (a + b + c) / 3.;
    }
    let span = c - a;
    let integrate = |lo: f64, hi: f64, rising: bool| {
        if hi == lo {
            return 0.;
        }
        let mut sum = 0.;
        let mut l = lo;
        for r in [(-1.0_f64).clamp(lo, hi), 1.0_f64.clamp(lo, hi), hi] {
            let d = r - l;
            if d > 0. {
                let mid = l + d * 0.5;
                let val = mid.clamp(-1., 1.);
                let slope = if l >= -1. && r <= 1. { 1. } else { 0. };
                let (weight, ws) = if rising {
                    (((l - lo) + d * 0.5) / (hi - lo), 1. / (hi - lo))
                } else {
                    (((hi - r) + d * 0.5) / (hi - lo), -1. / (hi - lo))
                };
                sum += d * (val * weight + slope * ws * d * d / 12.);
            }
            l = r;
        }
        sum
    };
    2. * (integrate(a, b, true) + integrate(b, c, false)) / span
}
}
mod after {pub fn hard_second(a: f64, b: f64, c: f64) -> f64 {
    if a >= 1. {
        return 1.;
    }
    if c <= -1. {
        return -1.;
    }
    if a >= -1. && c <= 1. {
        return (a + b + c) * (1. / 3.);
    }
    let lo = a.max(-1.);
    let hi = c.min(1.);
    let mid = b.max(lo).min(hi);
    let inverse_span = 1.0 / (c - a);
    let mut out = lo;
    // 区間端が異なっても、差分はFTZで0になり得る。
    let left_width = mid - lo;
    if left_width > 0. {
        let span = b - a;
        let inverse_width = 1.0 / span;
        let x = (lo - a) * inverse_width;
        let y = (mid - a) * inverse_width;
        out += left_width * (1.0 - (x * x + x * y + y * y) * (span * inverse_span) * (1.0 / 3.0));
    }
    let right_width = hi - mid;
    if right_width > 0. {
        let span = c - b;
        let inverse_width = 1.0 / span;
        let x = (c - mid) * inverse_width;
        let y = (c - hi) * inverse_width;
        out += right_width * (x * x + x * y + y * y) * (span * inverse_span) * (1.0 / 3.0);
    }
    out
}
}

fn main(){
 let _ftz=float_mode::FloatMode::flush_subnormals();
 let mut seed=7395_u64;let mut max=0.0_f64;let mut cases=0;let mut rejected_baseline=0;
 for exponent in [-310,-306,-300,-200,-150,-100,-20,-9,-3,0,3,6,12,30,70,100,150,154] {
  let scale=10.0_f64.powi(exponent);
  for _ in 0..200000 {
   let mut random=||{seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);(seed>>11) as f64 /9007199254740992.0*2.-1.};
   let mut v=[random()*scale,random()*scale,random()*scale];
   if exponent<0 {v[2]=random()*3.;}
   v.sort_by(f64::total_cmp);let[a,b,c]=v;
   let x=before::hard_second(a,b,c);let y=after::hard_second(a,b,c);
   assert!(y.is_finite(),"after {v:?} {y}");
   if x.is_finite(){max=max.max((x-y).abs());cases+=1;}else{rejected_baseline+=1;}
  }
  println!("exponent={exponent},max_abs={max:.17e},finite_comparisons={cases},baseline_nonfinite={rejected_baseline}");
 }
}
