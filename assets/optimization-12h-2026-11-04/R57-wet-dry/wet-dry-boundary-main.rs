fn main() {
    use std::io::Write;
    let args: Vec<_> = std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);
    let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
    for phase in 0..3 {
        let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
        let mut plain=BASE;plain[8]=8.;plain[6]=7.;plain[7]=25.;plain[20]=100.;plain[12]=phase as f64;
        plain[13]=12.;plain[22]=12.;plain[1]=1.;plain[3]=3.;plain[4]=0.7;plain[5]=1.;
        plain[14]=1.;plain[16]=2.;plain[17]=0.;plain[18]=1.;plain[19]=4800.;plain[11]=10.;plain[32]=48.;
        let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("wet-dry-phase{}-{}.f64",phase,rate))).unwrap());
        let _float_mode=float_mode::FloatMode::flush_subnormals();
        let mut at=0;let mut step=0;
        while at<rate*seconds {
            if step%17==0 {
                plain[0]=((step/17)%5) as f64;plain[23]=((step/17+1)%5) as f64;plain[26]=((step/17+2)%5) as f64;
                plain[9]=((step/17)%7) as f64;plain[24]=((step%480) as f64-240.)*10.;plain[27]=-plain[24];
                plain[31]=((step/51)%3) as f64;
            }
            plain[25]=if step%29<8 {0.} else {f64::NEG_INFINITY};
            plain[28]=if step%31<8 {0.} else {f64::NEG_INFINITY};
            plain[29]=if step%37<8 {100.} else {0.};plain[30]=if step%41<8 {100.} else {0.};
            let mut values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));
            values[33]=[1.0,1.0,f64::from_bits(1.0_f64.to_bits()-1),0.0,0.65,1.0,0.0][step%7];
            synth.set_parameters(values);
            let note=Note{id:(step/13) as i32,channel:0,pitch:48+((step/13)%36) as i16};
            if step%13==0 {assert!(synth.note_on(note,0.,0.8));}
            if step%13==9 {synth.note_off(note);}
            if step%401==400 {synth.stop();}
            let length=[1,2,7,31,32,33,127][step%7].min(rate*seconds-at);
            let mut output=[[0.;2];127];synth.generate_samples(&mut output[..length]);
            for sample in &output[..length] {for value in sample {file.write_all(&value.to_le_bytes()).unwrap();}}
            at+=length;step+=1;
        }
    }
}
