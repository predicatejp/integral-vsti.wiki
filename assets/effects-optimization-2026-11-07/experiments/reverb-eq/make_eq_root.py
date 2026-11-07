from pathlib import Path
R=Path(__file__).resolve().parent
for name in ['eq-gain-exp2','eq-gain-pade']:
    s=(R/'variants'/(name+'.rs')).read_text().replace('gain_a','gain_root').replace('10^(dB/40)','10^(dB/80)')
    if name.endswith('exp2'):
        s=s.replace('LOG2_10 / 40.','LOG2_10 / 80.')
    else:
        s=s.replace('self.state.gain_root[band] = square * square;','self.state.gain_root[band] = square;')
    s=s.replace('let a = self.state.gain_root[band];','let root = self.state.gain_root[band];\n        let a = root * root;').replace('g /= a.sqrt();','g /= root;').replace('g *= a.sqrt();','g *= root;')
    (R/'variants'/(name+'-root.rs')).write_text(s)
