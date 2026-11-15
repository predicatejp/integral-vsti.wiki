from pathlib import Path
p=Path(__file__).resolve().parent
root=p.parents[2]
source=(root/'round1/source/phaser/src/phaser.rs').read_text()
old='''        let t = (frequency * s.radians_per_hz).tan();
        [(t - 1.0) / (t + 1.0), 2.0 * t.sqrt() / (t + 1.0)]'''
new='''        let x = frequency * s.radians_per_hz;
        let x2 = x * x;
        // tan(x)=P/Qの近似を、先に除算せずallpass係数へ正規化する。
        // 有効範囲ではP>=0、Q>0。P*Qは非負で、bの桁落ちを避ける。
        let p = x * (135135.0 - x2 * (17325.0 - x2 * (378.0 - x2)));
        let q = 135135.0 - x2 * (62370.0 - x2 * (3150.0 - 28.0 * x2));
        let inverse = 1.0 / (p + q);
        [(p - q) * inverse, 2.0 * (p * q).sqrt() * inverse]'''
assert old in source
rational=source.replace(old,new)
(p/'phaser-rational.rs').write_text(rational)
(p/'phaser-rational-inline-set.rs').write_text(rational.replace('    pub fn set_parameters(', '    #[inline]\n    pub fn set_parameters('))
(p/'phaser-rational-noinline-coefficients.rs').write_text(rational.replace('    fn coefficients(', '    #[inline(never)]\n    fn coefficients('))

# tan自体の近似を変えず、bの除算だけをaから置き換える独立案。
dependent = source.replace(old, """        let t = (frequency * s.radians_per_hz).tan();
        let a = (t - 1.0) / (t + 1.0);
        [a, (1.0 - a) * t.sqrt()]""")
(p/'phaser-dependent-b.rs').write_text(dependent)
