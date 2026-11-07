from pathlib import Path
r=Path(__file__).resolve().parent
s=(r/'compressor/exp2.rs').read_text()
s=s.replace('10.0_f64.powf(parameters.makeup_db / 20.0)','(parameters.makeup_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()').replace('10.0_f64\n                    .powf((parameters.threshold_db - parameters.knee_db * 0.5) / 20.0)','((parameters.threshold_db - parameters.knee_db * 0.5) * (std::f64::consts::LOG2_10 / 20.0)).exp2()').replace('10.0_f64.powf((parameters.threshold_db - parameters.knee_db * 0.5) / 20.0)','((parameters.threshold_db - parameters.knee_db * 0.5) * (std::f64::consts::LOG2_10 / 20.0)).exp2()')
(r/'compressor/exp2_gain_all.rs').write_text(s)
(r/'compressor/exp2_all.rs').write_text(s.replace('(-1000.0 / (ms * sample_rate)).exp()','(-1000.0 * std::f64::consts::LOG2_E / (ms * sample_rate)).exp2()'))
for variant in ['queue_mask','queue_wrap_scaled']:
 s=(r/'limiter'/f'{variant}.rs').read_text().replace('indices: [u64; QUEUE]','indices: [u8; QUEUE]').replace('    frame: u64,','    frame: u8,').replace('> LATENCY as u64','> LATENCY as u8')
 (r/'limiter'/f'{variant}_u8.rs').write_text(s)
for variant in ['baseline','queue_wrap_scaled','queue_wrap_scaled_u8']:
 s=(r/'limiter'/f'{variant}.rs').read_text().replace('10.0_f64.powf(parameters.ceiling_db / 20.0)','(parameters.ceiling_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()').replace('10.0_f64.powf(parameters.input_gain_db / 20.0)','(parameters.input_gain_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()')
 (r/'limiter'/f'{variant}_exp2gain.rs').write_text(s)
 (r/'limiter'/f'{variant}_exp2all.rs').write_text(s.replace('(-1000.0 / (ms * rate)).exp()','(-1000.0 * std::f64::consts::LOG2_E / (ms * rate)).exp2()'))
