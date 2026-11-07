from pathlib import Path
r=Path(__file__).resolve().parent
s=(r.parents[1]/'after/compressor/src/compressor.rs').read_text()
(r/'compressor/initial_adopted.rs').write_text(s)
s=s.replace('    lower_gain: f64,','    lower_gain: f64,\n    slope: f64,').replace('                reduction_db: 0.0,','                reduction_db: 0.0,\n                slope: 1.0 - 1.0 / parameters.ratio,').replace('        if parameters.enabled != old.enabled {','        if parameters.ratio != old.ratio {\n            self.state.slope = 1.0 - 1.0 / parameters.ratio;\n        }\n        if parameters.enabled != old.enabled {').replace('curve * (1.0 - 1.0 / p.ratio)','curve * self.state.slope')
(r/'compressor/initial_slope.rs').write_text(s)
s=(r/'compressor/initial_adopted.rs').read_text().replace('peak.ln()', 'if peak <= f32::MAX as f64 { f64::from((peak as f32).ln()) } else { peak.ln() }').replace('(-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()', '{ let exponent = -self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0); if exponent >= -126.0 { f64::from((exponent as f32).exp2()) } else { exponent.exp2() } }')
(r/'compressor/initial_f32_ln.rs').write_text(s)
