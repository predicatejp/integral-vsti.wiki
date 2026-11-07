#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""round4の固定候補を準備し、音声監査・正式計測の入出力を照合する。"""
from pathlib import Path
import argparse
import hashlib
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parent.parent
ROUND = ROOT / 'round4'
PLAN_SHA256 = 'd785a4da3ca7331827ac1957126c2cbd9ee1f372a7ea65daa6f8f733bb775472'
EFFECTS = ('delay', 'reverb', 'chorus', 'flanger', 'phaser', 'eq', 'compressor', 'limiter')
SCRIPTS = ('prepare_round4.py', 'audio_audit_round4.py', 'standard_effects.py', 'build.py', 'unit.py', 'paired.py')


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for data in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(data)
    return h.hexdigest()


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + '\n')


def git(repo, *args):
    return subprocess.check_output(['git', '-C', str(repo), *args]).decode().strip()


def clean(repo):
    if git(repo, 'status', '--porcelain', '--untracked-files=all'):
        raise RuntimeError(f'dirty source: {repo.relative_to(ROOT)}')


def plan():
    path = ROUND / 'plan.json'
    assert digest(path) == PLAN_SHA256, 'fixed round4 plan changed'
    value = json.loads(path.read_text())
    assert (len(value['cases']), value['blocks'], value['burn_in_ms'],
            value['cooldown_seconds'], value['seed']) == (425, 16, 100, 5, 2026110726)
    assert len({case['name'] for case in value['cases']}) == 425
    return value


def original_inputs(value):
    recorded = json.loads((ROOT / 'round1/formal/environment.json').read_text())['binary_sha256']
    result = {}
    for case in value['cases']:
        binary = case['before']['binary']
        assert binary in recorded, ('unregistered baseline', binary)
        assert digest(ROOT / binary) == recorded[binary], ('baseline changed', binary)
        result[binary] = recorded[binary]
    metadata = json.loads((ROOT / 'round1/unit-input.json').read_text())
    path = 'round1/unit-input.f64'
    assert metadata['path'] == path and digest(ROOT / path) == metadata['sha256']
    assert (ROOT / path).stat().st_size == metadata['bytes']
    result[path] = metadata['sha256']
    # 演奏内容・burn-inの生成器も初回の凍結版と同一にする。
    for fx in EFFECTS:
        standard = json.loads((ROOT / f'round1/standard-after/standard-{fx}.json').read_text())
        unit = json.loads((ROOT / f'round1/unit-after/unit-{fx}.json').read_text())
        for name, expected in [('standard_effects.py', standard['generator_sha256']),
                               ('build.py', standard['settings_source_sha256']),
                               ('unit.py', unit['generator_sha256'])]:
            assert digest(ROOT / 'harness' / name) == expected, ('registered generator changed', name)
    return result


def tracked_hashes(repo):
    paths = subprocess.check_output(['git', '-C', str(repo), 'ls-files', '-z']).split(b'\0')
    return {str((repo / os.fsdecode(path)).relative_to(ROOT)): digest(repo / os.fsdecode(path))
            for path in paths if path}


def verify(require_audio=False):
    value = plan()
    registration = ROUND / 'prepared.json'
    record = json.loads(registration.read_text())
    assert record['plan_sha256'] == PLAN_SHA256
    assert original_inputs(value) == record['original_inputs_sha256']
    assert json.loads((ROUND / 'heads.json').read_text()) == record['heads']
    for effect, head in record['heads'].items():
        repo = ROUND / 'source' / effect
        clean(repo)
        assert git(repo, 'rev-parse', 'HEAD') == head, ('snapshot HEAD changed', effect)
        assert git(repo, 'rev-parse', 'HEAD^{tree}') == record['trees'][effect]
    for path, expected in record['file_sha256'].items():
        assert digest(ROOT / path) == expected, ('prepared file changed', path)
    if require_audio:
        audit = json.loads((ROUND / 'audio-audit-registration.json').read_text())
        assert audit['prepared_sha256'] == digest(registration)
        assert audit['plan_sha256'] == PLAN_SHA256 and audit['cases'] == 425
        assert audit['audio_audit_sha256'] == digest(ROUND / 'audio-audit.json')
        cases = json.loads((ROUND / 'audio-audit.json').read_text())
        assert [item['case'] for item in cases] == [item['name'] for item in value['cases']]
    return value, record


def prepare():
    value = plan()
    inputs = original_inputs(value)
    for effect in EFFECTS:
        clean(ROOT / 'after' / effect)
    for name in ('source', 'standard-after', 'focused-after', 'unit-after', 'prepared.json', 'heads.json'):
        assert not (ROUND / name).exists(), ('existing preparation; do not overwrite', name)
    heads = {fx: git(ROOT / 'after' / fx, 'rev-parse', 'HEAD') for fx in EFFECTS}
    scripts = {f'harness/{name}': digest(ROOT / 'harness' / name) for name in SCRIPTS}
    (ROUND / 'source').mkdir()
    for fx, head in heads.items():
        repo = ROUND / 'source' / fx
        subprocess.run(['git', 'clone', '--shared', '--no-checkout', str(ROOT / 'after' / fx), str(repo)], check=True)
        subprocess.run(['git', '-C', str(repo), 'checkout', '--detach', head], check=True)
        clean(repo)
    write_json(ROUND / 'heads.json', heads)
    trees = {fx: git(ROUND / 'source' / fx, 'rev-parse', 'HEAD^{tree}') for fx in EFFECTS}
    for fx in EFFECTS:
        previous = json.loads((ROOT / f'round1/standard-after/standard-{fx}.json').read_text())
        assert digest(ROUND / 'source' / fx / 'benchmarks/standard.rs') == previous['original_standard_sha256'], ('registered performance harness changed', fx)
    files = dict(scripts)
    for fx in EFFECTS:
        files.update(tracked_hashes(ROUND / 'source' / fx))
    # unit.pyはfocused版のモジュール宣言を再利用するため、8種類とも生成する。
    commands = [[sys.executable, str(ROOT / 'harness/build.py'), '--root', str(ROUND / 'source'),
                 '--out', str(ROUND / 'focused-after'), *EFFECTS]]
    for fx in EFFECTS:
        commands += [
            [sys.executable, str(ROOT / 'harness/standard_effects.py'), '--repo', str(ROUND / 'source' / fx),
             '--out', str(ROUND / 'standard-after'), '--effect', fx],
            [sys.executable, str(ROOT / 'harness/unit.py'), '--full-dir', str(ROUND / 'focused-after'),
             '--out', str(ROUND / 'unit-after'), '--effect', fx],
        ]
    with (ROUND / 'prepare.log').open('x') as log:
        for command in commands:
            print('prepare', Path(command[1]).name, command[-1], flush=True)
            subprocess.run(command, cwd=ROOT, check=True, stdout=log, stderr=subprocess.STDOUT)
    for folder in ('focused-after', 'standard-after', 'unit-after'):
        for path in sorted((ROUND / folder).iterdir()):
            assert path.is_file()
            files[str(path.relative_to(ROOT))] = digest(path)
    for case in value['cases']:
        control = case['name'].split('/')[1] in value.get('unchanged_controls', [])
        assert case['after']['binary'] in files or (control and case['before'] == case['after'] and case['after']['binary'] in inputs), ('missing candidate binary', case['name'])
    # ビルド中の編集も確定前に検出する。
    for path, expected in files.items():
        assert digest(ROOT / path) == expected, ('changed during preparation', path)
    for fx, head in heads.items():
        clean(ROOT / 'after' / fx)
        assert git(ROOT / 'after' / fx, 'rev-parse', 'HEAD') == head, ('candidate advanced', fx)
    assert original_inputs(plan()) == inputs
    write_json(ROUND / 'prepared.json', {
        'plan_sha256': PLAN_SHA256, 'heads': heads, 'trees': trees,
        'original_inputs_sha256': inputs, 'file_sha256': files,
        'rustc': subprocess.check_output(['rustc', '-Vv'], text=True),
        'snapshot_policy': 'detached measurement snapshots; verify HEAD, tree, clean state and file SHA before and after each audit or measurement',
    })
    verify()
    print('round4 preparation verified', flush=True)


def measure():
    verify(require_audio=True)
    output = ROUND / 'formal-pending'
    final = ROUND / 'formal'
    assert not output.exists() and not final.exists(), 'existing measurement; do not overwrite'
    prepared_sha = digest(ROUND / 'prepared.json')
    audit_sha = digest(ROUND / 'audio-audit-registration.json')
    subprocess.run([sys.executable, str(ROOT / 'harness/paired.py'),
                    str(ROUND / 'plan.json'), str(output)], cwd=ROOT, check=True)
    verify(require_audio=True)
    assert digest(ROUND / 'prepared.json') == prepared_sha
    assert digest(ROUND / 'audio-audit-registration.json') == audit_sha
    measured = json.loads((output / 'plan.json').read_text())
    measured.pop('orders')
    assert measured == plan()
    recorded = json.loads((output / 'environment.json').read_text())['binary_sha256']
    assert all(digest(ROOT / path) == sha for path, sha in recorded.items())
    write_json(output / 'source-verification.json', {
        'prepared_sha256': prepared_sha, 'audio_audit_registration_sha256': audit_sha,
        'plan_sha256': PLAN_SHA256, 'verified_before_and_after': True,
    })
    output.rename(final)
    print('round4 formal measurement verified', flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--verify-only', action='store_true')
    mode.add_argument('--measure', action='store_true')
    args = parser.parse_args()
    if args.verify_only:
        verify()
        print('round4 snapshot verified')
    elif args.measure:
        measure()
    else:
        prepare()


if __name__ == '__main__':
    main()
