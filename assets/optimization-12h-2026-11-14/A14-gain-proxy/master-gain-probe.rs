use std::{hint::black_box, time::Instant};
const TABLE: usize = 1024;
#[inline(always)]
fn gain<const METHOD: u8>(db: f64) -> f64 {
    match METHOD {
        0 => 10.0_f64.powf(db / 20.0),
        1 => (db * (std::f64::consts::LOG2_10 / 20.0)).exp2(),
        2 => (db * (std::f64::consts::LN_10 / 20.0)).exp(),
        _ => unreachable!(),
    }
}
#[inline(never)]
fn run<const METHOD: u8>(values: &[f64; TABLE], iterations: usize) -> f64 {
    let mut checksum = 0.0;
    for i in 0..iterations {
        checksum += black_box(gain::<METHOD>(black_box(values[i & (TABLE - 1)])));
    }
    black_box(checksum)
}
fn call(method: u8, values: &[f64; TABLE], iterations: usize) -> f64 {
    match method { 0 => run::<0>(values, iterations), 1 => run::<1>(values, iterations), 2 => run::<2>(values, iterations), _ => unreachable!() }
}
fn accuracy<const METHOD: u8>(name: &str) {
    let mut peak=0.0f64; let mut relative=0.0f64; let mut at=0.0f64; let mut squares=0.0f64; let mut changed=0usize; let mut changed_f32=0usize;
    for i in 0..=1_000_000 {
        let normalized=i as f64/1_000_000.0;
        let db=if i==0 {f64::NEG_INFINITY} else {normalized*72.0-60.0};
        let before=gain::<0>(db); let after=gain::<METHOD>(db); let error=(after-before).abs();
        if error>peak {peak=error;at=normalized;}
        if before!=0.0 {relative=relative.max(error/before);}
        squares+=error*error; changed+=usize::from(before.to_bits()!=after.to_bits()); changed_f32+=usize::from((before as f32).to_bits()!=(after as f32).to_bits());
    }
    print!("\"{name}\":{{\"count\":1000001,\"different_f64\":{changed},\"different_f32\":{changed_f32},\"maximum_absolute_error\":{peak:e},\"maximum_relative_error\":{relative:e},\"rms_error\":{:e},\"normalized_at_maximum\":{at},\"mute_gain\":{},\"exact_db_points\":[",(squares/1_000_001.0).sqrt(),gain::<METHOD>(f64::NEG_INFINITY));
    for (i,db) in [-60.,-48.,-24.,-12.,-6.,0.,3.,6.,9.,12.].into_iter().enumerate() {
        if i!=0 {print!(",");}
        print!("{{\"db\":{db},\"before\":{:e},\"after\":{:e},\"error\":{:e}}}",gain::<0>(db),gain::<METHOD>(db),gain::<METHOD>(db)-gain::<0>(db));
    }
    print!("]}}");
}
fn main() {
    let args:Vec<_>=std::env::args().collect();
    if args.get(1).map(String::as_str)==Some("--accuracy") {
        print!("{{"); accuracy::<1>("exp2"); print!(","); accuracy::<2>("exp"); println!("}}"); return;
    }
    let method=match args[1].as_str() {"pow10"=>0,"exp2"=>1,"exp"=>2,_=>panic!("method")};
    let (low,high)=match args[2].as_str() {"full"=>(-60.0,12.0),"standard"=>(-12.0,0.0),_=>panic!("case")};
    let iterations:usize=args[3].parse().unwrap();
    let values=std::array::from_fn(|i|low+(high-low)*(i as f64+0.5)/TABLE as f64);
    let burn=Instant::now(); let mut cycles=0;
    while burn.elapsed().as_millis()<10 { black_box(call(method,&values,iterations)); cycles+=1; }
    let burn_in_ns=burn.elapsed().as_nanos();
    let start=Instant::now(); let checksum=call(method,&values,iterations); let elapsed=start.elapsed().as_nanos();
    println!("{{\"ns\":{},\"checksum\":{},\"iterations\":{iterations},\"burn_in_ns\":{burn_in_ns},\"burn_in_cycles\":{cycles},\"measurement_ns\":{elapsed}}}",elapsed as f64/iterations as f64,checksum.to_bits());
}
