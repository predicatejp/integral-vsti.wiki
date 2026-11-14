#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Load an Integral library under explicit x86 CPU models (no timing measurement)."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import time

LINUX = [('core2duo', False), ('Nehalem', False), ('SandyBridge', False),
         ('Haswell,-avx2', False), ('Haswell,-fma', False), ('Haswell,-xsave', False),
         ('Haswell,-avx', False), ('Haswell,level=1', False), ('Haswell,-sse3', False),
         ('Haswell,-ssse3', False), ('Haswell,-sse4.1', False), ('Haswell,-sse4.2', False),
         ('Haswell', True)]
WINDOWS = [LINUX[index] for index in [0, 2, 3, 4, 5, 12]]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--qemu', type=Path, required=True, help='qemu-x86_64 executable')
parser.add_argument('--linux-loader', type=Path)
parser.add_argument('--linux-library', type=Path)
parser.add_argument('--wine', type=Path, help='Wine11 bin/wine executable')
parser.add_argument('--wine-prefix', type=Path, help='Initialized private prefix')
parser.add_argument('--windows-loader', type=Path)
parser.add_argument('--windows-library', type=Path)
parser.add_argument('--windows-unwind', type=Path, help='Optional cpu-unwind.exe')
parser.add_argument('--output', type=Path, default=Path('cpu-startup-results.json'))
args = parser.parse_args()
if not args.linux_library and not args.windows_library:
    parser.error('Specify a Linux or Windows library')
if args.linux_library and not args.linux_loader:
    parser.error('--linux-loader is required')
if args.windows_library and not all([args.windows_loader, args.wine, args.wine_prefix]):
    parser.error('Windows requires loader, Wine and an initialized private prefix')
rows = []
metadata = {'cases': rows, 'libraries': {}}
for library in [args.linux_library, args.windows_library]:
    if library:
        metadata['libraries'][library.name] = hashlib.sha256(library.read_bytes()).hexdigest()


def run(platform, cpu, expected, command, env):
    started = time.time_ns()
    try:
        proc = subprocess.run(command, env=env, capture_output=True, text=True, timeout=60)
        result = dict(returncode=proc.returncode, stdout=proc.stdout, stderr=proc.stderr)
    except subprocess.TimeoutExpired as error:
        result = dict(returncode=None, timeout=True, stdout=str(error.stdout), stderr=str(error.stderr))
    rows.append(dict(platform=platform, cpu=cpu, expected=expected, started_unix_ns=started,
                     finished_unix_ns=time.time_ns(), **result))
    args.output.write_text(json.dumps(metadata, indent=2) + '\n')
    print(platform, cpu, result['returncode'], flush=True)


if args.linux_library:
    for cpu, expected in LINUX:
        run('Linux', cpu, expected,
            [str(args.qemu.resolve()), '-cpu', cpu, str(args.linux_loader.resolve()),
             str(args.linux_library.resolve()), str(int(expected))], os.environ.copy())
if args.windows_library:
    env = dict(os.environ, WINEPREFIX=str(args.wine_prefix.resolve()), WINEDEBUG='-all',
               WINEDLLOVERRIDES='mscoree,mshtml=')
    server = args.wine.resolve().with_name('wineserver')

    def stop_server():
        subprocess.run([str(server), '-k'], env=env, capture_output=True)
        subprocess.run([str(server), '-w'], env=env, capture_output=True)

    try:
        if args.windows_unwind:
            run('Windows', 'native-unwind', True,
                [str(args.wine.resolve()), str(args.windows_unwind.resolve()),
                 str(args.windows_library.resolve())], env)
        for cpu, expected in WINDOWS:
            stop_server()
            # Wine11 otherwise re-execs outside QEMU and loses the selected CPU model.
            guest = dict(env, WINELOADERNOEXEC='1')
            run('Windows', cpu, expected,
                [str(args.qemu.resolve()), '-cpu', cpu, str(args.wine.resolve()),
                 str(args.windows_loader.resolve()), str(args.windows_library.resolve()),
                 str(int(expected))], guest)
    finally:
        stop_server()
if any(row['returncode'] != 0 for row in rows):
    raise SystemExit('At least one load/unwind check failed; all completed results were saved')
