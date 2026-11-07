from pathlib import Path
R=Path(__file__).resolve().parent
s=(R/'variants/eq-pade-scale.rs').read_text()
old='self.state.gain_a[band] = 10_f64.powf(p.gains_db[band] / 40.);'
assert old in s
(R/'variants/eq-gain-exp2.rs').write_text(s.replace(old,'self.state.gain_a[band] = (p.gains_db[band] * (std::f64::consts::LOG2_10 / 40.)).exp2();'))
new='''let x = p.gains_db[band] * (std::f64::consts::LN_10 / 160.);
            let x2 = x * x;
            let even = 120. + 12. * x2;
            let odd = x * (60. + x2);
            let ratio = (even + odd) / (even - odd);
            let square = ratio * ratio;
            self.state.gain_a[band] = square * square;'''
(R/'variants/eq-gain-pade.rs').write_text(s.replace(old,new))
