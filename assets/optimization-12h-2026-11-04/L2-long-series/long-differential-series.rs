use std::{fs::File, io::{BufWriter, Write}};

const BASE: [f64; 34] = [0.,10.,0.,120.,0.7,100.,1.,0.,1.,0.,3600.,1.,1.,-6.,10.,0.,100.,0.7,100.,0.,0.,0.,0.,0.,0.,f64::NEG_INFINITY,0.,0.,f64::NEG_INFINITY,0.,0.,0.,0.,100.];
fn main() {
    let args: Vec<_> = std::env::args().collect();
    let rate: usize = args[1].parse().unwrap();
    let seconds: usize = args[2].parse().unwrap();
    let output = std::path::Path::new(&args[3]);
    let mut before = before::synth::Synthesizer::new();
    let mut after = after::synth::Synthesizer::new();
    before.set_sample_rate(rate as f64); after.set_sample_rate(rate as f64);
    let _mode=before::float_mode::FloatMode::flush_subnormals();
    let mut rng=0x8794_ca30_0987_1234_u64;
    let mut random=|| {rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;(rng>>11) as f64 / ((1_u64<<53) as f64)};
    let mut plain=BASE;
    let mut values=[0.;34];
    let mut global_peak=0.0_f64; let mut window_peak=0.0_f64; let mut error_square=0.; let mut reference_square=0.;
    let mut max_f32_error=0.0_f64;
    let mut global_at=0; let mut global_ch=0; let mut note_id=0_i32;
    let mut worst_settings=plain; let mut worst_pair=[[0.;2];2];
    let mut records=Vec::new();
    let mut series = [[0.0; 2];32]; let mut series_start=0;let mut series_end=0;
    for n in 0..rate*seconds {
        if n%(rate*30)==0 {
            let scene=n/(rate*30);
            plain=BASE;
            plain[0]=(scene%5) as f64;
            plain[6]=[1.,3.,7.][scene/2%3]; plain[7]=[0.,9.,25.,100.][scene/3%4];
            plain[8]=[1.,4.,8.,16.,32.][scene/5%5];
            plain[9]=(scene%7) as f64;plain[10]=[-1200.,1200.,4800.,9600.][scene/2%4];
            plain[11]=[0.5,1.,3.,10.][scene/3%4];plain[12]=(scene/7%3) as f64;
            plain[13]=[-6.,0.,12.][scene/11%3];
            plain[1]=[0.,10.,300.,10000.][scene%4];plain[3]=[0.,100.,500.,10000.][scene/3%4];
            plain[4]=[0.,0.7,1.][scene/2%3];plain[5]=[0.,100.,1000.,10000.][scene/5%4];
            plain[14]=plain[1];plain[16]=plain[3];plain[17]=[0.,0.5,1.][scene/3%3];plain[18]=plain[5];
            plain[19]=[-4800.,0.,1200.,4800.][scene/5%4];plain[20]=[0.,60.,100.][scene%3];
            plain[22]=[0.,12.][scene/11%2];
            plain[23]=((scene+1)%5) as f64;plain[24]=[-2400.,0.,700.,2400.][scene%4];
            plain[25]=[f64::NEG_INFINITY,-18.,0.,12.][scene/3%4];
            plain[26]=((scene+2)%5) as f64;plain[27]=[-2400.,0.,1200.,2400.][scene/3%4];
            plain[28]=[f64::NEG_INFINITY,-18.,0.,12.][scene/7%4];
            plain[29]=[0.,15.,50.,200.][scene/5%4];plain[30]=[0.,10.,50.,200.][scene/7%4];
            plain[31]=(scene/3%3) as f64;plain[32]=[0.,12.,24.,48.][scene/3%4];plain[33]=[0.,25.,100.][scene/5%3];
            assert!(plain.iter().enumerate().all(|(i,&v)|before::parameters::valid_plain(i,v)));
            values=std::array::from_fn(|i|before::parameters::to_normalized(i,plain[i]));
            before.set_parameters(values);after.set_parameters(values);
        }
        if n%127==0 {
            let scene=n/(rate*30);let position=(n%(rate*3)) as f64/(rate*3) as f64;
            let triangle=1.-(2.*position-1.).abs();
            let index=[10,11,19,21,29,32,33][scene%7];
            let (low,high)=[(-1200.,7200.),(0.5,10.),(-4800.,4800.),(-100.,100.),(0.,200.),(0.,48.),(0.,100.)][scene%7];
            plain[index]=low+(high-low)*triangle;values[index]=before::parameters::to_normalized(index,plain[index]);
            before.set_parameters(values);after.set_parameters(values);
        }
        if n%9973==0 {
            let pitch=(random()*128.) as i16;let velocity=random() as f32;
            before.note_on(before::voice::Note{id:note_id,channel:0,pitch},0.,velocity);
            after.note_on(after::voice::Note{id:note_id,channel:0,pitch},0.,velocity);
            note_id=note_id.wrapping_add(1);
        }
        if n%9973==5000 && note_id>3 {
            before.note_off(before::voice::Note{id:note_id-3,channel:0,pitch:60});
            after.note_off(after::voice::Note{id:note_id-3,channel:0,pitch:60});
        }
        if n>0 && n%(rate*601)==0 {before.stop();after.stop();}
        if n == series_end {
            let until_next = |period:usize,offset:usize| {let d=(period+offset-n%period)%period;if d==0 {period} else {d}};
            let count = [32,rate*seconds-n,until_next(rate*30,0),until_next(127,0),until_next(9973,0),until_next(9973,5000),until_next(rate*601,0)].into_iter().min().unwrap();
            series_start=n;series_end=n+count;
            after.generate_samples(&mut series[..count]);
        }
        let a=before.generate_sample();let b=series[n-series_start];
        for ch in 0..2 {
            assert!(a[ch].is_finite()&&b[ch].is_finite(),"nonfinite at {n}, {ch}, {a:?}, {b:?}");
            max_f32_error=max_f32_error.max(((b[ch] as f32) as f64-(a[ch] as f32) as f64).abs());
            let error=(b[ch]-a[ch]).abs(); window_peak=window_peak.max(error);
            error_square+=error*error;reference_square+=a[ch]*a[ch];
            if error>global_peak {global_peak=error;global_at=n;global_ch=ch;worst_settings=plain;worst_pair=[a,b];}
        }
        if (n+1)%rate==0 {
            records.push(((n+1)/rate,window_peak));window_peak=0.;
            if (n+1)%(rate*60)==0 {eprintln!("audio_seconds={} peak_error={global_peak:.9e}",(n+1)/rate);}
        }
    }
    std::fs::create_dir_all(output).unwrap();
    let mut file=BufWriter::new(File::create(output.join("error.csv")).unwrap());
    writeln!(file,"audio_seconds,max_absolute_error").unwrap();for (time,error) in records {writeln!(file,"{time},{error:.17e}").unwrap();}
    let report=format!("{{\"rate\":{rate},\"seconds\":{seconds},\"max_absolute_error\":{global_peak:.17e},\"max_absolute_error_f32\":{max_f32_error:.17e},\"worst_sample\":{global_at},\"worst_channel\":{global_ch},\"rms_error\":{:.17e},\"reference_rms\":{:.17e},\"pass\":{}}}\n",(error_square/(rate*seconds*2) as f64).sqrt(),(reference_square/(rate*seconds*2) as f64).sqrt(),global_peak<0.001 && max_f32_error<0.001);
    std::fs::write(output.join("result.json"),&report).unwrap();std::fs::write(output.join("worst.txt"),format!("settings={worst_settings:?}\nsamples={worst_pair:?}\n")).unwrap();println!("{report}");
}
