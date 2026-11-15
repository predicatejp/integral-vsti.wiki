"""Coefficient-domain checks; run only outside the common quiet window."""
from pathlib import Path
import json
import numpy as np

R = Path(__file__).resolve().parent
x = np.linspace(-11.28, 0, 1000001)
truth = np.exp(x)
results = {}
for name, divisor, degree in [('taylor5', 16, 5), ('taylor4', 32, 4)]:
    u = x / divisor
    u2 = u * u
    if degree == 5:
        q = (1 + u) + u2 * (.5 + u / 6) + u2 * u2 * (1 / 24 + u / 120)
    else:
        q = (1 + u) + u2 * (.5 + u / 6) + u2 * u2 / 24
    gain = q.copy()
    for _ in range(divisor.bit_length() - 1):
        gain *= gain
    error = np.abs(gain - truth)
    results[name] = dict(points=len(x), exponent_range=[float(x[0]), float(x[-1])],
                         min_q=float(q.min()), max_q=float(q.max()), min_gain=float(gain.min()),
                         max_gain=float(gain.max()), finite=bool(np.isfinite(gain).all()),
                         max_absolute_error=float(error.max()),
                         exponent_at_max_absolute_error=float(x[error.argmax()]),
                         max_relative_error=float((error / truth).max()))
u = x / 4
u2 = u * u
q = ((120 + 12 * u2) + u * (60 + u2)) / ((120 + 12 * u2) - u * (60 + u2))
gain = q * q
gain *= gain
error = np.abs(gain - truth)
results['pade4'] = dict(points=len(x), min_q=float(q.min()), max_q=float(q.max()),
                       min_gain=float(gain.min()), max_gain=float(gain.max()),
                       max_absolute_error=float(error.max()),
                       exponent_at_max_absolute_error=float(x[error.argmax()]),
                       max_relative_error=float((error / truth).max()))
# This covers the maximum angle; larger accepted sample rates only lower it.
angles = np.linspace(0, np.pi * 20000 / 44100, 1000001)
y = angles * angles
p = angles * (135135 - y * (17325 - y * (378 - y)))
q = 135135 - y * (62370 - y * (3150 - 28 * y))
domains = []
for gain_db in [-18., 0., 18.]:
    a = 10 ** (gain_db / 40)
    for band in range(3):
        pp = p * (np.sqrt(a) if band == 2 else 1)
        qq = q * (np.sqrt(a) if band == 0 else 1)
        for mid_q in [.1, 10.]:
            k = 1 / (mid_q * a) if band == 1 else np.sqrt(2)
            d = pp * pp + qq * qq + k * pp * qq
            domains.append(dict(band=band, gain_db=gain_db, mid_q=mid_q,
                                min_denominator=float(d.min()), max_denominator=float(d.max()),
                                finite=bool(np.isfinite(d).all()), positive=bool((d > 0).all())))
results['eq_normalization'] = dict(points=len(angles), min_p=float(p.min()),
                                   min_q=float(q.min()), domains=domains)
(R / 'stage2' / 'coefficient-domain.json').write_text(json.dumps(results, indent=2))
print(json.dumps(results, indent=2))
