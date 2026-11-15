//! Frozen modulation topology driven by sample-positioned parameter trajectories.
//! Each trajectory row: center,depth,rate,feedback,mix,wet_sign,voices,dry_delay.
#[path = "../snapshots/DM01/delay.rs"]
mod delay;
#[path = "../snapshots/DM01/modulation.rs"]
mod modulation;
use modulation::{LfoKind, Modulation, ModulationParameters};
use std::io::Write;
fn run<const M: usize>(args: &[String]) {
    let kind = match args[2].as_str() { "sine"=>LfoKind::Sine,"random"=>LfoKind::Random,_=>panic!("LFO") };
    let input=std::fs::read(&args[3]).unwrap();
    let trajectory=std::fs::read(&args[4]).unwrap();
    assert_eq!(input.len()*4,trajectory.len());
    let rate:f64=args[7].parse().unwrap();
    let initial_voices=f64::from_le_bytes(trajectory[48..56].try_into().unwrap())as usize;
    let parameters=ModulationParameters { center_samples:rate*0.02,depth_samples:rate*0.002,rate_hz:0.7,sample_rate:rate,
        voices:initial_voices,feedback:0.,mix:0.5,wet_sign:1.,lfo_kind:kind,dry_delay_samples:(rate*0.005).round()as usize };
    // Allocate sufficient dry storage even when a particular case bypasses it.
    let mut effect=Modulation::<M>::new((rate*0.1).ceil()as usize,parameters);
    let mut output=std::io::BufWriter::new(std::fs::File::create(&args[5]).unwrap());
    let mut trace=std::io::BufWriter::new(std::fs::File::create(&args[6]).unwrap());
    for (frame,row) in input.chunks_exact(16).zip(trajectory.chunks_exact(64)) {
        let values:[f64;8]=std::array::from_fn(|i|f64::from_le_bytes(row[i*8..(i+1)*8].try_into().unwrap()));
        let p=&mut effect.parameters;
        p.center_samples=values[0];p.depth_samples=values[1];p.rate_hz=values[2];p.feedback=values[3];
        p.mix=values[4];p.wet_sign=values[5];p.voices=values[6]as usize;p.dry_delay_samples=values[7]as usize;
        assert!(p.center_samples-p.depth_samples>=17. && p.center_samples+p.depth_samples<rate*0.1);
        assert_eq!(p.voices,initial_voices);
        for i in 0..4 {
            let s=&effect.lfos[i].state;
            let value=if i>=p.voices {0.}else if kind==LfoKind::Sine {
                let position=s.phase*4096.;let index=position as usize;
                effect.lfo_table[index]+(position-index as f64)*(effect.lfo_table[index+1]-effect.lfo_table[index])
            }else{let u=s.phase;let blend=u*u*(3.-2.*u);s.previous_random+blend*(s.next_random-s.previous_random)};
            trace.write_all(&(p.center_samples+p.depth_samples*value).to_le_bytes()).unwrap();
        }
        let x=[f64::from_le_bytes(frame[..8].try_into().unwrap()),f64::from_le_bytes(frame[8..].try_into().unwrap())];
        for y in effect.process_sample(x){output.write_all(&y.to_le_bytes()).unwrap();}
    }
}
fn main(){let args:Vec<_>=std::env::args().collect();assert_eq!(args.len(),8);
    match args[1].as_str(){"nearest"=>run::<0>(&args),"linear"=>run::<1>(&args),"lagrange3"=>run::<2>(&args),
        "lagrange5"=>run::<3>(&args),"sinc16"=>run::<4>(&args),"sinc32"=>run::<5>(&args),"allpass1"=>run::<6>(&args),_=>panic!("method")}}
