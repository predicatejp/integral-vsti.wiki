from pathlib import Path
import math,json
r=Path(__file__).resolve().parent
records=[]
for degree in [4,5,6]:
 n=4096
 c=[]
 for j in range(degree+1):
  total=0.
  for k in range(n):
   angle=math.pi*(k+.5)/n;t=math.cos(angle);m=(t+3)/2
   total+=math.log2(m)/(m-1)*math.cos(j*angle)
  c.append(total/n*(1 if j==0 else 2))
 # Chebyshev -> ordinary powers of t
 polys=[[1.],[0.,1.]]
 for j in range(2,degree+1):
  p=[0.]*(j+1)
  for i,v in enumerate(polys[-1]):p[i+1]+=2*v
  for i,v in enumerate(polys[-2]):p[i]-=v
  polys.append(p)
 coeff=[0.]*(degree+1)
 for factor,p in zip(c,polys):
  for i,v in enumerate(p):coeff[i]+=factor*v
 expression=format(coeff[-1],'.17g')
 for value in reversed(coeff[:-1]):expression=f'({format(value,".17g")} + t * {expression})'
 code='''\n#[inline]\nfn log2_positive_normal(x: f64) -> f64 {\n    let bits = x.to_bits();\n    let exponent = ((bits >> 52) & 0x7ff) as i32 - 1023;\n    let m = f64::from_bits((bits & ((1_u64 << 52) - 1)) | (1023_u64 << 52));\n    let t = m * 2.0 - 3.0;\n    f64::from(exponent) + (m - 1.0) * '''+expression+'''\n}\n'''
 source=(r/'compressor/exp2_gain_all.rs').read_text().replace('20.0 * peak.log10()','(20.0 * std::f64::consts::LOG10_2) * log2_positive_normal(peak)')
 (r/'compressor'/f'exp2_gain_cheb{degree}.rs').write_text(source+code)
 maxerr=0
 for i in range(100001):
  m=1+i/100000;t=2*m-3;p=coeff[-1]
  for v in reversed(coeff[:-1]):p=v+t*p
  maxerr=max(maxerr,abs((m-1)*p-math.log2(m)))
 records.append({'degree':degree,'coefficients':coeff,'max_log2_error_m1_2':maxerr,'grid_points':100001})
(r/'log-polynomial-coefficients.json').write_text(json.dumps(records,indent=2)+'\n')
for variant in ['baseline','queue_wrap_scaled']:
 s=(r/'limiter'/f'{variant}.rs').read_text().replace('    release: f64,','    release: f64,\n    cached_envelope: f64,\n    cached_gain: f64,').replace('                release: coefficient(parameters.release_ms, sample_rate),','                release: coefficient(parameters.release_ms, sample_rate),\n                cached_envelope: f64::NAN,\n                cached_gain: 1.0,').replace('        if parameters.ceiling_db != old.ceiling_db {','        if parameters.ceiling_db != old.ceiling_db {\n            self.state.cached_envelope = f64::NAN;').replace('        self.state.sum = 0.0;','        self.state.sum = 0.0;\n        self.state.cached_envelope = f64::NAN;\n        self.state.cached_gain = 1.0;').replace('            self.state.ceiling / envelope','            if envelope != self.state.cached_envelope {\n                self.state.cached_envelope = envelope;\n                self.state.cached_gain = self.state.ceiling / envelope;\n            }\n            self.state.cached_gain')
 (r/'limiter'/f'{variant}_gaincache.rs').write_text(s)
