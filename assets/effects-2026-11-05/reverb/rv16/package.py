#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
import gzip
import hashlib
import io
import json
from pathlib import Path
import tarfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
OUT = HERE/'results'


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    files = [HERE/name for name in ('analyze.py', 'report.py', 'package.py', 'audit.py', 'README.md',
                                   'Effects-Reverb-RV16-2026-11-05.md')]
    files += [OUT/'metrics.json', OUT/'metadata.json']
    files += [ROOT/'LICENSE']
    members = {p.relative_to(ROOT).as_posix():dict(sha256=digest(p), bytes=p.stat().st_size)
               for p in files}
    archive = OUT/'reproduction.tar.gz'
    with archive.open('wb') as stream:
        with gzip.GzipFile(filename='', mode='wb', fileobj=stream, mtime=0) as gz:
            with tarfile.open(fileobj=gz, mode='w') as tar:
                for p in files:
                    data = p.read_bytes()
                    info = tarfile.TarInfo(p.relative_to(ROOT).as_posix())
                    info.size = len(data)
                    info.mode = 0o644
                    info.mtime = 0
                    tar.addfile(info, io.BytesIO(data))
    (OUT/'reproduction-manifest.json').write_text(json.dumps(dict(
        archive_sha256=digest(archive), archive_bytes=archive.stat().st_size,
        members=members, regeneration='Run analyze.py, report.py, package.py from reverb/ir_transition.'), indent=2)+'\n')
    assets = [HERE/name for name in ('analyze.py', 'report.py', 'package.py', 'audit.py', 'README.md')]
    assets += [p for p in OUT.iterdir() if p.is_file()]
    mapping = dict(page_source=(HERE/'Effects-Reverb-RV16-2026-11-05.md').relative_to(ROOT).as_posix(),
                   page_destination='Effects-Reverb-RV16-2026-11-05.md', assets=[])
    for p in sorted(assets):
        mapping['assets'].append(dict(source=p.relative_to(ROOT).as_posix(),
            destination='assets/effects-2026-11-05/reverb/rv16/'+p.name, sha256=digest(p)))
    (HERE/'publication.json').write_text(json.dumps(mapping, indent=2)+'\n')
    print(json.dumps(dict(archive_bytes=archive.stat().st_size, archive_sha256=digest(archive),
                         assets=len(mapping['assets']))))


if __name__ == '__main__':
    main()
