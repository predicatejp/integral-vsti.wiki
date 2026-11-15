from pathlib import Path
r=Path(__file__).resolve().parent
s=(r/'compressor/baseline.rs').read_text()
s=s.replace('    reduction_db: f64,','    reduction_db: f32,').replace('    coefficients: [f64; 2],','    coefficients: [f32; 2],').replace('    makeup_gain: f64,','    makeup_gain: f32,').replace('    lower_gain: f64,','    lower_gain: f32,')
s=s.replace('makeup_gain: 10.0_f64.powf(parameters.makeup_db / 20.0),','makeup_gain: 10.0_f64.powf(parameters.makeup_db / 20.0) as f32,').replace('.powf((parameters.threshold_db - parameters.knee_db * 0.5) / 20.0),','.powf((parameters.threshold_db - parameters.knee_db * 0.5) / 20.0) as f32,')
s=s.replace('self.state.makeup_gain = 10.0_f64.powf(parameters.makeup_db / 20.0);','self.state.makeup_gain = 10.0_f64.powf(parameters.makeup_db / 20.0) as f32;').replace('10.0_f64.powf((parameters.threshold_db - parameters.knee_db * 0.5) / 20.0);','10.0_f64.powf((parameters.threshold_db - parameters.knee_db * 0.5) / 20.0) as f32;')
s=s.replace('let peak = input[0].abs().max(input[1].abs());','let peak = input[0].abs().max(input[1].abs()) as f32;')
s=s.replace(' - p.threshold_db;',' - p.threshold_db as f32;').replace('p.knee_db * 0.5','p.knee_db as f32 * 0.5').replace('2.0 * p.knee_db','2.0 * p.knee_db as f32').replace('1.0 / p.ratio','1.0 / p.ratio as f32').replace('10.0_f64.powf(-self.state.reduction_db','10.0_f32.powf(-self.state.reduction_db').replace('(1.0 - p.mix) + gain * p.mix','(1.0 - p.mix as f32) + gain * p.mix as f32').replace('sample * mixed_gain','sample * f64::from(mixed_gain)')
s=s.replace('fn coefficient(ms: f64, sample_rate: f64) -> f64','fn coefficient(ms: f64, sample_rate: f64) -> f32').replace('(-1000.0 / (ms * sample_rate)).exp()','(-1000.0_f32 / (ms as f32 * sample_rate as f32)).exp()')
(r/'compressor/f32_state.rs').write_text(s)
# f32 sum/envelopeだけを置き換え、入出力と遅延音声はf64に保つ。
s=(r/'limiter/baseline.rs').read_text().replace('    envelope: f64,','    envelope: f32,').replace('    mean: [f64; WINDOW],','    mean: [f32; WINDOW],').replace('    sum: f64,','    sum: f32,')
s=s.replace('        let maximum = self.state.peaks[self.state.head];','        let maximum = self.state.peaks[self.state.head] as f32;').replace('self.state.release * (self.state.envelope - maximum)','self.state.release as f32 * (self.state.envelope - maximum)').replace('let envelope = self.state.sum / WINDOW as f64;','let envelope = f64::from(self.state.sum) / WINDOW as f64;')
(r/'limiter/f32_mean.rs').write_text(s)
# 主要な入出力関数だけf32にする対照。時間平滑化状態はf64のまま。
s=(r/'compressor/exp2_all.rs').read_text().replace('20.0 * peak.log10()','20.0 * if peak <= f32::MAX as f64 { f64::from((peak as f32).log10()) } else { peak.log10() }')
s=s.replace('(-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()','{ let exponent = -self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0); if exponent >= -126.0 { f64::from((exponent as f32).exp2()) } else { exponent.exp2() } }')
(r/'compressor/f32_transcendentals.rs').write_text(s)
