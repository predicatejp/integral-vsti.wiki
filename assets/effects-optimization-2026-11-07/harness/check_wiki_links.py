#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Wiki草稿の公開assetリンクと残った差込み欄を、ファイルの存在だけで確認する。"""
from pathlib import Path
from datetime import datetime, timezone
from urllib.parse import unquote, urlsplit
from collections import Counter
import argparse
import json
import re

PREFIX = 'https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/'


def future_kind(relative):
    if relative.startswith('round2/figures/'):
        return 'final_figures'
    if relative.startswith(('final-validation/', 'finalvalidation/')):
        return 'final_validation'
    if relative.endswith('.zip'):
        return 'windows_zip'
    if relative.endswith(('.tar.gz', '.tar.zst', '.tgz')):
        return 'reproduction_archive'
    return None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args()
    root = args.root.resolve()
    pages = sorted((root / 'report-drafts').glob('*.md'))
    links, placeholders = [], []
    for path in pages:
        text = path.read_text()
        for match in re.finditer(re.escape(PREFIX) + r'[^\s)\]<>\"\']+', text):
            url = match.group()
            relative = unquote(urlsplit(url).path.split('/effects-optimization-2026-11-07/', 1)[1])
            local = root / relative
            if relative.startswith(("gui/", "windows/")):
                local = root / "deliverables" / relative
            elif relative == "reproduction.tar.gz":
                local = root / "wiki/assets/effects-optimization-2026-11-07" / relative
            safe = local.resolve().is_relative_to(root)
            exists = safe and local.is_file()
            future = future_kind(relative) if not exists else None
            links.append({'page': path.name, 'line': text.count('\n', 0, match.start()) + 1,
                          'url': url, 'local_path': relative,
                          'status': 'present' if exists else 'pending' if future else 'missing',
                          'pending_kind': future})
        comment_ranges = []
        for match in re.finditer(r'<!--.*?-->', text, flags=re.S):
            if re.search(r'ROUND2_FINAL|差込|差し込|TODO|TBD|PLACEHOLDER|\{\{', match.group(), re.I):
                comment_ranges.append((match.start(), match.end()))
                placeholders.append({'page': path.name,
                                     'line': text.count('\n', 0, match.start()) + 1,
                                     'kind': 'final_result_insertion' if 'ROUND2_FINAL' in match.group() else 'unfilled_comment',
                                     'text': match.group()})
        for match in re.finditer(r'\{\{[^{}]+\}\}|\b(?:TODO|TBD|PLACEHOLDER)\b|[^\n]*(?:差込み|差し込み)[^\n]*', text):
            if any(begin <= match.start() < end for begin, end in comment_ranges):
                continue
            placeholders.append({'page': path.name, 'line': text.count('\n', 0, match.start()) + 1,
                                 'kind': 'unfilled_text', 'text': match.group()})
    counts = dict(Counter(item['status'] for item in links))
    result = {'timestamp_utc': datetime.now(timezone.utc).isoformat(), 'pages': len(pages),
              'scope': 'campaign raw asset URLs in report-drafts; existence only, no hashes or image rendering',
              'link_counts': counts, 'unique_local_targets': len({item['local_path'] for item in links}),
              'links': links, 'placeholders': placeholders,
              'unexpected_missing': [item for item in links if item['status'] == 'missing']}
    destination = root / 'reports/wiki-link-preflight.json'
    destination.write_text(json.dumps(result, indent=2, ensure_ascii=False) + '\n')
    print(json.dumps({'pages': len(pages), **counts, 'placeholders': len(placeholders)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
