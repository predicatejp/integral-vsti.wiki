
fn main() {
    use std::io::Write;
    let args: Vec<_> = std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);
    let rate:usize=args[2].parse().unwrap();
    let seconds:usize=args[3].parse().unwrap();
    let block:usize=args[4].parse().unwrap();
    for case in cases() {
        let sc=scenario(&case,rate,block,rate*seconds);
        let mut playback=Playback::new(&sc,rate);
        let mut output=vec![[0.0;2];rate*seconds];
        playback.generate_samples(&sc,block,&mut output);
        let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("{}-{}.f64",case.name,rate))).unwrap());
        for sample in output.iter().flatten(){file.write_all(&sample.to_le_bytes()).unwrap();}
    }
}
