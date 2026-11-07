#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""公開対象選別を使い、容量と役割へ未変換の機械パスを事前確認する。"""
from pathlib import Path
from collections import Counter
import argparse
from datetime import datetime, timezone
import json
import re
from archive_experiments import paths_to_publish


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--path-root', action='append', default=[], metavar='ROLE=PATH')
    args = parser.parse_args()
    root = args.root.resolve()
    roles = {'EXPERIMENT_ROOT': str(root), 'X11_ROOT': '@X11_ROOT@'}
    for value in args.path_root:
        role, path = value.split('=', 1)
        assert re.fullmatch(r'[A-Z][A-Z0-9_]*', role)
        roles[role] = str(Path(path).resolve())
    totals = Counter()
    suffixes = Counter()
    usages = Counter()
    records, unmapped, binary_paths, foreign_repository = [], [], [], []
    for path in paths_to_publish(root):
        relative = path.relative_to(root).as_posix()
        data = path.read_bytes()
        records.append({'path': relative, 'bytes': len(data)})
        totals[relative.split('/')[0]] += len(data)
        suffixes[path.suffix or '(no suffix)'] += len(data)
        try:
            text = data.decode('utf-8')
        except UnicodeDecodeError:
            if any(value.encode() in data for value in roles.values()) or b'/' + b'home/' in data or b'/' + b'tmp/' in data:
                binary_paths.append(relative)
            continue
        for role, value in sorted(roles.items(), key=lambda item: -len(item[1])):
            if value in text:
                usages[role] += 1
                text = text.replace(value, '@' + role + '@')
        # 公開しない個人パスは、未解決箇所のファイル位置だけを報告する。
        found = sorted(set(re.findall('/' + r'(?:home|tmp)/[^\s\"\'<>`]+', text)))
        if found:
            unmapped.append({'file': relative, 'count': len(found),
                             'paths': [re.sub('/' + r'home/[^/]+', '~', value) for value in found]})
        repos = sorted(set(re.findall(r'github\.com/predicatejp/([A-Za-z0-9_.-]+)', text)) - {'sample-vsti', 'sample-vsti.git'})
        if repos:
            foreign_repository.append({'file': relative, 'repository_count': len(repos)})
    report = {
        'timestamp_utc': datetime.now(timezone.utc).isoformat(),
        'selection': 'archive_experiments.paths_to_publish; before adding generated registrations, Git fallback patches and license copies',
        'files': len(records), 'total_bytes': sum(totals.values()),
        'bytes_by_directory': dict(totals), 'bytes_by_extension': dict(suffixes),
        'largest_files': sorted(records, key=lambda value: -value['bytes'])[:20],
        'mapped_path_roles': dict(usages), 'unmapped_text_paths': unmapped,
        'machine_paths_in_binary_assets': binary_paths,
        'other_project_repository_references': foreign_repository,
        'pass': not (unmapped or binary_paths or foreign_repository),
    }
    destination = root / 'reports'
    destination.mkdir(exist_ok=True)
    (destination / 'publication-preflight.json').write_text(json.dumps(report, indent=2, ensure_ascii=False) + '\n')
    lines = ['# 公開アーカイブの事前確認', '',
             f'対象は{len(records):,}ファイル、{sum(totals.values()):,} bytes（{sum(totals.values()) / 2**20:.2f} MiB）。実行ファイル・object・製品snapshot・build cacheを除いた選別結果。Git fallback patch、追加登録、licenseコピーは最終作成時に加わる。', '',
             '|大きい対象ファイル|bytes|', '|---|---:|']
    lines += [f'|{item["path"]}|{item["bytes"]:,}|' for item in report['largest_files'][:10]]
    lines += ['', f'実験rootとX11依存rootを役割へ置換した後の未マップテキストは{len(unmapped)}件、バイナリ内の機械パスは{len(binary_paths)}件、他プロジェクトへの参照は{len(foreign_repository)}件。', '',
              '追加の外部依存rootがあれば、事前確認と最終アーカイブの両方へ `--path-root ROLE=PATH` を渡す。公開原本には `@ROLE@` を保存し、bootstrapの同名引数で手元の依存rootへ復元する。公開ファイルの指紋と実測ファイルの指紋は別に保持する。', '',
              'ソースのlicense資料にはLICENSE・COPYRIGHT・THIRD_PARTY_NOTICES.txt・licensesを含める。選別関数とscanの再実行は `python3 harness/preflight_publication.py`。詳細はpublication-preflight.json。', '']
    (destination / 'publication-preflight.md').write_text('\n'.join(lines))
    print(json.dumps({key: report[key] for key in ('files', 'total_bytes', 'pass')}, ensure_ascii=False))
    if not report['pass']:
        raise SystemExit('Unmapped publication content; inspect reports/publication-preflight.json')


if __name__ == '__main__':
    main()
