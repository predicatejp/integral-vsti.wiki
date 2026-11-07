from pathlib import Path
import json
p=Path(__file__).resolve().parent
s=(p/'variants/phaser_base.rs').read_text()
s=s.replace('if self.state.remaining == 0 {\n            self.state.target', 'if self.state.remaining == 0 {\n            self.state.coefficient = self.state.target;\n            self.state.target')
s=s.replace('''s.coefficient = if s.remaining == 0 {
            s.target
        } else {
            std::array::from_fn(|i| s.coefficient[i] + s.step[i])
        };''','''s.coefficient = std::array::from_fn(|i| s.coefficient[i] + s.step[i]);''')
(p/'variants/phaser_boundary.rs').write_text(s)
(p/'variants-boundary.json').write_text(json.dumps({'phaser':['base','boundary']},indent=2)+'\n')
r=(p/'run_math.py').read_text().replace('variants-math','variants-boundary').replace('math-','boundary-').replace('harness-math','harness-boundary').replace('20261107083','20261107084')
(p/'run_boundary.py').write_text(r)
