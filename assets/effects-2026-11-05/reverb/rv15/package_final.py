#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Package the documentation overlay while preserving all measured sources."""
from pathlib import Path
import gzip
import hashlib
import io
import json
import runpy
import shutil
import tarfile

CODE = Path(__file__).resolve().parent
ROOT = CODE.parents[1]
DATA = ROOT / 'reverb/results/rv15'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


manifest = json.loads((CODE / 'manifest.json').read_text())
for name, expected in manifest['sources'].items():
    assert digest(ROOT / name) == expected, name
assert digest(CODE / 'effects') == manifest['binary']['sha256']
record = {
    'purpose': 'Clarify that bit equality concerns block partition changes within each method.',
    'measured_sources_unchanged': manifest['sources'],
    'measured_manifest_sha256': digest(CODE / 'manifest.json'),
    'measured_binary_sha256': digest(CODE / 'effects'),
    'performance_sha256': digest(DATA / 'performance.json'),
    'premeasurement_source_archive_sha256': digest(DATA / 'source-reproduction.tar.gz'),
    'overlay_files': {name: digest(CODE / name) for name in
                      ['README-final.md', 'report_final.py', 'package_final.py', 'audit_final.py']},
}
(DATA / 'documentation-update.json').write_text(json.dumps(record, indent=2) + '\n')
for name in ['README-final.md', 'report_final.py', 'package_final.py', 'audit_final.py']:
    shutil.copy2(CODE / name, DATA / name)
runpy.run_path(str(CODE / 'package.py'), run_name='__main__')
archive = DATA / 'reproduction.tar.gz'
with tarfile.open(archive) as package:
    entries = {m.name: package.extractfile(m).read() for m in package.getmembers() if m.isfile()}
# Audit output describes the final archive externally and must not recursively
# carry the previous archive's self-description into the new package.
entries.pop('rv15/reverb/results/rv15/full-archive-audit.json', None)
entries['rv15/README.md'] += b'For the final explanatory text, use README-final.md and report_final.py.\n'
entries['rv15/README-final.md'] = (CODE / 'README-final.md').read_bytes()
hashes = {name.removeprefix('rv15/'): hashlib.sha256(data).hexdigest()
          for name, data in entries.items() if name != 'rv15/source-sha256.json'}
entries['rv15/source-sha256.json'] = (json.dumps(hashes, indent=2) + '\n').encode()
with archive.open('wb') as target, gzip.GzipFile(filename='', mode='wb', fileobj=target, mtime=0) as compressed:
    with tarfile.open(fileobj=compressed, mode='w') as package:
        for name, data in sorted(entries.items()):
            info = tarfile.TarInfo(name)
            info.size = len(data)
            info.mode = 0o644
            package.addfile(info, io.BytesIO(data))
(DATA / 'archive-manifest.json').write_text(json.dumps({
    'bytes': archive.stat().st_size, 'sha256': digest(archive), 'files': len(entries)
}, indent=2) + '\n')
print('RV15 final documentation archive', archive.stat().st_size)
