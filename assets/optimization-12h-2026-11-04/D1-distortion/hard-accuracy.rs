fn original(a: f64, b: f64, c: f64) -> f64 {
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
fn hard_second(a: f64, b: f64, c: f64) -> f64 {
    if a >= 1. { return 1.; }
    if c <= -1. { return -1.; }
    if a >= -1. && c <= 1. { return (a + b + c) / 3.; }
    let lo = a.max(-1.);
    let hi = c.min(1.);
    let mid = b.clamp(lo, hi);
    let mut out = lo;
    if mid > lo {
        let span = b - a;
        let x = (lo - a) / span;
        let y = (mid - a) / span;
        out += (mid - lo) * (1. - (x*x + x*y + y*y) * (span / (c-a)) / 3.);
    }
    if hi > mid {
        let span = c - b;
        let x = (c - mid) / span;
        let y = (c - hi) / span;
        out += (hi - mid) * (x*x + x*y + y*y) * (span / (c-a)) / 3.;
    }
    out
}
fn main(){
 let mut state=1_u64;let mut worst=0.0_f64;let mut worst_input=[0.;3];let mut count=0;
 for scale in [1e-9,0.001,0.1,1.,3.,10.,100.,1e3,1e6,1e9,1e12]{
 for _ in 0..200000{ let mut v=[0.;3];for x in &mut v{state=state.wrapping_mul(6364136223846793005).wrapping_add(1);*x=((state>>11) as f64/9007199254740992.0*2.-1.)*scale;}v.sort_by(f64::total_cmp);let [a,b,c]=v;let error=(original(a,b,c)-hard_second(a,b,c)).abs();if error>worst{worst=error;worst_input=v;}count+=1;}
 println!("scale={scale},count={count},max_error={worst:.18e},input={worst_input:?}");
 }
}
