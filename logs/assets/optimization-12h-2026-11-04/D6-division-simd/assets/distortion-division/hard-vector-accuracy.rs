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
mod after {pub fn hard_pair(x: [f64; 2], p: [f64; 2], o: [f64; 2]) -> [f64; 2] {
    let mut out = [0.; 2];
    for ch in 0..2 {
        let a = x[ch].min(p[ch]).min(o[ch]);
        let c = x[ch].max(p[ch]).max(o[ch]);
        let b = x[ch].max(p[ch]).min(x[ch].min(p[ch]).max(o[ch]));
        let lo = a.max(-1.).min(1.);
        let hi = c.max(-1.).min(1.);
        let mid = b.max(lo).min(hi);
        let inverse = 1. / (c - a).max(f64::MIN_POSITIVE);
        let left_inverse = 1. / (b - a).max(f64::MIN_POSITIVE);
        let lx = ((lo - a) * left_inverse).max(0.).min(1.);
        let ly = ((mid - a) * left_inverse).max(0.).min(1.);
        let left =
            (mid - lo) * (1. - (lx * lx + lx * ly + ly * ly) * (b - a) * inverse * (1. / 3.));
        let right_inverse = 1. / (c - b).max(f64::MIN_POSITIVE);
        let rx = ((c - mid) * right_inverse).max(0.).min(1.);
        let ry = ((c - hi) * right_inverse).max(0.).min(1.);
        let right = (hi - mid) * (rx * rx + rx * ry + ry * ry) * (c - b) * inverse * (1. / 3.);
        out[ch] = lo + left + right;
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
   let x=before::hard_second(a,b,c);let y=after::hard_pair([a,-a],[b,-b],[c,-c])[0];
   assert!(y.is_finite(),"after {v:?} {y}");
   if x.is_finite(){max=max.max((x-y).abs());cases+=1;}else{rejected_baseline+=1;}
  }
  println!("exponent={exponent},max_abs={max:.17e},finite_comparisons={cases},baseline_nonfinite={rejected_baseline}");
 }
}
