
fn main(){
 println!("state_size={}",synth::review_state_size());
 for resized in [false,true] {for advance in 0..6 {
 let mut s=synth::Synthesizer::new();let mut p=parameters::sine_preset();p[5]=parameters::to_normalized(5,100.);p[8]=parameters::to_normalized(8,if resized{2.}else{1.});s.set_parameters(p);s.set_sample_rate(48000.);
 if resized {p[8]=parameters::to_normalized(8,1.);s.set_parameters(p);for _ in 0..8{s.generate_sample();}p[8]=parameters::to_normalized(8,2.);s.set_parameters(p);s.note_on(voice::Note{id:1,channel:0,pitch:60},0.,0.);}else{s.stop();}
 match advance {0|1=>{},2=>{s.generate_sample();},3=>{for _ in 0..64{s.generate_sample();}},4|5=>{s.set_sample_rate(f64::NAN);for _ in 0..64{s.generate_sample();}s.set_sample_rate(48000.);if advance==5{s.generate_sample();}},_=>unreachable!()}
 let n=voice::Note{id:2,channel:0,pitch:69};s.note_on(n,0.,1.);s.note_off(n);let mut peak=0.0_f64;for _ in 0..64{for v in s.generate_sample(){peak=peak.max(v.abs());}}
 println!("resized={resized} advance={advance} peak={peak} active={}",s.active_voice_count());
 }}
}
