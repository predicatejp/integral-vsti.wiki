fn main() {
    use std::io::Write;
    let args:Vec<_>=std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);
    let rate:usize=args[2].parse().unwrap();
    let seconds:usize=args[3].parse().unwrap();
    for (mode,name) in ["stepped","smooth","overload","noise"].into_iter().enumerate() {
        let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
        let mut plain=BASE;plain[8]=32.;plain[6]=7.;plain[7]=25.;plain[20]=100.;plain[12]=1.;
        plain[13]=12.;plain[22]=12.;plain[25]=0.;plain[28]=0.;plain[29]=200.;plain[30]=200.;
        plain[1]=1.;plain[3]=10.;plain[4]=1.;plain[5]=100.;plain[9]=2.;plain[11]=10.;
        plain[31]=1.;plain[32]=48.;plain[33]=100.;
        let mut rng=0x12345678_u64;
        let mut random=||{rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;(rng>>11) as f64/(1_u64<<53) as f64};
        let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("stress-{}-{}.f64",name,rate))).unwrap());
        let mut values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));
        synth.set_parameters(values);
        let _float_mode=float_mode::FloatMode::flush_subnormals();
        for n in 0..rate*seconds {
            if n%997==0 {
                let pitch=(36.+random()*60.) as i16;
                assert!(synth.note_on(Note{id:(n/997) as i32,channel:0,pitch},0.,0.65+(random()*0.35) as f32));
            }
            if n%997==499 && n/997>4 {synth.note_off(Note{id:(n/997-4) as i32,channel:0,pitch:60});}
            if n%2048==0 {
                for (i,lo,hi) in [(0,0.,4.),(9,0.,7.),(23,0.,4.),(26,0.,4.),(31,0.,3.)] {
                    plain[i]=(lo+random()*(hi-lo)).floor();
                }
                plain[10]=-2400.+random()*12000.;plain[19]=-4800.+random()*9600.;
                plain[29]=random()*200.;plain[30]=random()*200.;plain[21]=random()*200.-100.;
                if mode==3 {plain[0]=4.;plain[23]=4.;plain[26]=4.;}
                values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));synth.set_parameters(values);
            }
            if mode==0 && n%257==0 {
                for i in [1,2,3,5,14,15,16,18] {plain[i]=if random()<0.3 {0.} else {10_f64.powf(random()*4.)};}
                plain[4]=random();plain[17]=random();plain[11]=0.5+random()*9.5;
                values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));synth.set_parameters(values);
            }
            if mode==1 {
                let q=(n as f64/(rate as f64*0.05)).fract();
                values[10]=q;values[11]=0.01+0.98*q;values[32]=q;
                values[29]=q;values[30]=1.-q;synth.set_parameters(values);
            }
            if mode==2 && n%(rate/2)==0 {values[31]=if n/rate%2==0 {0.5} else {1.};synth.set_parameters(values);}
            if n==rate*seconds/2 {synth.stop();}
            let sample=synth.generate_sample();
            for value in sample {file.write_all(&value.to_le_bytes()).unwrap();}
        }
    }
}
