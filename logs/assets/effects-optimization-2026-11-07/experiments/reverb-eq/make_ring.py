from pathlib import Path
import hashlib,json
R=Path(__file__).resolve().parent
for precision in ['f64','f32']:
    name='reverb-pade-projection'+('-f32' if precision=='f32' else '')
    s=(R/'variants'/(name+'.rs')).read_text()
    start=s.index('    /// 最大Sizeの領域')
    end=s.index('    /// 帰還LPFの履歴',start)
    s=s[:start]+f'''    /// 8列を共通の2の冪リングに保持する。
    ring: Vec<[{precision}; 8]>,
    /// 各列の遅延サンプル数。
    lengths: [usize; 8],
    /// 次の書込みフレームとリセット後の有効履歴長。
    cursor: usize,
    valid: usize,
'''+s[end:]
    s=s.replace('lines: std::array::from_fn(|_| Vec::new()),','ring: Vec::new(),').replace('cursors: [0; 8],','cursor: 0,').replace('warmup: [1; 8],','valid: 0,')
    start=s.index('        let mut lines = ');end=s.index('        self.state.sample_rate = sample_rate;',start)
    s=s[:start]+'''        let maximum = (LENGTHS[7] as f64 * sample_rate / 48000. * 2.).ceil();
        if maximum > Self::MAX_LINE_SAMPLES as f64 {
            return false;
        }
        let capacity = (maximum as usize).next_power_of_two();
        let mut ring = Vec::new();
        if ring.try_reserve_exact(capacity).is_err() {
            return false;
        }
        ring.resize(capacity, [0.; 8]);
        self.state.ring = ring;
'''+s[end:]
    s=s.replace('self.state.lines[i].len()', 'self.state.ring.len()')
    s=s.replace('self.state.cursors = [0; 8];\n        self.state.warmup = self.state.lengths;','self.state.cursor = 0;\n        self.state.valid = 0;')
    start=s.index('        let mut delayed = ');end=s.index('        let mut feedback = ',start)
    s=s[:start]+'''        let mask = self.state.ring.len() - 1;
        let mut delayed = [0.; 8];
        for (i, value) in delayed.iter_mut().enumerate() {
            let length = self.state.lengths[i];
            *value = if length <= self.state.valid {
                self.state.ring[self.state.cursor.wrapping_sub(length) & mask][i]
            } else { 0. };
        }
'''+s[end:]
    start=s.index('        for (i, value) in feedback.into_iter().enumerate() {');end=s.index('        let mix = ',start)
    injection='injection[i & 1]' if precision=='f32' else '(input[0] + INPUT_RIGHT[i] * input[1]) * SCALE'
    s=s[:start]+f'''        for (i, value) in feedback.into_iter().enumerate() {{
            self.state.ring[self.state.cursor][i] = {injection} + value - reflected;
        }}
        self.state.cursor = (self.state.cursor + 1) & mask;
        self.state.valid = (self.state.valid + 1).min(self.state.ring.len());
'''+s[end:]
    s=s.replace('reverb.state.lines.each_ref().map(|v| v.as_ptr())','reverb.state.ring.as_ptr()')
    s=s.replace('''reverb
            .state
            .lines
            .iter()
            .map(|line| line.len() * std::mem::size_of::<f64>())
            .sum::<usize>()''',f'''reverb.state.ring.len() * std::mem::size_of::<[{precision}; 8]>()''')
    (R/'variants'/('reverb-ring-'+precision+'.rs')).write_text(s)
(R/'ring-variants.json').write_text(json.dumps({p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted((R/'variants').glob('reverb-ring-*.rs'))},indent=2))
