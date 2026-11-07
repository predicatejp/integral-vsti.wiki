from pathlib import Path
import hashlib,json
here=Path(__file__).resolve().parent;root=here.parents[2]
p=root/'round1/source/compressor/src/compressor.rs';source=p.read_text()
needle='        self.state.reduction_db = target + coefficient * (self.state.reduction_db - target);\n'
assert source.count(needle)==1
replacement=needle+'        if peak == 0.0 {\n            return input;\n        }\n'
(here/'compressor.rs').write_text(source.replace(needle,replacement,1))
(here/'reference.rs').write_text(source)
(here/'prepared.json').write_text(json.dumps({'reference':str(p.relative_to(root)),'reference_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'candidate_sha256':hashlib.sha256((here/'compressor.rs').read_bytes()).hexdigest(),'change':'after reduction history update, return the original signed-zero input when stereo peak is zero'},indent=2)+'\n')
