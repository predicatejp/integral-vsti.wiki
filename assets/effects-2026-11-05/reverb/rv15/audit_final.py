#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Independently reproduce the final RV15 documentation overlay archive."""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys
import tarfile
import tempfile

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / 'reverb/results/rv15'
archive = DATA / 'reproduction.tar.gz'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def extract(archive, destination, prefix):
    seen = set()
    with tarfile.open(archive) as package:
        for member in package.getmembers():
            name = Path(member.name)
            assert member.isfile() and not name.is_absolute() and '..' not in name.parts
            assert name.parts[0] == prefix and member.name not in seen
            seen.add(member.name)
            target = destination / name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(package.extractfile(member).read())
    base = destination / prefix
    records = json.loads((base / 'source-sha256.json').read_text())
    for name, expected in records.items():
        path = (base / name).resolve()
        assert path.is_relative_to(base.resolve()) and digest(path) == expected, name
    return base, len(records)


with tempfile.TemporaryDirectory(prefix='rv15-final-independent-') as temporary:
    base, count = extract(archive, Path(temporary), 'rv15')
    data = base / 'reverb/results/rv15'
    code = base / 'reverb/parametric_matrix'
    frozen = json.loads((code / 'manifest.json').read_text())
    for name, expected in frozen['sources'].items():
        assert digest(base / name) == expected, name
    measured_manifest = (code / 'manifest.json').read_bytes()
    execution = []
    env = os.environ.copy()
    env.update(OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1')

    def run(command):
        result = subprocess.run(command, cwd=base, env=env, capture_output=True, text=True)
        execution.append({'command': ['python3' if p == sys.executable else p for p in command],
                          'exit_code': result.returncode,
                          'stdout': result.stdout.replace(str(base), '<extracted>'),
                          'stderr': result.stderr.replace(str(base), '<extracted>')})
        assert result.returncode == 0, result.stderr
        print(command[-1], 'passed', flush=True)

    run(['sh', 'reverb/parametric_matrix/build.sh'])
    run([sys.executable, 'reverb/parametric_matrix/analyze.py'])
    rebuilt = digest(code / 'effects')
    assert rebuilt == frozen['binary']['sha256']
    (code / 'manifest.json').write_bytes(measured_manifest)
    run([sys.executable, 'reverb/parametric_matrix/report_final.py'])
    metrics = ['validation.json', 'conditions.json', 'metrics.json']
    for name in metrics:
        assert json.loads((data / name).read_text()) == json.loads((DATA / name).read_text()), name
    with np.load(data / 'curves.npz') as actual, np.load(DATA / 'curves.npz') as expected:
        assert set(actual.files) == set(expected.files)
        for key in actual.files:
            a, b = actual[key], expected[key]
            assert a.dtype == b.dtype and a.shape == b.shape and a.tobytes() == b.tobytes(), key
        array_count = len(actual.files)
    figures = []
    for path in (DATA / 'figures').glob('*.png'):
        assert digest(data / 'figures' / path.name) == digest(path), path.name
        figures.append({'file': path.name, 'sha256': digest(path)})
    title = 'Effects-Reverb-RV15-2026-11-05.md'
    assert (base / 'reverb/manuscripts' / title).read_bytes() == (ROOT / 'reverb/manuscripts' / title).read_bytes()
    assert digest(data / 'performance.json') == digest(DATA / 'performance.json')
    report = {'family': 'rv15', 'status': 'passed', 'archive_sha256': digest(archive),
              'source_members_verified': count, 'commands': execution,
              'metric_json_equal': metrics,
              'arrays': [{'file': 'curves.npz', 'arrays': array_count, 'dtype_shape_bytes_identical': True}],
              'figures_byte_identical': figures, 'manuscript_byte_identical': True,
              'rebuilt_binary_sha256': rebuilt, 'saved_measured_manifest_restored': True,
              'measured_source_hashes_unchanged': frozen['sources'],
              'performance_sha256': digest(DATA / 'performance.json'),
              'scope': 'Original measured sources, plan, binary and raw performance remain unchanged. '
                       'Final documentation overlay clarifies within-method block partition equivalence. '
                       'Safe extraction, all member SHA checks, new build, acoustic validation, '
                       'saved-result figures and final manuscript were independently reproduced.'}
(DATA / 'full-archive-audit.json').write_text(json.dumps(report, indent=2, allow_nan=False) + '\n')
print('RV15 final archive audit passed')
