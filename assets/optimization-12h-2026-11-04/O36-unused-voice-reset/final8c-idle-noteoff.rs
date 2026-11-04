
fn main(){
 let mut synth=synth::Synthesizer::new();let mut p=parameters::sine_preset();p[5]=parameters::to_normalized(5,100.);synth.set_parameters(p);synth.set_sample_rate(48000.);
 synth.stop();for _ in 0..64 {synth.generate_sample();}
 let n=voice::Note{id:1,channel:0,pitch:69};assert!(synth.note_on(n,0.,1.));synth.note_off(n);
 let mut peak=0.0_f64;for _ in 0..64 {for sample in synth.generate_sample(){peak=peak.max(sample.abs());}}
 println!("peak={peak} active={}",synth.active_voice_count());
}
