from pathlib import Path
R = Path(__file__).resolve().parent
source = (R / 'variants/eq-gain-exp2.rs').read_text()
source = source.replace('/// Frequencyとsample rateだけに依存するプリワープ。\n    prewarp: [f64; 3],', '/// Frequencyとsample rateだけに依存するプリワープの分子・分母。\n    prewarp: [[f64; 2]; 3],')
source = source.replace('prewarp: [0.; 3],', 'prewarp: [[0.; 2]; 3],')
old = '''            self.state.prewarp[band] = x * (135135. - x2 * (17325. - x2 * (378. - x2)))
                / (135135. - x2 * (62370. - x2 * (3150. - 28. * x2)));'''
new = '''            self.state.prewarp[band] = [
                x * (135135. - x2 * (17325. - x2 * (378. - x2))),
                135135. - x2 * (62370. - x2 * (3150. - 28. * x2)),
            ];'''
assert old in source
source = source.replace(old, new)
source = source.replace('let mut g = self.state.prewarp[band];', 'let [mut numerator, mut denominator] = self.state.prewarp[band];')
source = source.replace('g /= a.sqrt();', 'denominator *= a.sqrt();').replace('g *= a.sqrt();', 'numerator *= a.sqrt();')
old = '''        let a1 = 1. / (1. + g * (g + k));
        self.state.coefficients[band] = [a1, g * a1, g * g * a1, m0, m1, m2];'''
new = '''        // g=P/Qを先に除算せず、[a1,a2,a3]=[Q²,PQ,P²]/(Q²+P²+kPQ)とする。
        // 有効設定ではP>=0,Q>0,k>0かつ有限で、正規化の分母も正。
        let pp = numerator * numerator;
        let qq = denominator * denominator;
        let pq = numerator * denominator;
        let scale = 1. / (qq + pp + k * pq);
        self.state.coefficients[band] = [qq * scale, pq * scale, pp * scale, m0, m1, m2];'''
assert old in source
source = source.replace(old, new)
(R / 'variants/eq-rational-normalization.rs').write_text(source)
