fn main(){
 use std::io::Write;let args:Vec<_>=std::env::args().collect();let out=std::path::Path::new(&args[1]);let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 let _mode=float_mode::FloatMode::flush_subnormals();
 for kind in 0..8 {
  let mut s=synth::Synthesizer::new();s.set_sample_rate(rate as f64);let mut plain=BASE;
  for(i,v)in[(0,0.),(23,0.),(26,0.),(8,32.),(6,1.),(7,0.),(12,1.),(1,10000.),(2,0.),(3,0.),(4,1.),(5,0.),(14,0.),(15,0.),(16,0.),(17,1.),(18,0.),(19,0.),(9,2.),(10,0.),(11,10.),(13,12.),(22,12.),(25,12.),(28,12.),(24,0.),(27,0.),(29,0.),(30,0.),(31,1.),(32,0.),(33,100.)]{plain[i]=v;}
  if kind<2{plain[1]=0.;plain[9]=0.;plain[22]=if kind==0{-18.}else{-30.};plain[25]=plain[22];plain[28]=plain[22];plain[32]=if kind==0{0.}else{12.};}
  let mut p=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));s.set_parameters(p);
  for id in 0..32{s.note_on(Note{id,channel:0,pitch:69},0.,if kind>=2&&id==31{0.00001}else{1.});}
  let name=["coherent-low","coherent-gain12","highdry-mix-step","highdry-gain-step","stereo-clipper","late-dry","adjacent-mix","adjacent-gain"][kind];
  let mut file=std::io::BufWriter::new(std::fs::File::create(out.join(format!("{name}-{rate}.f64"))).unwrap());
  let threshold=parameters::to_normalized(32,20.*4.0_f64.log10());
  for n in 0..rate*seconds {
   let mix=[1.,1.0_f64.next_down(),0.5,0.01,0.];
   match kind{
    2=>p[33]=mix[n/31%5],
    3=>{p[33]=mix[n/127%5];p[32]=[0.,threshold.next_down(),threshold,threshold.next_up(),1.][n/13%5];},
    4=>{p[33]=mix[n/43%5];p[21]=[0.,0.5,1.][n/17%3];p[31]=parameters::to_normalized(31,(n/71%3)as f64);},
    5=>p[33]=if n<rate*10+rate/2{1.}else{0.5},
    6=>p[33]=mix[n%2],
    7=>{p[33]=mix[n/131%2];p[32]=if n%2==0{threshold.next_down()}else{threshold.next_up()};},
    _=>{}
   }s.set_parameters(p);for x in s.generate_sample(){file.write_all(&x.to_le_bytes()).unwrap();}
  }
 }
}
