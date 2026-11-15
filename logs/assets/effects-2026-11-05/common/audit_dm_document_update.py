"""Check the DM documentation-only archive refresh without rerunning DSP."""
import ast
import hashlib
import json
from pathlib import Path
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parent.parent
DM = ROOT / 'delay_modulation'
OLD = ROOT / 'package-audit/dm-doc-review/previous.tar.gz'
NEW = DM / 'reproduction/delay-modulation-reproduction.tar.gz'
sha = lambda data: hashlib.sha256(data).hexdigest()

def read_members(path):
    with tarfile.open(path) as archive:
        result = {}
        for member in archive.getmembers():
            assert member.isfile() and not Path(member.name).is_absolute()
            assert '..' not in Path(member.name).parts
            assert member.name not in result
            result[member.name] = archive.extractfile(member).read()
        return result

before, after = read_members(OLD), read_members(NEW)
manifest = json.loads(after['delay_modulation/reproduction/archive-members.json'])
assert set(after) == set(manifest['files']) | {'delay_modulation/reproduction/archive-members.json'}
with tempfile.TemporaryDirectory(prefix='dm-document-audit-') as directory:
    base = Path(directory)
    for name, data in after.items():
        target = base / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
    for name, expected in manifest['files'].items():
        data = (base / name).read_bytes()
        assert len(data) == expected['bytes'] and sha(data) == expected['sha256'], name
        assert data == (ROOT / name).read_bytes(), name

assert set(before) == set(after)
changed = [name for name in before if before[name] != after[name]]
numerical_checks = []
for name in before:
    if name.endswith(('.rs', '.py')):
        if before[name] == after[name]:
            numerical_checks.append({'file': name, 'comparison': 'identical bytes'})
        else:
            assert name == 'delay_modulation/analysis/allpass_state.py', name
            trees = [ast.parse(data) for data in (before[name], after[name])]
            for tree in trees:
                assert isinstance(tree.body[0], ast.Expr) and isinstance(tree.body[0].value, ast.Constant)
                assert isinstance(tree.body[0].value.value, str)
                tree.body.pop(0)
            assert ast.dump(trees[0], include_attributes=False) == ast.dump(trees[1], include_attributes=False)
            numerical_checks.append({'file': name, 'comparison': 'identical AST after module docstring removal'})
    elif not name.endswith('.md') and name != 'delay_modulation/reproduction/archive-members.json':
        assert before[name] == after[name], name

record = 'https://research.aalto.fi/en/publications/elimination-of-transients-in-time-varying-allpass-fractional-dela/'
assert record.encode() in after['delay_modulation/manuscripts/Delay-Allpass-State.md']
assert record.encode() in after['delay_modulation/analysis/allpass_state.py']
assert b'quod.lib.umich.edu' not in after['delay_modulation/manuscripts/Delay-Allpass-State.md']
out = {
    'scope': 'Documentation-only refresh; fixed DSP, numerical analysis AST, measurements and figures retained. Earlier build/audio validation is identified by the previous archive hash.',
    'previous_archive_sha256': sha(OLD.read_bytes()),
    'archive_sha256': sha(NEW.read_bytes()),
    'recorded_wiki_versions': {
        'repository': 'https://github.com/predicatejp/integral-vsti.wiki.git',
        'asset_path': 'assets/effects-2026-11-05/delay_modulation/reproduction/delay-modulation-reproduction.tar.gz',
        'previous_commit': '6d26b6c0ba0446df193b8ce830d126339faa70d4',
        'current_commit': 'a9b23d32f6ed9a011e711e2044472b2db60f9da8',
        'retrieval': 'git -C <wiki-clone> show <commit>:<asset_path>',
    },
    'verified_extracted_files': len(manifest['files']),
    'all_extracted_files_match_current_sources': True,
    'changed_members': changed,
    'numerical_source_checks': numerical_checks,
    'all_measurement_and_figure_bytes_identical': True,
    'aalto_reference_matches': True,
    'passed': True,
}
(DM / 'results/reproduction/document-update-audit.json').write_text(json.dumps(out, indent=2) + '\n')
print(json.dumps({k: out[k] for k in ('archive_sha256', 'verified_extracted_files', 'changed_members', 'passed')}))
