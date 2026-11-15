from pathlib import Path
import json
p=Path(__file__).resolve().parent
v=p/'variants';v.mkdir(exist_ok=True)
root=p.parents[2]
(v/'phaser_base.rs').write_text((root/'round1/source/phaser/src/phaser.rs').read_text())
choices={'base':None,'rational':'phaser-rational.rs','rational_inline_set':'phaser-rational-inline-set.rs','rational_noinline_coefficients':'phaser-rational-noinline-coefficients.rs','dependent_b':'phaser-dependent-b.rs'}
for name,file in choices.items():
 if file:(v/f'phaser_{name}.rs').write_text((p/file).read_text())
(p/'variants.json').write_text(json.dumps({'phaser':list(choices)},indent=2)+'\n')
body=(p.parent/'harness_body.rs').read_text().replace('100.0*40.0_f64.powf(n)','100.0*(40.0_f64.log2()*n).exp2()')
(p/'harness_body.rs').write_text(body)
(p/'make_harness.py').write_text((p.parent/'make_harness.py').read_text())
r=(p.parent/'run_extra.py').read_text().replace('variants-extra.json','variants.json').replace('extra-','stage2-').replace('harness-extra','harness').replace('20261107082','20261107101')
(p/'run.py').write_text(r)
