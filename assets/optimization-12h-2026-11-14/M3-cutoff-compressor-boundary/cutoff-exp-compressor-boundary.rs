#![allow(dead_code)]
#[path="<experiment>/baseline/src/compressor.rs"] mod compressor;
#[path="<experiment>/baseline/src/float_mode.rs"] mod float_mode;
use compressor::{Compressor,CompressorParameters};
use std::io::Write;
fn read(path:&str)->Vec<[f64;2]>{
    let bytes=std::fs::read(path).unwrap();assert_eq!(bytes.len()%16,0);
    bytes.chunks_exact(16).map(|b|[f64::from_le_bytes(b[..8].try_into().unwrap()),f64::from_le_bytes(b[8..].try_into().unwrap())]).collect()
}
fn parameters(norm:f64,knee:f64)->CompressorParameters{CompressorParameters{threshold_db:norm*60.-60.,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:(std::hint::black_box(knee)/24.)*24.,makeup_db:0.,mix:1.}}
fn main(){
    let _mode=float_mode::FloatMode::flush_subnormals();
    let args:Vec<_>=std::env::args().collect();let a=read(&args[1]);let b=read(&args[2]);assert_eq!(a.len(),b.len());
    let rate:f64=args[3].parse().unwrap();let mut candidates:Vec<(f64,f64,usize)>=Vec::new();
    let mut different=0usize;let mut scanned=0usize;let mut failed=0usize;
    let mut input_sum=[0.;2];let mut input_peak=[0_f64;2];
    for(n,(&x,&y))in a.iter().zip(&b).enumerate(){
        for c in 0..2{let e=y[c]-x[c];input_sum[c]+=e*e;input_peak[c]=input_peak[c].max(e.abs());}
        let px=x[0].abs().max(x[1].abs());let py=y[0].abs().max(y[1].abs());
        if px.to_bits()==py.to_bits()||!(0.03..1.).contains(&px)||!(0.03..1.).contains(&py){continue}different+=1;
        for peak in [px,py]{
            let norm=(20.*peak.log10()+60.)/60.;
            for delta in -4i64..=4{
                let norm=f64::from_bits(norm.to_bits().wrapping_add_signed(delta));if !(0.0..=1.).contains(&norm){continue}
                let p=parameters(norm,1e-200);let ox=Compressor::new(p).process_sample(x);let oy=Compressor::new(p).process_sample(y);
                let error=(ox[0]-oy[0]).abs().max((ox[1]-oy[1]).abs());assert!(error.is_finite());scanned+=1;
                if error>1e-4{
                    failed+=1;
                    if !candidates.iter().any(|item|item.1.to_bits()==norm.to_bits()){
                        candidates.push((error,norm,n));candidates.sort_unstable_by(|a,b|b.0.total_cmp(&a.0));candidates.truncate(8);
                    }
                }
            }
        }
    }
    eprintln!("frames={} eligible_different_peaks={different} scanned={scanned} scalar_over_limit={failed} input_peak={input_peak:?} input_rms={:?}",a.len(),input_sum.map(|v|(v/a.len()as f64).sqrt()));
    println!("rank,source_frame,knee,threshold_normalized,threshold_db,point_error,rms_l,rms_r,peak_l,peak_r,f32_rms_l,f32_rms_r,f32_peak_l,f32_peak_r");
    for(rank,&(point_error,norm,n))in candidates.iter().enumerate(){
        for knee in [0.,1e-200,1e-12,1e-6,0.1,6.]{
            let p=parameters(norm,knee);let mut x=Compressor::new(p);let mut y=Compressor::new(p);assert!(x.prepare(rate)&&y.prepare(rate));
            let(mut sum,mut peak,mut sum32,mut peak32)=([0.;2],[0_f64;2],[0.;2],[0_f64;2]);
            let mut trace=(rank==0 && knee==1e-200).then(||std::io::BufWriter::new(std::fs::File::create(&args[4]).unwrap()));
            if let Some(f)=&mut trace{writeln!(f,"frame,up_before_l,up_after_l,up_before_r,up_after_r,before_l,after_l,before_r,after_r").unwrap();}
            for(frame,(&av,&bv))in a.iter().zip(&b).enumerate(){let ax=x.process_sample(av);let by=y.process_sample(bv);
                if frame.abs_diff(n)<=8{if let Some(f)=&mut trace{writeln!(f,"{frame},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e}",av[0],bv[0],av[1],bv[1],ax[0],by[0],ax[1],by[1]).unwrap();}}
                for c in 0..2{let e=by[c]-ax[c];let e32=f64::from(by[c]as f32)-f64::from(ax[c]as f32);assert!(e.is_finite()&&e32.is_finite());sum[c]+=e*e;peak[c]=peak[c].max(e.abs());sum32[c]+=e32*e32;peak32[c]=peak32[c].max(e32.abs());}
            }
            let rms=sum.map(|v|(v/a.len()as f64).sqrt());let rms32=sum32.map(|v|(v/a.len()as f64).sqrt());
            println!("{rank},{n},{:.17e},{norm:.17e},{:.17e},{point_error:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e}",p.knee_db,p.threshold_db,rms[0],rms[1],peak[0],peak[1],rms32[0],rms32[1],peak32[0],peak32[1]);
        }
    }
}
