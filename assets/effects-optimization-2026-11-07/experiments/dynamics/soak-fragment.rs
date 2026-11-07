fn soak<E:Effect,B:Effect>(name:&str,limiter:bool){
 for rate in [44100.,48000.,96000.,192000.] {
 let length=(rate*120.)as usize;let mut a=E::new(rate,9);let mut b=B::new(rate,9);let mut seed=12345_u64;let(mut diff,mut reference,mut maximum,mut over)=(0.,0.,0_f64,0_f64);
 for n in 0..length {if n%64==0{a.update(rate,9,n);b.update(rate,9,n);}seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;let mut v=(seed>>11)as f64/((1_u64<<52)as f64)-1.;if n%(rate as usize*5)>rate as usize*2{v*=1e-3;}let x=[v,0.37*v];let y=a.sample(x,x);let r=b.sample(x,x);for ch in 0..2{let d=y[ch]-r[ch];diff+=d*d;reference+=r[ch]*r[ch];maximum=maximum.max(d.abs());assert!(y[ch].is_finite());if limiter{over=over.max(y[ch].abs()-E::ceiling(9,n/64*64));}}}
 let relative=(diff/reference).sqrt();println!("{{\"variant\":\"{name}\",\"rate\":{rate},\"seconds\":120,\"frames\":{length},\"relative_rms\":{relative:.16e},\"max_absolute\":{maximum:.16e},\"ceiling_over\":{over:.16e}}}");assert!(relative<=1e-4);assert!(over<1e-9);
 }
}
