"""Explicit reciprocal constants avoid the non-power-of-two divisions in Taylor."""
from pathlib import Path
import stage2_prepare as prepare
R = Path(__file__).resolve().parent
prepare.OUT = R / 'stage4'
for degree in [4, 5]:
    source = (R / f'variants/reverb-ring-taylor{degree}.rs').read_text()
    source = source.replace('x / 6.', 'x * (1. / 6.)')
    source = source.replace('x / 120.', 'x * (1. / 120.)')
    source = source.replace('x2 * x2 / 24.', 'x2 * x2 * (1. / 24.)')
    name = f'reverb-ring-taylor{degree}-recip'
    (R / 'variants' / (name + '.rs')).write_text(source)
    prepare.build(name, 'reverb-ring-f64', 'performance')
    prepare.build(name, 'reverb-reference', 'accuracy')
