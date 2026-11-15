fn emit(s:&mut synth::Synthesizer,n:usize,series:bool,w:&mut impl std::io::Write,frames:&mut u64){
 let mut samples=[[0.;2];180];if series{s.generate_samples(&mut samples[..n]);}else{for x in &mut samples[..n]{*x=s.generate_sample();}}
 for x in samples[..n].iter().flatten(){assert!(x.is_finite());w.write_all(&x.to_bits().to_le_bytes()).unwrap();}
 for x in s.review_snapshot(){w.write_all(&x.to_le_bytes()).unwrap();}*frames+=n as u64;
}
fn main(){
 use std::io::Write;let _mode=float_mode::FloatMode::flush_subnormals();
 let path=std::env::args().nth(1).unwrap();let mut w=std::io::BufWriter::new(std::fs::File::create(path).unwrap());let mut frames=0;let mut scenarios=0;
 for a in 0..3 {for b in 0..3 {for c in 0..3 {for delay in 0..=70 {for stop in [false,true] {for series in [false,true] {
 let mut s=synth::Synthesizer::new();let mut p=parameters::sine_preset();for(i,x)in[(8,4.),(9,2.),(10,1200.),(11,2.),(31,a as f64),(32,18.),(33,63.)]{p[i]=parameters::to_normalized(i,x);}s.set_sample_rate(48000.);s.set_parameters(p);emit(&mut s,0,series,&mut w,&mut frames);
 for(id,pitch)in[48,60,64,67].into_iter().enumerate(){s.note_on(Note{id:id as i32,channel:0,pitch},0.,0.8);}emit(&mut s,96,series,&mut w,&mut frames);
 p[31]=parameters::to_normalized(31,b as f64);s.set_parameters(p);emit(&mut s,delay,series,&mut w,&mut frames);
 if stop{s.stop();emit(&mut s,0,series,&mut w,&mut frames);}p[31]=parameters::to_normalized(31,c as f64);p[32]=parameters::to_normalized(32,(delay%49)as f64);p[33]=(delay%101)as f64/100.;s.set_parameters(p);
 if stop{s.note_on(Note{id:88,channel:0,pitch:72},0.,0.7);}for n in [0,1,2,30,1,1,1,31,1,1,1,64]{emit(&mut s,n,series,&mut w,&mut frames);}s.stop();emit(&mut s,3,series,&mut w,&mut frames);scenarios+=1;
 }}}}}}w.flush().unwrap();println!("scenarios={scenarios} frames={frames} state_bytes={} align={}",std::mem::size_of::<synth::SynthesizerState>(),std::mem::align_of::<synth::SynthesizerState>());
}
