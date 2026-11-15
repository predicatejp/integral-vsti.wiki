"""Small state-free Reverb alternatives after the first candidate."""
from pathlib import Path
R=Path(__file__).resolve().parent
base=(R/'variants/reverb-ring-f64.rs').read_text()
old='''        for (i, value) in delayed.iter_mut().enumerate() {
            let length = self.state.lengths[i];
            *value = if length <= self.state.valid {
                self.state.ring[self.state.cursor.wrapping_sub(length) & mask][i]
            } else { 0. };
        }'''
new='''        // lengthsは昇順なので末尾まで充填済みなら8本とも有効。
        if self.state.valid >= self.state.lengths[7] {
            for (i, value) in delayed.iter_mut().enumerate() {
                *value = self.state.ring[self.state.cursor.wrapping_sub(self.state.lengths[i]) & mask][i];
            }
        } else {
            for (i, value) in delayed.iter_mut().enumerate() {
                let length = self.state.lengths[i];
                *value = if length <= self.state.valid {
                    self.state.ring[self.state.cursor.wrapping_sub(length) & mask][i]
                } else { 0. };
            }
        }'''
assert old in base
(R/'variants/reverb-ring-filled.rs').write_text(base.replace(old,new))
old='''            let x = scale * length as f64 / 16.;
            let x2 = x * x;
            let even = 120. + 12. * x2;
            let odd = x * (60. + x2);
            let q = (even + odd) / (even - odd);
            let q2 = q * q;
            let q4 = q2 * q2;
            let q8 = q4 * q4;
            *gain = q8 * q8;'''
assert old in base
for divisor in [8,16]:
    ending='q8' if divisor==8 else 'q8 * q8'
    new=f'''            // Padé[2/2]。x<=0では分子・分母が正で分子<=分母。
            let x = scale * length as f64 / {divisor}.;
            let even = 12. + x * x;
            let odd = 6. * x;
            let q = (even + odd) / (even - odd);
            let q2 = q * q;
            let q4 = q2 * q2;
            let q8 = q4 * q4;
            *gain = {ending};'''
    (R/f'variants/reverb-ring-pade22-{divisor}.rs').write_text(base.replace(old,new))
old='let reflected = feedback.iter().sum::<f64>() * 0.25;'
new='''let reflected = (((feedback[0] + feedback[1]) + (feedback[2] + feedback[3]))
            + ((feedback[4] + feedback[5]) + (feedback[6] + feedback[7]))) * 0.25;'''
assert old in base
(R/'variants/reverb-ring-balanced.rs').write_text(base.replace(old,new))
