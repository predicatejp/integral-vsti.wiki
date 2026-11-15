#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Clarify the comparison unit without modifying the measured report sources."""
from pathlib import Path
import runpy

CODE = Path(__file__).resolve().parent
ROOT = CODE.parents[1]
runpy.run_path(str(CODE / 'report.py'), run_name='__main__')
page = ROOT / 'reverb/manuscripts/Effects-Reverb-RV15-2026-11-05.md'
old = '24設定×7ブロック長で全出力・全内部履歴をbit比較して一致した。'
new = ('DenseとButterflyを含む24設定について、各方式内で7種類のブロック分割を比較し、'
       '全出力・全内部履歴のbit一致を確認した。')
text = page.read_text()
assert text.count(old) == 1
text = text.replace(old, new)
text += ('\n[最終文書の再現手順と測定時ソースの保持]('
         'https://github.com/predicatejp/integral-vsti/wiki/assets/'
         'effects-2026-11-05/reverb/rv15/README-final.md)、'
         '[測定時の指紋照合]('
         'https://github.com/predicatejp/integral-vsti/wiki/assets/'
         'effects-2026-11-05/reverb/rv15/documentation-update.json)、'
         '[最終archiveの独立再現]('
         'https://github.com/predicatejp/integral-vsti/wiki/assets/'
         'effects-2026-11-05/reverb/rv15/full-archive-audit.json)、'
         '[監査コード]('
         'https://github.com/predicatejp/integral-vsti/wiki/assets/'
         'effects-2026-11-05/reverb/rv15/audit_final.py)。\n')
page.write_text(text)
