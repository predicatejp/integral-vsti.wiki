"""Build immutable final exports, then compare each platform/rate/group under a shared gate."""
from pathlib import Path
import argparse
import fcntl
import json
import os
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent
ASSETS = ROOT / 'wiki/assets/optimization-12h-2026-11-14'
CHECKER = ASSETS / 'V66-final-audio/check-audio-rms.py'
PYTHON = '<python-venv>/bin/python'
GROUPS = {
    'standard': None,
    'stress': ASSETS / 'reproduction/stress-manifest.json',
    'effects': ASSETS / 'reproduction/effects-slots-manifest.json',
    'coherent': ASSETS / 'exp-audio/harness-coherent-volume-manifest.json',
}
WINE = ROOT / 'wine11/root/opt/wine-stable/bin/wine'
SERVER = WINE.with_name('wineserver')
ENV = dict(os.environ, WINEPREFIX=os.environ.get('WINEPREFIX',str(ROOT / 'wine-final-audio')),
           WINEDEBUG='-all', WINEDLLOVERRIDES='mscoree,mshtml=')


def stop_server():
    subprocess.run([str(SERVER), '-k'], env=ENV, check=False,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    subprocess.run([str(SERVER), '-w'], env=ENV, check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def run_group(args):
    os.sched_setaffinity(0, set(range(8, 16)))
    with (ROOT / 'measurement.lock').open('a') as gate:
        fcntl.flock(gate, fcntl.LOCK_SH)
        try:
            if args.platform == 'windows':
                if not (Path(ENV['WINEPREFIX'])/'system.reg').exists():
                    subprocess.run([str(WINE),'wineboot','-u'],env=ENV,check=True,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
                stop_server()
                subprocess.run([str(SERVER), '-p'], env=ENV, check=True)
            family = 'coherent-volume' if args.group == 'coherent' else 'standard'
            reference = ROOT / 'final-audio' / f'reference-{args.platform}-{family}' / 'audio'
            candidate = ROOT / 'final-audio' / f'{args.label}-{args.platform}-{family}' / 'audio'
            output = ROOT / 'results' / f'{args.label}-final-{args.platform}-{args.group}-{args.rate}.json'
            command = [PYTHON, str(CHECKER), str(reference), str(candidate), str(output),
                       '--rates', str(args.rate), '--cache-reference', str(ROOT / 'final-audio/reference-cache')]
            if GROUPS[args.group] is not None:
                command += ['--manifest', str(GROUPS[args.group])]
            return subprocess.run(command, env=ENV).returncode
        finally:
            if args.platform == 'windows':
                stop_server()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('tree', type=Path)
    parser.add_argument('label')
    parser.add_argument('--skip-build', action='store_true')
    parser.add_argument('--platforms', nargs='+', choices=['linux', 'windows'], default=['linux', 'windows'])
    parser.add_argument('--groups', nargs='+', choices=list(GROUPS), default=list(GROUPS))
    parser.add_argument('--run-group', action='store_true')
    parser.add_argument('--platform', choices=['linux', 'windows'])
    parser.add_argument('--group', choices=list(GROUPS))
    parser.add_argument('--rate', type=int)
    args = parser.parse_args()
    if args.run_group:
        return run_group(args)
    if not args.skip_build:
        for platform in args.platforms:
            for family in ['standard', 'coherent-volume']:
                dest = ROOT / 'final-audio' / f'{args.label}-{platform}-{family}'
                command = [sys.executable, str(ROOT / 'build-final-audio.py'), str(args.tree), str(dest)]
                if platform == 'windows':
                    command += ['--windows']
                if family == 'coherent-volume':
                    command += ['--audio-main', str(ASSETS / 'exp-audio/harness-coherent-volume-audio-main.rs.txt')]
                with (ROOT / 'results' / f'{args.label}-final-build-{platform}-{family}.log').open('w') as log:
                    subprocess.run(command, stdout=log, stderr=subprocess.STDOUT, check=True)
                print('built', dest.name, flush=True)
    history = []
    for platform in args.platforms:
        for group in args.groups:
            for rate in [44100, 48000, 96000]:
                stem = f'{args.label}-final-{platform}-{group}-{rate}'
                command = [sys.executable, str(Path(__file__)), str(args.tree), args.label,
                           '--run-group', '--platform', platform, '--group', group, '--rate', str(rate)]
                started = time.time_ns()
                with (ROOT / 'results' / f'{stem}.log').open('w') as log:
                    result = subprocess.run(command, stdout=log, stderr=subprocess.STDOUT)
                history.append(dict(stem=stem, command=command, started_unix_ns=started,
                                    finished_unix_ns=time.time_ns(), returncode=result.returncode))
                (ROOT / 'results' / f'{args.label}-final-audio-runs.json').write_text(json.dumps(history, indent=2) + '\n')
                print(stem, result.returncode, flush=True)
    return int(any(item['returncode'] != 0 for item in history))


if __name__ == '__main__':
    raise SystemExit(main())
