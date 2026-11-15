from pathlib import Path
R=Path(__file__).resolve().parent
for name in ['reverb-pade-cache','reverb-ring-f64','reverb-ring-f32']:
    s=(R/'variants'/(name+'.rs')).read_text()
    old='''        self.state.damping =
            1. - (-TAU * self.state.parameters.damping_hz / self.state.sample_rate).exp();'''
    if name.endswith('f32'):
        old='''        self.state.damping =
            (1. - (-TAU * self.state.parameters.damping_hz / self.state.sample_rate).exp()) as f32;'''
    assert old in s,name
    val='(1. - square4 * square4) as f32' if name.endswith('f32') else '1. - square4 * square4'
    new=f'''        let x = -TAU * self.state.parameters.damping_hz / (8. * self.state.sample_rate);
        let x2 = x * x;
        let even = 120. + 12. * x2;
        let odd = x * (60. + x2);
        let ratio = (even + odd) / (even - odd);
        let square2 = ratio * ratio;
        let square4 = square2 * square2;
        self.state.damping = {val};'''
    (R/'variants'/(name+'-damping.rs')).write_text(s.replace(old,new))
