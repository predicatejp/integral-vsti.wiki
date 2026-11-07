#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import argparse,json,subprocess
R=Path(__file__).resolve().parent.parent
parser=argparse.ArgumentParser();parser.add_argument('--round',default='round2');args=parser.parse_args()
ROUND=args.round
P=R/ROUND/'formal'
N=json.loads((R/ROUND/'plan.json').read_text())['blocks']
assert (P/'complete.json').exists()
rows=json.loads((P/'comparisons.json').read_text()); assert len(rows)==425
by={x['name']:x for x in rows}
statistics={(x['name'],x['variant']):x for x in json.loads((P/'statistics.json').read_text())}
audio=json.loads((R/ROUND/'audio-audit.json').read_text());heads=json.loads((R/ROUND/'heads.json').read_text())
manifest=json.loads((R/'manifest.json').read_text());effects=['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']
URL='https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/'
WIKI='https://github.com/predicatejp/sample-vsti/wiki/'

def title(fx):return 'EQ' if fx=='eq' else fx.title()
def update(path,name,body):
 start=f'<!-- GENERATED:{name}:BEGIN -->';end=f'<!-- GENERATED:{name}:END -->';text=path.read_text()
 if start in text:text=text[:text.index(start)]+start+'\n'+body+'\n'+text[text.index(end):]
 else:
  marker='<!-- ROOT: 最終採用・試聴ZIP・最終比較値 -->' if path.name=='Effects-Optimization-2026-11-07.md' else None
  block=start+'\n'+body+'\n'+end+'\n'
  if marker and marker in text:text=text.replace(marker,block)
  else:
   pos=text.index('\n',text.index('# '))+1;text=text[:pos]+'\n'+block+text[pos:]
 path.write_text(text)
def stat(x):return f"{x['before_mean']:.3f} → {x['after_mean']:.3f} ({x['change_percent']:+.2f}%)"
def h(x):return f"{x['p_holm']:.3g}" if x['p_holm'] is not None else '—'
def numeric(x,signed=False):
 return format(x, ('+' if signed else '') + ('.3f' if x==0 or abs(x)>=0.01 else '.3g'))
def detailed(x):
 before=statistics[x['name'],'before'];after=statistics[x['name'],'after']
 t=f"{x['t']:.3f} ({x['df']})" if x['t'] is not None else '—'
 return f"{numeric(before['mean'])} ± {numeric(before['sd'])} | {numeric(after['mean'])} ± {numeric(after['sd'])} | {numeric(x['difference_mean'],True)} ± {numeric(x['difference_sd'])} | [{numeric(x['ci95_low'],True)}, {numeric(x['ci95_high'],True)}] | {t} | {h(x)}"
summary=[]
for fx in effects:
 match=[x for x in audio if x['case'].split('/')[1]==fx]
 valid=[x['measurement']['relative_rms_db'] for x in match if x['measurement']['relative_rms_db'] is not None]
 maximum=max(x['measurement']['max_absolute_error'] for x in match)
 change=subprocess.check_output(['git','-C',str(R/'after'/fx),'diff','--numstat',manifest['effects'][fx]['headRefOid'],heads[fx]],text=True)
 ins=dels=0
 for line in change.splitlines():
  a,b,_=line.split('\t');ins+=int(a);dels+=int(b)
 unit=by[f'unit/{fx}/48000/'+('free' if fx=='delay' else 'fixed')]
 standard=by[f'standard/{fx}/48000/on/saw-chords']
 unchanged = heads[fx] == manifest['effects'][fx]['headRefOid']
 summary.append({'unchanged_control':unchanged,'effect':fx,'unit':unit,'synth':standard,'error_db':max(valid) if valid else None,'max_absolute':maximum,'insertions':ins,'deletions':dels,'head':heads[fx]})
 body=f'''## 最終候補と元draftの正式比較

元draft `{manifest['effects'][fx]['headRefOid']}` と最終候補 `{heads[fx]}` を新しい固定seedの{N}対応ブロックで比較した。初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | {detailed(unit)} |
| 音源全体・Saw chords On | {detailed(standard)} |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `{maximum:.6g}`。測定区間の相対誤差RMSの最悪値は {'測定区間のRMS差0または参照無音' if not valid else f'{max(valid):.2f} dB'}。個別の境界・尾部試験は下記の探索記録に分けて示す。

![{title(fx)} formal comparison]({URL}{ROUND}/figures/{fx}-cases.png)

[全統計]({URL}{ROUND}/formal/comparisons.csv) · [全測定値]({URL}{ROUND}/formal/measurements.csv) · [波形誤差]({URL}{ROUND}/audio-audit.json)

調査開始時draftからの変更量は追加{ins}行・削除{dels}行（試験を含む）。'''
 if unchanged:
  body=body.replace('## 最終候補と元draftの正式比較', '## 元draftを維持した対照測定')
  body=body.replace('初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。', '今回の最適化候補は採用せず、元draftを維持した。新旧ラベルには同じバイナリを使い、時間変動のA/A対照として測定した。表の差を最適化率として扱わない。全425比較にHolm補正を適用した。')
 update(R/f'report-drafts/Effects-Optimization-{title(fx)}-2026-11-07.md','final-results',body)
counts={k:sum(x['classification']==k for x in rows) for k in ['faster','not_detected','slower']}
body=['## 最終比較','',f"元draftに対する最終候補を425条件×{N}対応ブロックで再測定した。Holm補正後は短縮{counts['faster']}条件、差を検出せず{counts['not_detected']}条件、増加{counts['slower']}条件。音源全体とエフェクト単体を分けて示す。",'', '| エフェクト | 単体固定On、元 → 最終 ns/frame | 音源全体Saw chords On、元 → 最終 ns/frame | 最悪誤差RMS比 |','| --- | ---: | ---: | ---: |']
for s in summary:
 if s['unchanged_control']:
  body.append(f"| [{title(s['effect'])}](Effects-Optimization-{title(s['effect'])}-2026-11-07) | 元draft維持・A/A対照 | 元draft維持・A/A対照 | 波形一致 |")
  continue
 body.append(f"| [{title(s['effect'])}](Effects-Optimization-{title(s['effect'])}-2026-11-07) | {stat(s['unit'])} | {stat(s['synth'])} | {s['error_db']:.2f} dB |" if s['error_db'] is not None else f"| [{title(s['effect'])}](Effects-Optimization-{title(s['effect'])}-2026-11-07) | {stat(s['unit'])} | {stat(s['synth'])} | 測定区間のRMS差0 |")
body+=['','Delay・EQ・Flangerは元draftを維持し、同一バイナリを新旧ラベルで実行するA/A対照とした。これらの時間差は実装の改善・悪化として扱わない。採用候補の性能差と対照測定を分けて読む。',f'![Final component costs]({URL}{ROUND}/figures/unit-fixed.png)','',f'![Final standard On cases]({URL}{ROUND}/figures/standard-on-heatmap.png)','',f'![Final standard Off cases]({URL}{ROUND}/figures/standard-off-heatmap.png)','', '### 増加した全条件','', '| 条件 | 元 ns/frame | 最終 ns/frame | 対応差 ns/frame | 変化率 | Holm p |','| --- | ---: | ---: | ---: | ---: | ---: |']
for x in rows:
 if x['classification']=='slower':body.append(f"| `{x['name']}` | {x['before_mean']:.3f} | {x['after_mean']:.3f} | {x['difference_mean']:+.3f} | {x['change_percent']:+.2f}% | {h(x)} |")
if counts['slower']==0:body+=['| 該当なし | — | — | — | — | — |']
body+=['',f'[最終全統計]({URL}{ROUND}/formal/comparisons.csv) · [全測定値]({URL}{ROUND}/formal/measurements.csv) · [実行順序と計画]({URL}{ROUND}/formal/plan.json) · [音声照合]({URL}{ROUND}/audio-audit.json)','']
update(R/'report-drafts/Effects-Optimization-2026-11-07.md','final-results','\n'.join(body))
all_stats=['# 最終候補と元draftの対応比較・全統計','', '[調査概要](Effects-Optimization-2026-11-07)','', '各値は平均±標本SD、単位はns/stereo frame。対応差は最終−元、95% CIはpointwise、Holm補正は425比較全体。符号が負なら短縮。中央値・最小・最大を含む各実行の統計量と全生値はCSVへ保存した。','', f'[各版の全統計量]({URL}{ROUND}/formal/statistics.csv) · [対応差の全統計量]({URL}{ROUND}/formal/comparisons.csv) · [全生値]({URL}{ROUND}/formal/measurements.csv)','']
for fx in effects:
 all_stats += [f'## {title(fx)}','', '| 条件 | blocks | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |','| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |']
 for row in rows:
  if row['name'].split('/')[1]==fx:all_stats.append(f"| `{row['name']}` | {row['difference_n']} | {detailed(row)} |")
 all_stats.append('')
(R/'report-drafts/Effects-Optimization-Statistics-2026-11-07.md').write_text('\n'.join(all_stats)+'\n')
(R/'reports/final-summary.json').write_text(json.dumps({'counts':counts,'effects':summary},indent=2)+'\n')
print(json.dumps(counts))
