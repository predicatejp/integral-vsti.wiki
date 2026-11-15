#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""固定済みround4の全425条件を、起動直後と測定区間の双方で音声照合する。"""
import json
import os
import subprocess
import tempfile
import numpy as np
from prepare_round4 import ROOT, ROUND, PLAN_SHA256, digest, verify, write_json


def rms(values):
    scale = float(np.max(np.abs(values)))
    return scale * float(np.sqrt(np.mean((values / scale) ** 2))) if scale else 0.0


def metric(reference, current):
    assert reference.shape == current.shape and reference.size > 0
    assert np.isfinite(reference).all() and np.isfinite(current).all()
    error = current - reference
    assert np.isfinite(error).all()
    ref, err = rms(reference), rms(error)
    maximum = float(np.max(np.abs(error)))
    ref_maximum = float(np.max(np.abs(reference)))
    db = None
    if maximum and ref_maximum:
        # 正規化してから二乗し、極小値のRMS underflowで誤差を0扱いしない。
        log_err = np.log10(maximum) + 0.5 * np.log10(np.mean((error / maximum) ** 2))
        log_ref = np.log10(ref_maximum) + 0.5 * np.log10(np.mean((reference / ref_maximum) ** 2))
        db = float(20 * (log_err - log_ref))
    assert maximum == 0.0 or (ref_maximum > 0.0 and db <= -80.0), (ref, err, db, maximum)
    return {'reference_rms': ref, 'error_rms': err, 'relative_rms_db': db,
            'max_absolute_error': maximum,
            'bit_identical': bool(np.array_equal(reference.view(np.uint64), current.view(np.uint64)))}


def main():
    plan, _ = verify()
    prepared_sha = digest(ROUND / 'prepared.json')
    destination = ROUND / 'audio-audit.json'
    registration = ROUND / 'audio-audit-registration.json'
    assert not destination.exists() and not registration.exists(), 'existing audit; do not overwrite'
    results = []
    # 一時波形は正常終了・例外のどちらでも削除する。
    with tempfile.TemporaryDirectory(prefix='audio-audit-', dir=ROUND) as temporary:
        from pathlib import Path
        raw = Path(temporary) / 'audio.f64'
        for index, case in enumerate(plan['cases']):
            waves, hashes = [], {}
            for side in ('before', 'after'):
                spec = case[side]
                args = [str(arg).replace('{burn}', '10') for arg in spec['args']]
                subprocess.run([str(ROOT / spec['binary']), *args], cwd=ROOT,
                               env=os.environ | {'RAW_OUTPUT': str(raw)}, check=True,
                               stdout=subprocess.DEVNULL)
                assert raw.exists() and raw.stat().st_size % 16 == 0, case['name']
                waves.append(np.fromfile(raw, dtype='<f8'))
                hashes[side] = digest(raw)
                raw.unlink()
            rate = int(case['name'].split('/')[2])
            frames = waves[0].size // 2
            assert frames == rate * 6, (case['name'], frames)
            assert waves[1].shape == waves[0].shape
            values = {'startup_and_measurement': metric(*waves),
                      'measurement': metric(waves[0][rate * 4:], waves[1][rate * 4:])}
            if '/off/' in case['name'] or case['name'].endswith('/off'):
                assert values['startup_and_measurement']['bit_identical'], (case['name'], 'bypass')
            results.append({'case': case['name'], 'sample_rate': rate, 'frames': frames,
                            'wave_sha256': hashes, **values})
            if (index + 1) % 25 == 0:
                print('round4 audio audit', index + 1, '/', len(plan['cases']), flush=True)
    verify()
    assert digest(ROUND / 'prepared.json') == prepared_sha
    write_json(destination, results)
    write_json(registration, {'prepared_sha256': prepared_sha, 'plan_sha256': PLAN_SHA256,
                             'cases': len(results), 'audio_audit_sha256': digest(destination),
                             'relative_rms_limit_db': -80, 'bypass_bit_identical': True,
                             'verified_before_and_after': True})
    print('round4 audio audit PASS', len(results), flush=True)


if __name__ == '__main__':
    main()
