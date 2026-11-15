from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent/'variants'
OUT.mkdir(exist_ok=True)
variants={}
for fx in ['chorus','flanger','phaser']:
    s=(ROOT/'before'/fx/'src'/f'{fx}.rs').read_text().split('#[cfg(test)]')[0]
    choices={'base':s,'inline':s.replace('    pub fn process_sample(', '    #[inline]\n    pub fn process_sample(')}
    if fx in ['chorus','flanger']:
        choices['u32']=s.replace('let whole = delay as usize;', 'let whole = (delay as u32) as usize;')
        choices['i32']=s.replace('let whole = delay as usize;', 'let whole = (delay as i32) as usize;')
        if fx=='chorus':
            old='''            let a = if whole < state.valid {
                state.buffer[state.write.wrapping_sub(whole) & mask][ch]
            } else {
                0.0
            };
            let b = if whole + 1 < state.valid {
                state.buffer[state.write.wrapping_sub(whole + 1) & mask][ch]
            } else {
                0.0
            };'''
            new='''            let (a, b) = if whole + 1 < state.valid {
                (state.buffer[state.write.wrapping_sub(whole) & mask][ch],
                 state.buffer[state.write.wrapping_sub(whole + 1) & mask][ch])
            } else {
                (if whole < state.valid {state.buffer[state.write.wrapping_sub(whole) & mask][ch]} else {0.0}, 0.0)
            };'''
        else:
            old='''        let a = if whole < s.valid {
            s.buffer[s.write.wrapping_sub(whole) & mask]
        } else {
            [0.0; 2]
        };
        let b = if whole + 1 < s.valid {
            s.buffer[s.write.wrapping_sub(whole + 1) & mask]
        } else {
            [0.0; 2]
        };'''
            new='''        let (a,b) = if whole + 1 < s.valid {
            (s.buffer[s.write.wrapping_sub(whole) & mask], s.buffer[s.write.wrapping_sub(whole + 1) & mask])
        } else {
            (if whole < s.valid {s.buffer[s.write.wrapping_sub(whole) & mask]} else {[0.0;2]}, [0.0;2])
        };'''
            # At Fs>=44100, minimum delay is 0.05ms > 2 samples. Neither read uses the current slot.
            choices['single_write']=s.replace('        s.buffer[s.write] = input;\n','')
        assert old in s
        choices['pair_guard']=s.replace(old,new)
    if fx=='phaser':
        choices['reciprocal']=s.replace('[(t - 1.0) / (t + 1.0), 2.0 * t.sqrt() / (t + 1.0)]','let inverse = 1.0 / (t + 1.0);\n        [(t - 1.0) * inverse, 2.0 * t.sqrt() * inverse]')
        choices['scalar_stereo']=s.replace('''            for ch in 0..2 {
                let x = wet[ch];
                wet[ch] = a * x + b * memory[ch];
                memory[ch] = b * x - a * memory[ch];
            }''','''            let left = wet[0];
            let right = wet[1];
            wet = [a * left + b * memory[0], a * right + b * memory[1]];
            *memory = [b * left - a * memory[0], b * right - a * memory[1]];''')
    old=('let h = (std::f64::consts::PI * p.rate_hz * ratio / self.state.sample_rate).sin();' if fx=='chorus'
         else 'let h = (std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate).sin();')
    assert old in s
    expression=old[len('let h = ('):-len(').sin();')]
    choices['lfo_cubic']=s.replace(old,f'let angle = {expression};\n        let h = angle * (1.0 - angle * angle / 6.0);')
    for key,value in choices.items():
        path=OUT/f'{fx}_{key}.rs';path.write_text(value)
    variants[fx]=list(choices)
import json
(OUT.parent/'variants.json').write_text(json.dumps(variants,indent=2)+'\n')
print(json.dumps(variants))
