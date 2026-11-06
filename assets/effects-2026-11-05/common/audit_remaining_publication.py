#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Verify research-source correspondence for the 203 remaining published assets."""
from pathlib import Path
import argparse
from collections import Counter
import hashlib
import json


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('research_root', type=Path)
    parser.add_argument('wiki', type=Path)
    parser.add_argument('--mapping', type=Path, default=Path(__file__).with_name(
        'remaining-publication-sources.json'))
    parser.add_argument('--output', type=Path, default=Path(__file__).with_name(
        'remaining-publication-audit.json'))
    args = parser.parse_args()
    root = args.research_root.resolve()
    assets = (args.wiki / 'assets/effects-2026-11-05').resolve()
    mapping = json.loads(args.mapping.read_text())
    assert mapping['schema'] == 1
    rows = mapping['records']
    assert len(rows) == 203
    assert len({row['path'] for row in rows}) == len(rows)
    cache = {}

    def inside(base, name):
        relative = Path(name)
        path = (base / relative).resolve()
        if relative.is_absolute() or not path.is_relative_to(base):
            raise ValueError('path is outside the selected root')
        return path

    def sha(path):
        if path not in cache:
            with path.open('rb') as stream:
                cache[path] = hashlib.file_digest(stream, 'sha256').hexdigest()
        return cache[path]

    records = []
    for row in rows:
        result = dict(row)
        errors = []
        try:
            published = inside(assets, row['path'])
            result['bytes'] = published.stat().st_size
            result['published_sha256'] = sha(published)
            if row['kind'] == 'source':
                source = inside(root, row['source'])
                result['source_bytes'] = source.stat().st_size
                result['source_sha256'] = sha(source)
                if (result['bytes'] != result['source_bytes']
                        or result['published_sha256'] != result['source_sha256']):
                    errors.append('source size or SHA-256 differs')
            elif row['kind'] == 'generated_manifest':
                base = inside(assets, row['base'])
                inventory = json.loads(published.read_text())
                result['inventory_entries'] = len(inventory)
                for name, expected in inventory.items():
                    item = inside(base, name)
                    if (not item.is_file() or item.stat().st_size != expected['bytes']
                            or sha(item) != expected['sha256']):
                        errors.append('inventory mismatch: ' + name)
            elif row['kind'] == 'documented_path_normalization':
                source = inside(root, row['source'])
                original = json.loads(source.read_text())
                normalized = json.loads(published.read_text())
                note = normalized.pop('publication_path_normalization', None)
                expected_note = (
                    'The temporary experiment-root path in the error message is '
                    'replaced with a dot; the error kind, exit code, arguments and '
                    'empty measurement record are retained.')
                if note != expected_note:
                    errors.append('path-normalization note differs')
                # The original failed command preserves its historical absolute
                # executable path even when this research tree is moved.
                error = original.get('error', '')
                marker = '/reverb/snapshots/rv02/convolution'
                start = error.find("', '/")
                end = error.find(marker, start)
                if start < 0 or end < 0:
                    errors.append('original failed-command path was not found')
                else:
                    original['error'] = error[:start + 4] + '.' + error[end:]
                if normalized != original:
                    errors.append('difference beyond documented path normalization')
                result['source_sha256'] = sha(source)
            else:
                errors.append('unknown comparison kind')
        except (OSError, ValueError, KeyError, TypeError) as exc:
            # Keep output portable; exception text can contain local paths.
            errors.append(type(exc).__name__)
        result['errors'] = errors
        result['passed'] = not errors
        records.append(result)

    report = {
        'scope': mapping['scope'],
        'all_passed': all(row['passed'] for row in records),
        'files': len(records),
        'kinds': dict(Counter(row['kind'] for row in rows)),
        'records': records,
    }
    args.output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n')
    print(json.dumps({key: value for key, value in report.items() if key != 'records'}))
    for row in records:
        if row['errors']:
            print(json.dumps({'path': row['path'], 'errors': row['errors']}))
    return 0 if report['all_passed'] else 1


if __name__ == '__main__':
    raise SystemExit(main())
