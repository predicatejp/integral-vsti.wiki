#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/compressor.rs"] mod before;
#[path="<experiment>/effects-c23-compressor-linux-log2/src/compressor.rs"] mod after;
#[path="<experiment>/snapshots/c23-delay-feedback/src/float_mode.rs"] mod float_mode;
fn main() {
    let _mode = float_mode::FloatMode::flush_subnormals();
    let threshold_db = std::hint::black_box(0.00006_f64) * 60.0 - 60.0;
    let p = before::CompressorParameters {threshold_db, ratio:4., attack_ms:0., release_ms:0., knee_db:1e-200, makeup_db:0., mix:1.};
    let q = after::CompressorParameters {threshold_db, ratio:4., attack_ms:0., release_ms:0., knee_db:1e-200, makeup_db:0., mix:1.};
    let mut a = before::Compressor::new(p); let mut b = after::Compressor::new(q);
    let mut peak = 0_f64; let mut energy = 0_f64; let mut peak32 = 0_f64; let mut energy32 = 0_f64;
    println!("sample,input,before,after,error,error_f32");
    for n in 0..128 {
        let input = if (16..112).contains(&n) {std::hint::black_box(1.00041455121935557e-3)} else {0.};
        let x = a.process_sample([input;2])[0]; let y = b.process_sample([input;2])[0];
        let error = y-x; let error32 = f64::from(y as f32)-f64::from(x as f32);
        peak=peak.max(error.abs());energy+=error*error;peak32=peak32.max(error32.abs());energy32+=error32*error32;
        println!("{n},{input:.17e},{x:.17e},{y:.17e},{error:.17e},{error32:.17e}");
    }
    eprintln!("frames=128 peak_f64={peak:.17e} rms_f64={:.17e} peak_f32={peak32:.17e} rms_f32={:.17e}",(energy/128.).sqrt(),(energy32/128.).sqrt());
}
