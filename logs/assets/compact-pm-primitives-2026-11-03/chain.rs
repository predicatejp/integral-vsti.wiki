#![allow(dead_code)]
#[path="after/src/random.rs"] mod random;
#[path="before/src/oscillator.rs"] mod before;
#[path="after/src/oscillator.rs"] mod after;
fn main() {
    let old_w=[before::Waveform::Sine,before::Waveform::Triangle,before::Waveform::Square,before::Waveform::Sawtooth];
    let new_w=[after::Waveform::Sine,after::Waveform::Triangle,after::Waveform::Square,after::Waveform::Sawtooth];
    println!("wave,modulator,rate,hz,depth,unison,rapid,frames,reference_rms,error_rms,relative_db,max_error");
    for w in 0..4 { for m in 0..4 { for rate in [44100.,48000.,192000.] {
    for hz in [8.175798915643707,55.,440.,3520.,12543.853951415975] { for depth in [0.,0.1,1.,2.] {
    for unison in [1,7] { for rapid in [false,true] {
        if rapid && (hz!=440. || depth!=2.) {continue;}
        let mut old:[before::Oscillator;3]=std::array::from_fn(|_|before::Oscillator::new());
        let mut new:[after::Oscillator;3]=std::array::from_fn(|_|after::Oscillator::new());
        let mut sq=0.;let mut error=0.;let mut maximum=0f64;
        let frames=4096;
        for n in 0..frames {
            let d=if rapid {if n%512<256 {2.*(n%256) as f64/255.}else{0.2}}else{depth};
            let f=if rapid {hz*2f64.powf(4.*(n as f64/1024.).sin())}else{hz};
            let mut previous=[0.;2];
            for i in (0..3).rev() {
                let wave=if i==0 {w}else if i==1{m}else{(m+1)%4};
                let voices=if i==0{unison}else{1};
                let freq=f*[1.,2.,0.5][i];
                let a=old[i].generate_sample(&before::OscillatorInput {waveform:old_w[wave],phase_mode:before::PhaseMode::Zero,unison_voices:voices,detune_cents:25.,frequency_hz:freq,phase_modulation:previous[0]*d,phase_modulated:i<2&&d!=0.,active:true,note_generation:1+(n/2048) as u64},rate);
                let b=new[i].generate_sample(&after::OscillatorInput {waveform:new_w[wave],phase_mode:after::PhaseMode::Zero,unison_voices:voices,detune_cents:25.,frequency_hz:freq,phase_modulation:previous[1]*d,phase_modulated:i<2&&d!=0.,active:true,note_generation:1+(n/2048) as u64},rate);
                previous=[a.values[0],b.values[0]];
                if i==0 {
                    let v=a.values.iter().sum::<f64>();let u=b.values.iter().sum::<f64>();
                    assert!(v.is_finite()&&u.is_finite());sq+=v*v;error+=(v-u).powi(2);maximum=maximum.max((v-u).abs());
                }
            }
        }
        let rms=(sq/frames as f64).sqrt();let e=(error/frames as f64).sqrt();let db=20.*(e/rms.max(1e-30)).max(1e-30).log10();
        println!("{w},{m},{rate},{hz},{depth},{unison},{rapid},{frames},{rms},{e},{db},{maximum}");
    }}}}}}
}
}
