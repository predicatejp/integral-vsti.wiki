"""Compile temporary probes, preserving each candidate's private coefficient code."""
import fcntl
import json
import subprocess
from pathlib import Path

p = Path(__file__).resolve().parent
guard = (p / "cpu.lock").open("a")
fcntl.flock(guard, fcntl.LOCK_EX)
probe = p / "coefficient-probes"
probe.mkdir(exist_ok=True)
names = ["base", "rational", "dependent_b"]
append = '''
impl Phaser {
    pub fn inspect(fs:f64, center:f64, depth:f64, sine:f64)->[f64;2] {
        let mut p=Self::new(PhaserParameters {enabled:true,center_hz:center,
            depth_cents:depth,rate_hz:0.5,feedback:0.0,mix:0.5});
        assert!(p.prepare(fs)); p.state.lfo[0]=sine; p.coefficients()
    }
}
'''
for name in names:
    source = (p / "variants" / f"phaser_{name}.rs").read_text()
    (probe / f"{name}.rs").write_text(source + append)
source = '#![allow(dead_code)]\n' + ''.join(
    f'#[path="{name}.rs"] mod {name};\n' for name in names)
source += '''
fn main() {
 let rates=[44100.0,48000.0,96000.0,192000.0,384000.0,1e6,1e9,1e12,
     1e18,1e30,1e100,1e200,f64::MAX];
 for candidate in ["rational","dependent_b"] {
  let mut worst_error=0.0_f64; let mut worst_norm=0.0_f64;
  let mut minimum_b=f64::INFINITY;let mut count=0; let mut all_finite=true;
  for fs in rates {
   for center_index in 0..=78 {let center=100.0+50.0*center_index as f64;
    for depth in [0.0,1200.0,2400.0] {
     for phase_index in 0..=100 {let sine=phase_index as f64*0.02-1.0;
      let reference=base::Phaser::inspect(fs,center,depth,sine);
      let result=if candidate=="rational" {rational::Phaser::inspect(fs,center,depth,sine)}
          else {dependent_b::Phaser::inspect(fs,center,depth,sine)};
      worst_error=worst_error.max((result[0]-reference[0]).abs()).max((result[1]-reference[1]).abs());
      worst_norm=worst_norm.max((result[0]*result[0]+result[1]*result[1]-1.0).abs());
      minimum_b=minimum_b.min(result[1]);
      all_finite &= result.into_iter().all(f64::is_finite); count+=1;
     }
    }
   }
  }
  println!("{} {} {} {} {} {}",candidate,count,worst_error,worst_norm,minimum_b,all_finite);
 }
}
'''
(probe / "main.rs").write_text(source)
subprocess.run(["rustc", "--edition=2024", "-C", "opt-level=3", "-C", "codegen-units=1",
                str(probe / "main.rs"), "-o", str(probe / "probe")], check=True)
text = subprocess.check_output([str(probe / "probe")], text=True)
result = []
for row in text.splitlines():
    name, count, error, norm, b, finite = row.split()
    result.append(dict(variant=name, count=int(count), max_absolute_coefficient_error=float(error),
                       max_absolute_norm_squared_error=float(norm), minimum_b=float(b),
                       all_finite=finite == "true"))
(p / "coefficient-domain.json").write_text(json.dumps({
    "rates": [44100,48000,96000,192000,384000,1e6,1e9,1e12,1e18,1e30,1e100,1e200,"f64::MAX"],
    "center_grid": "100..4000 Hz, 50 Hz step", "depths": [0,1200,2400],
    "lfo_grid": "-1..1, 0.02 step", "float_mode": "default process IEEE mode",
    "results": result,
}, indent=2) + "\n")
print(json.dumps(result, indent=2), flush=True)

tests = []
for name in ["base", "rational", "rational_inline_set", "rational_noinline_coefficients", "dependent_b"]:
    binary = p / f"test-{name}"
    subprocess.run(["rustc", "--edition=2024", "--test", "-C", "opt-level=3",
                    str(p / "variants" / f"phaser_{name}.rs"), "-o", str(binary)], check=True)
    completed = subprocess.run([str(binary)], check=True, capture_output=True, text=True)
    tests.append({"variant": name, "stdout": completed.stdout, "exit_code": completed.returncode})
(p / "unit-tests.json").write_text(json.dumps(tests, indent=2) + "\n")
print("unit tests: 5 variants passed", flush=True)
