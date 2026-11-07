from pathlib import Path
R = Path(__file__).resolve().parent
base = (R / 'variants/reverb-ring-f64.rs').read_text()

def save(name, value):
    (R / 'variants' / (name + '.rs')).write_text(value)

# lengthsはprepareで262144以下となる。読出し添字だけusizeへ零拡張する。
s = base.replace('lengths: [usize; 8]', 'lengths: [u32; 8]')
s = s.replace('.clamp(1, self.state.ring.len());', '.clamp(1, self.state.ring.len()) as u32;')
s = s.replace('let length = self.state.lengths[i];', 'let length = self.state.lengths[i] as usize;')
s = s.replace('let x = scale * length as f64 / 16.;', 'let x = scale * f64::from(length) / 16.;')
save('reverb-ring-length32', s)

old = '''            let x = scale * length as f64 / 16.;
            let x2 = x * x;
            let even = 120. + 12. * x2;
            let odd = x * (60. + x2);
            let q = (even + odd) / (even - odd);
            let q2 = q * q;
            let q4 = q2 * q2;
            let q8 = q4 * q4;
            *gain = q8 * q8;'''
assert old in base
new = '''            // xは[-11.28/16, 0]。奇数次Taylorはexp(x)以下で、各項の組は正。
            let x = scale * length as f64 / 16.;
            let x2 = x * x;
            let x4 = x2 * x2;
            let q = (1. + x) + x2 * (0.5 + x / 6.) + x4 * (1. / 24. + x / 120.);
            let q2 = q * q;
            let q4 = q2 * q2;
            let q8 = q4 * q4;
            *gain = q8 * q8;'''
save('reverb-ring-taylor5', base.replace(old, new))
new = '''            // xは[-11.28/32, 0]。Taylor4はこの範囲で0より大きく1以下。
            let x = scale * length as f64 / 32.;
            let x2 = x * x;
            let q = (1. + x) + x2 * (0.5 + x / 6.) + x2 * x2 / 24.;
            let q2 = q * q;
            let q4 = q2 * q2;
            let q8 = q4 * q4;
            let q16 = q8 * q8;
            *gain = q16 * q16;'''
save('reverb-ring-taylor4', base.replace(old, new))
s = base.replace('let x = scale * length as f64 / 16.;', 'let x = scale * length as f64 / 4.;').replace('            let q8 = q4 * q4;\n            *gain = q8 * q8;', '            *gain = q4;')
save('reverb-ring-decay4', s)
