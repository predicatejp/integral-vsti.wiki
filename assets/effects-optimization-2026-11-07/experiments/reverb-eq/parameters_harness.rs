use std::{hint::black_box,time::{Duration,Instant}};
fn bench<F,T>(mut convert:F,burn:u64) where F:FnMut(&[f64;parameters::COUNT])->T {
    let mut values=parameters::defaults();
    let positions:Vec<_>=(0..192000).map(|n|0.2+0.6*n as f64/192000.).collect();
    let start=Instant::now();let mut cycles=0;
    while cycles==0 || start.elapsed()<Duration::from_millis(burn) {
        for &v in &positions {values[INDEX]=v;black_box(convert(black_box(&values)));}cycles+=1;
    }
    let start=Instant::now();
    for &v in &positions {values[INDEX]=v;black_box(convert(black_box(&values)));}
    let elapsed=start.elapsed().as_nanos();
    println!("parameters,48000,{:.9},{elapsed},{cycles}",elapsed as f64/positions.len() as f64);
}
fn main(){
    let args:Vec<_>=std::env::args().collect();
    match args[1].as_str(){
        "before"=>bench(parameters::EFFECT,args[2].parse().unwrap()),
        "after"=>bench(optimized::EFFECT,args[2].parse().unwrap()),
        "error"=>{
            let mut maximum=0_f64;let mut relative=0_f64;
            for i in 34..parameters::COUNT {for n in 0..=100000 {
                let value=n as f64/100000.;let a=parameters::to_plain(i,value);let b=optimized::to_plain(i,value);
                assert!(optimized::valid_plain(i,b),"{i} {value} {b}");
                maximum=maximum.max((a-b).abs());relative=relative.max(((a-b)/a).abs());
            }}
            println!("EFFECT,max_absolute={maximum:e},max_relative={relative:e}");
        },
        _=>panic!("usage: before|after BURN_MS; error")
    }
}
