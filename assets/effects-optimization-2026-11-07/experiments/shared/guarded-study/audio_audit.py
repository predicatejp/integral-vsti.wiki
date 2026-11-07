#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""264条件とFX/Master同時変更を検査。性能値は採用せず、音声rawは検査後に削除する。"""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import tempfile
import numpy as np

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def metric(reference, current):
    assert reference.shape == current.shape and reference.shape == (48000 * 6, 2)
    assert np.isfinite(reference).all() and np.isfinite(current).all()
    def one(a, b):
        error = b - a
        ref = float(np.sqrt(np.mean(a * a)))
        rms = float(np.sqrt(np.mean(error * error)))
        maximum = float(np.max(np.abs(error)))
        exact = bool(np.array_equal(a.view(np.uint64), b.view(np.uint64)))
        assert maximum == 0 if ref == 0 else rms / ref <= 1e-4
        return {'reference_rms': ref, 'error_rms': rms,
                'relative_rms_db': float(20 * np.log10(rms / ref)) if ref and rms else None,
                'max_absolute_error': maximum, 'bit_identical': exact}
    return {'startup_and_measurement': one(reference, current),
            'measurement': one(reference[96000:], current[96000:])}


def main():
    cases = json.loads((HERE / 'plan.json').read_text())['cases']
    diagnostic = json.loads((HERE / 'audio-only-plan.json').read_text())
    assert len(cases) == 66 and len(diagnostic) == 16
    build = json.loads((HERE / 'build-manifest.json').read_text())
    for path, digest in (build['binary_sha256'] | build['reference_binary_sha256']).items():
        assert hashlib.sha256((ROOT / path).read_bytes()).hexdigest() == digest
    results = []
    with tempfile.TemporaryDirectory(prefix='audio-check-', dir=HERE) as temporary:
        for index, case in enumerate(cases + diagnostic):
            waves, hashes = [], {}
            for side in ['before', 'after']:
                raw = Path(temporary) / f'{side}.f64'
                spec = case[side]
                env = os.environ | case.get('environment', {}) | {'RAW_OUTPUT': str(raw)}
                args = [str(x).replace('{burn}', '10') for x in spec['args']]
                subprocess.run(['taskset', '-c', '22', str(ROOT / spec['binary']), *args],
                               cwd=ROOT, env=env, check=True, stdout=subprocess.DEVNULL)
                assert raw.stat().st_size == 48000 * 6 * 16
                hashes[side] = hashlib.sha256(raw.read_bytes()).hexdigest()
                waves.append(np.fromfile(raw, dtype='<f8').reshape(-1, 2))
                raw.unlink()
            result = {'name': case['name'], 'wave_sha256': hashes, **metric(*waves)}
            if '/off/' in case['name']:
                assert result['startup_and_measurement']['bit_identical'], case['name']
            if case.get('mode') == 'master-toggle':
                off = (np.arange(48000 * 6) // 12000) % 2 == 1
                exact = bool(np.array_equal(waves[0][off].view(np.uint64), waves[1][off].view(np.uint64)))
                assert exact, (case['name'], 'Off interval')
                result['off_interval_bit_identical'] = exact
                result['off_frames'] = int(np.sum(off))
            results.append(result)
            if (index + 1) % 20 == 0:
                print('audio', index + 1, '/', len(cases) + len(diagnostic), flush=True)
    (HERE / 'audio-audit.json').write_text(json.dumps(results, indent=2) + '\n')
    (HERE / 'audio-complete.json').write_text(json.dumps({
        'performance_comparisons': len(cases), 'additional_audio_pairs': len(diagnostic),
        'plan_sha256': hashlib.sha256((HERE / 'plan.json').read_bytes()).hexdigest(),
        'audio_sha256': hashlib.sha256((HERE / 'audio-audit.json').read_bytes()).hexdigest(),
        'all_passed': True}, indent=2) + '\n')
    print('audio PASS', len(results))


if __name__ == '__main__':
    main()
