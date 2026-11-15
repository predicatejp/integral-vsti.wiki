#[derive(Clone, Copy, PartialEq, Debug)]
enum Waveform { Sine, Triangle, Square, Sawtooth }
#[path="before/src/oscillator/adaa.rs"] mod before;
#[path="after/src/oscillator/adaa.rs"] mod after;
fn main() {
    let mut seed=20261103u64;
    let mut random=|| {seed=seed.wrapping_add(0x9e3779b97f4a7c15);let mut z=seed;z=(z^(z>>30)).wrapping_mul(0xbf58476d1ce4e5b9);z=(z^(z>>27)).wrapping_mul(0x94d049bb133111eb);((z^(z>>31))>>11) as f64 / ((1u64<<53) as f64)};
    let mut worst=0f64;
    println!("wave,harmonic,increment,span,n,reference_rms,error_rms,relative_db,max_error");
    for wave in [Waveform::Sine,Waveform::Triangle,Waveform::Square,Waveform::Sawtooth] {
        let mut bands:Vec<_>=(0..=28).map(|i|2f64.powf(i as f64/2.).floor()).collect();bands.dedup();
        for h in bands {
            let n=(4096f64.max(8.*h)/4.).ceil()*4.;
            let boundary=0.5/h;
            for inc in [0.1/h,0.45/h,0.475/h,boundary.next_down(),boundary,boundary.next_up()] {
                let a=before::Bank::new(wave,inc);let b=after::Bank::new(wave,inc);
                for span in [0.,1e-12,1e-8,0.00009/n,0.5/n,0.999/n,1.001/n,2./n,0.01,0.5,4.] {
                    let mut sq=0.;let mut err=0.;let mut max=0f64;let mut count=0;
                    for i in 0..512 {
                        let x=if i<256 {4.*random()-2.} else {(i%16) as f64*0.25-2. + (random()-0.5)*span};
                        let y=x+span*if i%7==0{0.}else if i%7==1{1.}else{random()};
                        let z=x+span;
                        let old=a.generate_sample(x,y,z);let new=b.generate_sample(x,y,z);
                        assert!(old.is_finite()&&new.is_finite());
                        if (old-new).abs()>worst {worst=(old-new).abs();eprintln!("{wave:?} inc={inc:.17e} q=[{x:.17e},{y:.17e},{z:.17e}] old={old:.17e} new={new:.17e}");}
                        sq+=old*old;err+=(old-new).powi(2);max=max.max((old-new).abs());count+=1;
                    }
                    let rms=(sq/count as f64).sqrt();let e=(err/count as f64).sqrt();
                    let db=20.*(e/rms.max(1e-30)).max(1e-30).log10();
                    println!("{wave:?},{h},{inc},{span},{count},{rms},{e},{db},{max}");
                }
            }
        }
    }
}
