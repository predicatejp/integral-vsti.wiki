#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Extract into a fresh directory and compare regenerated metrics, arrays and plots."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile
import numpy as np

HERE = Path(__file__).resolve().parent
OUT = HERE/'results'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    manifest = json.loads((OUT/'reproduction-manifest.json').read_text())
    assert digest(OUT/'reproduction.tar.gz') == manifest['archive_sha256']
    with tempfile.TemporaryDirectory(prefix='rv16-audit-') as directory:
        root = Path(directory)
        with tarfile.open(OUT/'reproduction.tar.gz') as archive:
            for entry in archive.getmembers():
                assert entry.isfile() and not Path(entry.name).is_absolute()
                assert '..' not in Path(entry.name).parts
            archive.extractall(root)
        for name, record in manifest['members'].items():
            assert digest(root/name) == record['sha256'], name
        recreated = root/'reverb/ir_transition'
        for script in ('analyze.py', 'report.py'):
            subprocess.run([sys.executable, script], cwd=recreated, check=True,
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        assert json.loads((OUT/'metrics.json').read_text()) == json.loads(
            (recreated/'results/metrics.json').read_text())
        with np.load(OUT/'waveforms.npz') as expected, np.load(recreated/'results/waveforms.npz') as actual:
            assert expected.files == actual.files
            for name in expected.files:
                assert np.array_equal(expected[name].view(np.uint64), actual[name].view(np.uint64)), name
            array_count = len(expected.files)
        identical_figures = {}
        for name in ('impulse-transition.png', 'transition-error-summary.png'):
            identical_figures[name] = digest(OUT/name) == digest(recreated/'results'/name)
            assert identical_figures[name], name
        page = 'Effects-Reverb-RV16-2026-11-05.md'
        assert digest(HERE/page) == digest(recreated/page)
    report = dict(archive_sha256=manifest['archive_sha256'], verified_files=len(manifest['members']),
                  metrics_identical=True, bit_identical_arrays=array_count,
                  figures_byte_identical=identical_figures, page_byte_identical=True)
    (OUT/'reproduction-audit.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report))


if __name__ == '__main__':
    main()
