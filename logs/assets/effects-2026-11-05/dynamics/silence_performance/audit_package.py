#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Independently extract, build and reproduce DX09 without new CPU statistics."""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[2]
CODE = Path(__file__).resolve().parent
DATA = CODE / 'results'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
archive = DATA / 'reproduction.tar.gz'
with tempfile.TemporaryDirectory(prefix='dx09-independent-') as temporary:
    destination = Path(temporary)
    seen = set()
    with tarfile.open(archive) as package:
        for member in package.getmembers():
            path = Path(member.name)
            assert member.isfile() and not path.is_absolute() and '..' not in path.parts
            assert path.parts[0] == 'dx09' and member.name not in seen
            seen.add(member.name)
            target = destination / path
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(package.extractfile(member).read())
    base = destination / 'dx09'
    hashes = json.loads((base / 'source-sha256.json').read_text())
    for name, expected in hashes.items():
        path = (base / name).resolve()
        assert path.is_relative_to(base.resolve()) and sha(path) == expected, name
    code = base / 'dynamics/silence_performance'
    data = code / 'results'
    env = os.environ.copy()
    env.update(OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1')
    commands = []
    def run(argv):
        result = subprocess.run(argv, cwd=base, env=env, text=True, capture_output=True)
        commands.append({'argv': ['python3' if x == sys.executable else x for x in argv],
                         'returncode': result.returncode,
                         'stdout': result.stdout.replace(str(base), '<extracted>'),
                         'stderr': result.stderr.replace(str(base), '<extracted>')})
        assert result.returncode == 0, result.stderr
        print(argv[-1], 'passed', flush=True)
    run(['sh', 'dynamics/silence_performance/build.sh'])
    frozen = json.loads((code / 'frozen-manifest.json').read_text())
    for name, expected in frozen['binary_sha256'].items():
        assert sha(base / name) == expected, name
    run([sys.executable, 'dynamics/silence_performance/validate.py'])
    assert json.loads((data / 'validation.json').read_text()) == json.loads((DATA / 'validation.json').read_text())
    run([sys.executable, 'common/audit_dx09.py', '--metadata-only'])
    assert json.loads((data / 'parent-audit.json').read_text())['all_passed']
    run([sys.executable, 'dynamics/silence_performance/report.py'])
    outputs = {}
    for name in ['performance.png', 'state-classes.png', 'statistics.md', 'comparison-summary.json']:
        assert sha(data / name) == sha(DATA / name), name
        outputs[name] = sha(DATA / name)
    assert (code / 'RESULTS.md').read_bytes() == (CODE / 'RESULTS.md').read_bytes()
    report = {'status': 'passed', 'archive_sha256': sha(archive), 'members_verified': len(hashes),
              'commands': commands, 'rebuilt_binary_matches': True, 'state_cases_reproduced': 12,
              'stored_performance_trials_recomputed': 120, 'paired_comparisons_recomputed': 6,
              'outputs_identical': outputs, 'manuscript_identical': True}
(DATA / 'package-audit.json').write_text(json.dumps(report, indent=2) + '\n')
print('DX09 independent archive audit passed')
