from pathlib import Path
import json
p=Path(__file__).resolve().parent
s=(p/'variants/chorus_base.rs').read_text()
s=s.replace('''        if parameters == self.state.parameters {
            return;
        }
''','')
(p/'variants/chorus_no_equal.rs').write_text(s)
(p/'variants-simple.json').write_text(json.dumps({'chorus':['base','no_equal']},indent=2)+'\n')
r=(p/'run_math.py').read_text().replace('variants-math','variants-simple').replace('math-','simple-').replace('harness-math','harness-simple').replace('20261107083','20261107087')
(p/'run_simple.py').write_text(r)
