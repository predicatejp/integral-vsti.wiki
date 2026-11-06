"""Check published research assets against the inventories used for copying."""
from pathlib import Path
import argparse
import hashlib
import json

ROOT = Path(__file__).resolve().parent.parent


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('wiki', type=Path)
    args = parser.parse_args()
    wiki = args.wiki.resolve()
    assets = wiki / 'assets/effects-2026-11-05'
    specs = []
    for path in sorted((assets / 'publication-manifests').glob('*.json')):
        base = (assets / 'reverb' / path.stem.removeprefix('reverb-')
                if path.stem.startswith('reverb-') else assets)
        specs.append((path, base))
    specs.append((assets / 'common/followup-publication-manifest.json', assets / 'common'))
    cache = {}

    def digest(path):
        if path not in cache:
            hasher = hashlib.sha256()
            with path.open('rb') as source:
                for block in iter(lambda: source.read(1024 * 1024), b''):
                    hasher.update(block)
            cache[path] = hasher.hexdigest()
        return cache[path]

    records = []
    for manifest, base in specs:
        entries = json.loads(manifest.read_text())
        errors = []
        for name, expected in entries.items():
            path = (base / name).resolve()
            assert path.is_relative_to(assets.resolve()), name
            if (not path.is_file() or path.stat().st_size != expected['bytes']
                    or digest(path) != expected['sha256']):
                errors.append(name)
        records.append({'manifest': str(manifest.relative_to(wiki)),
                        'entries': len(entries), 'errors': errors, 'passed': not errors})
    report = {'all_passed': all(row['passed'] for row in records),
              'unique_files_checked': len(cache), 'manifests': records}
    (ROOT / 'common/publication-content-audit.json').write_text(
        json.dumps(report, indent=2) + '\n')
    print(json.dumps(report))
    assert report['all_passed']


if __name__ == '__main__':
    main()
