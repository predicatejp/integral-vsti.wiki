#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Independently extract DX08, verify all files, rebuild tests and regenerate figures/report."""
from pathlib import Path
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[2]
ARCHIVE = ROOT / 'dynamics/reproduction/maximum-methods-reproduction.tar.gz'
OUT = ROOT / 'dynamics/reproduction/maximum-methods-extraction.json'


def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    with tempfile.TemporaryDirectory(prefix='dx08-extraction-') as name:
        target = Path(name)
        with tarfile.open(ARCHIVE) as tar:
            for member in tar.getmembers():
                path = Path(member.name)
                assert not path.is_absolute() and '..' not in path.parts
                assert member.isfile()
            tar.extractall(target)
        manifest = json.loads((target / 'manifest.json').read_text())
        for row in manifest['files']:
            path = target / row['path']
            assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256']
        prefix = ['rustc', '--edition=2024', '-C', 'opt-level=3']
        source = 'dynamics/maximum_methods/main.rs'
        binary = 'dynamics/maximum_methods/dynamics-bench'
        subprocess.run([*prefix, '-C', 'panic=abort', '-C', 'codegen-units=16', source, '-o', binary], cwd=target, check=True, capture_output=True)
        tests = 'dynamics/maximum_methods/tests'
        subprocess.run([*prefix, '--test', source, '-o', tests], cwd=target, check=True, capture_output=True)
        test_log = subprocess.check_output([str(target / tests), '--test-threads=1'], cwd=target, text=True)
        assert '8 passed; 0 failed' in test_log
        original_performance = target / 'dynamics/results/DX08-performance.json'
        temporary_performance = target / 'dynamics/results/DX08-reanalyzed-performance.json'
        shutil.copyfile(original_performance, temporary_performance)
        subprocess.run([sys.executable, 'common/run_blocks.py',
                        'dynamics/maximum_methods/performance-plan.json',
                        'dynamics/results/DX08-reanalyzed-performance.json', '--analyze-only'],
                       cwd=target, check=True, capture_output=True)
        assert json.loads(original_performance.read_text())['analysis'] == json.loads(temporary_performance.read_text())['analysis']
        temporary_performance.unlink()
        preserved = {path: sha(target / path) for path in (
            'dynamics/manuscripts/limiter/MaximumMethods.md',
            'dynamics/results/maximum-methods/primary-performance.png',
            'dynamics/results/maximum-methods/callback-performance.png',
            'dynamics/results/maximum-methods/callback-prefix.png',
            'dynamics/results/maximum-methods/callback-summary.json',
            'dynamics/results/maximum-methods/comparison-summary.json',
            'dynamics/results/maximum-methods/statistics.md',
            'dynamics/results/maximum-methods/performance-audit.json')}
        environment = dict(os.environ, MPLCONFIGDIR=str(target / '.mplconfig'))
        subprocess.run([sys.executable, 'dynamics/maximum_methods/report.py'], cwd=target, env=environment, check=True, capture_output=True)
        for path, expected in preserved.items(): assert sha(target / path) == expected, path
        original_audio = json.loads((target / 'dynamics/results/maximum-methods/audio-validation.json').read_text())
        original_operations = json.loads((target / 'dynamics/results/maximum-methods/operations.json').read_text())
        import numpy as np
        original_arrays = {key: value.copy() for key, value in np.load(target / 'dynamics/results/maximum-methods/audio.npz').items()}
        subprocess.run([sys.executable, 'dynamics/maximum_methods/analyze_audio.py'], cwd=target, env=environment, check=True, capture_output=True)
        fresh_audio = json.loads((target / 'dynamics/results/maximum-methods/audio-validation.json').read_text())
        assert fresh_audio['cases'] == original_audio['cases']
        assert json.loads((target / 'dynamics/results/maximum-methods/operations.json').read_text()) == original_operations
        with np.load(target / 'dynamics/results/maximum-methods/audio.npz') as fresh:
            assert set(fresh.files) == set(original_arrays)
            for key, value in original_arrays.items(): assert np.array_equal(fresh[key].view(np.uint64), value.view(np.uint64))
        result = {'status': 'PASS', 'archive_sha256': sha(ARCHIVE), 'files_verified': len(manifest['files']),
                  'tests_passed': 8, 'test_log': test_log, 'regenerated_report_files_equal': list(preserved),
                  'audio_arrays_to_bits_equal': len(original_arrays), 'operation_cases_equal': len(original_operations['cases']),
                  'paired_statistics_recomputed_equal': 12,
                  'original_binary_sha256': original_audio['binary_sha256'],
                  'extracted_build_sha256': sha(target / binary),
                  'cpu_timing_repeated': False}
    OUT.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result))


if __name__ == '__main__': main()
