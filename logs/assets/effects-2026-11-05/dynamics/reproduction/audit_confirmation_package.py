#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Verify the six Dynamics confirmations from a fresh archive extraction."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parent
FAMILIES = ['DX01', 'DX03', 'DX04', 'DX05', 'DX06', 'DX07']


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archive', type=Path, default=ROOT / 'dynamics-reproduction.tar.gz')
    parser.add_argument('--output', type=Path, default=ROOT / 'confirmation-extraction.json')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='dynamics-confirmation-audit-') as directory:
        with tarfile.open(args.archive, 'r:gz') as archive:
            for member in archive.getmembers():
                path = Path(member.name)
                assert path.parts and path.parts[0] == 'effects-dynamics'
                assert not path.is_absolute() and '..' not in path.parts
                assert member.isfile() or member.isdir()
            archive.extractall(directory)
        base = Path(directory) / 'effects-dynamics'
        manifest = json.loads((base / 'dynamics/reproduction/manifest.json').read_text())
        for name, entry in manifest.items():
            path = base / name
            assert path.stat().st_size == entry['bytes'] and sha(path) == entry['sha256'], name
        reproduced = [
            'dynamics/results/confirmation/comparison-summary.json',
            'dynamics/results/confirmation/effect-replication.png',
            'dynamics/manuscripts/compressor/Confirmation.md',
            'dynamics/manuscripts/compressor/Comparison.md',
            'dynamics/manuscripts/limiter/Comparison.md',
            'dynamics/results/performance-figures/compressor-cpu.png',
            'dynamics/results/performance-figures/limiter-cpu.png',
        ]
        expected = {name: sha(base / name) for name in reproduced}
        audit_command = ['common/audit_confirmations.py', '--metadata-only']
        for name in FAMILIES:
            audit_command += ['--family', name]
        audit_command += ['--output', 'dynamics/results/reproduced-confirmation-audit.json']
        checks = []
        for command in [audit_command, ['dynamics/confirmation_summary.py'],
                        ['dynamics/summarize_performance.py']]:
            result = subprocess.run([sys.executable, *command], cwd=base,
                                    capture_output=True, text=True, check=True)
            checks.append({'entry': command, 'exit_code': result.returncode,
                           'result': json.loads(result.stdout), 'stderr': result.stderr})
        audit = json.loads((base / 'dynamics/results/reproduced-confirmation-audit.json').read_text())
        assert audit['all_selected_passed'] and audit['selected_families'] == FAMILIES
        for name, digest in expected.items():
            assert sha(base / name) == digest, name
        proof = {'all_passed': True, 'archive_sha256': sha(args.archive),
                 'source_files': len(manifest), 'checks': checks,
                 'scope': 'fresh extraction; six-family recorded-hash audit and exact report regeneration',
                 'identical_regenerated_files': expected, 'metadata_audit': audit}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(proof, indent=2) + '\n')
    print(json.dumps({'all_passed': True, 'families': len(FAMILIES),
                      'source_files': len(manifest), 'identical_regenerated_files': len(expected)}))


if __name__ == '__main__':
    main()
