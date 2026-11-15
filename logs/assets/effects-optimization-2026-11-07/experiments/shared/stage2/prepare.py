#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""配送候補だけをoverrideする。既定はsource/plan生成、--buildだけがコンパイルする。"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EFFECTS = ['delay', 'reverb', 'chorus', 'flanger', 'phaser', 'eq', 'compressor', 'limiter']
CANDIDATES = ['verified-split', 'compact', 'compact-master', 'compact-slice']
CORE = {'off/saw-chords', 'on/saw-chords', 'on/auto-cutoff', 'on/auto-volume', 'on/auto-phase-mod'}
FLAGS = ['--edition=2024', '-D', 'warnings', '-C', 'opt-level=3', '-C', 'panic=abort', '-C', 'codegen-units=16']


def relative(path):
    return path.relative_to(ROOT).as_posix()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2) + '\n')


def simultaneous_source(source):
    old = 'struct Scenario {'
    assert source.count(old) == 1
    source = source.replace(old, 'struct Scenario {\n    master: Vec<f64>,\n    toggle_period: usize,', 1)
    old = '    let mut plain = BASE;'
    assert source.count(old) == 1
    source = source.replace(old, '''    let mode = std::env::var("SIMULTANEOUS_MASTER").unwrap();
    assert!(mode == "master" || mode == "master-toggle");
    let mut plain = BASE;
    plain[13] = -18.0;''', 1)
    old = '    Scenario {\n        parameters,'
    assert source.count(old) == 1
    source = source.replace(old, '''    let master = (0..length).map(|n| {
        let phase = (n as f64 / rate as f64 / 3.0).fract();
        let triangle = 1.0 - (2.0 * phase - 1.0).abs();
        parameters::to_normalized(13, -18.0 + 18.0 * triangle)
    }).collect();
    Scenario {
        master,
        toggle_period: if mode == "master-toggle" { rate / 4 } else { 0 },
        parameters,''', 1)
    old = '''                        s.parameters[index] = scenario.automation[s.position];
                        s.synth.set_parameters(black_box(s.parameters));'''
    assert source.count(old) == 1
    source = source.replace(old, '''                        s.parameters[index] = scenario.automation[s.position];
                        s.parameters[13] = scenario.master[s.position];
                        if scenario.toggle_period != 0 {
                            let enabled = (s.position / scenario.toggle_period) % 2 == 0;
                            s.parameters[34] = parameters::to_normalized(34, if enabled { 1.0 } else { 0.0 });
                        }
                        s.synth.set_parameters(black_box(s.parameters));''', 1)
    return source


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--build', action='store_true')
    args = parser.parse_args()
    first_plan = json.loads((ROOT / 'round1/plan.json').read_text())
    selected = [c for c in first_plan['cases'] if c['name'].startswith('standard/')
                and c['name'].split('/')[2] == '48000'
                and ('/fx/' in c['name'] or '/'.join(c['name'].split('/')[3:]) in CORE)]
    assert len(selected) == 66
    assert sum('/fx/' in c['name'] for c in selected) == 26
    records, paths = [], []
    for fx in EFFECTS:
        first = ROOT / 'round1/standard-after' / f'standard-{fx}.rs'
        original = first.read_text()
        expected = ROOT / 'round1/source' / fx / 'src/synth.rs'
        pattern = re.compile(r'#\[path = "([^\"]*/synth\.rs)"\]')
        first_synth = expected.read_text()
        method = '    pub fn set_parameters(&mut self, values: [f64; parameters::COUNT]) -> bool {'
        next_method = '    pub fn note_on('
        first_start, first_end = first_synth.index(method), first_synth.index(next_method)
        matches = pattern.findall(original)
        assert matches == [str(expected)], (fx, matches)
        for candidate in ['first', *CANDIDATES]:
            synth = expected if candidate == 'first' else HERE.parent / candidate / fx / 'synth.rs'
            candidate_synth = synth.read_text()
            start, end = candidate_synth.index(method), candidate_synth.index(next_method)
            assert first_synth[:first_start] == candidate_synth[:start], (fx, candidate, 'outside method prefix')
            assert first_synth[first_end:] == candidate_synth[end:], (fx, candidate, 'outside method suffix')
            source = original if candidate == 'first' else pattern.sub(
                lambda _: '#[path = ' + json.dumps(str(synth)) + ']', original, count=1)
            assert pattern.sub('#[path = "SYNTH"]', source) == pattern.sub('#[path = "SYNTH"]', original)
            for kind in (['audio'] if candidate == 'first' else ['performance', 'audio']):
                output = source if kind == 'performance' else simultaneous_source(source)
                directory = HERE / ('binaries' if kind == 'performance' else 'audio-binaries') / candidate
                directory.mkdir(parents=True, exist_ok=True)
                path = directory / f'standard-{fx}.rs'
                path.write_text(output)
                binary = path.with_suffix('')
                paths.append((path, binary))
                records.append({'effect': fx, 'candidate': candidate, 'kind': kind,
                                'original': relative(first), 'original_sha256': sha(first),
                                'synth': relative(synth), 'synth_sha256': sha(synth),
                                'generated': relative(path), 'generated_sha256': sha(path),
                                'binary': relative(binary)})
    cases = []
    for candidate in CANDIDATES:
        for c in selected:
            fx = c['name'].split('/')[1]
            baseline = c['after']
            assert baseline['binary'] == f'round1/standard-after/standard-{fx}'
            cases.append({'name': candidate + '/' + c['name'], 'effect': fx,
                          'candidate': candidate, 'original_case': c['name'],
                          'before': baseline,
                          'after': {'binary': relative(HERE / 'binaries' / candidate / f'standard-{fx}'),
                                    'args': baseline['args']}})
    assert len(cases) == 264
    plan = {'purpose': 'Round1 first対配送候補のみ。66条件×4候補を単一Holm familyで比較。',
            'blocks': 10, 'burn_in_ms': 100, 'cooldown_seconds': 5,
            'seed': 2026110711, 'cpu': 6, 'cases': cases}
    write_json(HERE / 'plan.json', plan)
    simultaneous = []
    for fx in EFFECTS:
        reference = next(c for c in selected if c['name'].split('/')[1] == fx and '/fx/' in c['name'])
        for candidate in CANDIDATES:
            for mode in ['master', 'master-toggle']:
                simultaneous.append({
                    'name': f'{candidate}/simultaneous/{fx}/{mode}', 'effect': fx, 'mode': mode,
                    'environment': {'SIMULTANEOUS_MASTER': mode},
                    'before': {'binary': relative(HERE / 'audio-binaries/first' / f'standard-{fx}'),
                               'args': reference['after']['args']},
                    'after': {'binary': relative(HERE / 'audio-binaries' / candidate / f'standard-{fx}'),
                              'args': reference['after']['args']},
                })
    write_json(HERE / 'audio-only-plan.json', simultaneous)
    write_json(HERE / 'source-manifest.json', {
        'generator_sha256': sha(Path(__file__)), 'plan_sha256': sha(HERE / 'plan.json'),
        'audio_only_plan_sha256': sha(HERE / 'audio-only-plan.json'),
        'first_heads': json.loads((ROOT / 'round1/heads.json').read_text()), 'flags': FLAGS, 'sources': records})
    if args.build:
        for source, binary in paths:
            subprocess.run(['rustc', *FLAGS, str(source), '-o', str(binary)], check=True)
        write_json(HERE / 'build-manifest.json', {
            'source_manifest_sha256': sha(HERE / 'source-manifest.json'),
            'rustc': subprocess.check_output(['rustc', '-Vv'], text=True),
            'binary_sha256': {relative(b): sha(b) for _, b in paths},
            'reference_binary_sha256': {f'round1/standard-after/standard-{fx}': sha(ROOT / f'round1/standard-after/standard-{fx}') for fx in EFFECTS}})
    print(json.dumps({'comparisons': len(cases), 'audio_only_pairs': len(simultaneous),
                      'generated_sources': len(paths), 'compiled': args.build}))


if __name__ == '__main__':
    main()
