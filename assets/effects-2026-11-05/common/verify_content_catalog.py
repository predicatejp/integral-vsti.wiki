#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Verify the complete published research snapshot against its file catalog."""
from pathlib import Path
import argparse
import hashlib
import json

parser = argparse.ArgumentParser()
parser.add_argument('wiki', type=Path, help='A checkout of the Wiki repository')
args = parser.parse_args()
wiki = args.wiki.resolve()
assets = wiki / 'assets/effects-2026-11-05'
catalog_path = assets / 'common/content-catalog.json'
catalog = json.loads(catalog_path.read_text())
seen = set()
issues = []
for record in catalog['files']:
    relative = Path(record['path'])
    path = (wiki / relative).resolve()
    assert not relative.is_absolute() and path.is_relative_to(wiki)
    assert record['path'] not in seen
    seen.add(record['path'])
    if not path.is_file():
        issues.append({'path':record['path'], 'error':'missing'})
        continue
    digest = hashlib.sha256()
    with path.open('rb') as source:
        for block in iter(lambda:source.read(1024*1024),b''):
            digest.update(block)
    if path.stat().st_size != record['bytes'] or digest.hexdigest() != record['sha256']:
        issues.append({'path':record['path'], 'error':'size or sha256 mismatch'})
actual = {str(p.relative_to(wiki)) for p in [
    *wiki.glob('Effects-*2026-11-05.md'), *wiki.glob('Effects-*2026-11-06.md'),
    *(p for p in assets.rglob('*') if p.is_file() and p != catalog_path)]}
assert seen == actual, {'unlisted':sorted(actual-seen), 'absent':sorted(seen-actual)}
assert catalog['pages'] == sum(row['kind']=='page' for row in catalog['files'])
assert catalog['assets'] == sum(row['kind']=='asset' for row in catalog['files'])
assert catalog['total_bytes'] == sum(row['bytes'] for row in catalog['files'])
report = {'all_passed':not issues, 'pages':catalog['pages'], 'assets':catalog['assets'],
          'bytes_verified':catalog['total_bytes'], 'issues':issues}
print(json.dumps(report))
assert not issues
