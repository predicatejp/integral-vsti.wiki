"""Paired exploratory analysis; each profile is a predeclared comparison family."""
from pathlib import Path
from collections import defaultdict
import csv, json
import numpy as np
from scipy import stats

R = Path(__file__).resolve().parent / 'stage4'
summary = []
for profile in ['performance', 'high-rate']:
    source = R / (profile + '-observations.json')
    if not source.exists():
        continue
    groups = defaultdict(dict)
    for row in json.loads(source.read_text()):
        key = (row['candidate'], row['mode'], row['rate'])
        coordinate = (row['block'], row['side'])
        assert coordinate not in groups[key]
        groups[key][coordinate] = row['ns']
    family = []
    for (candidate, mode, rate), rows in sorted(groups.items()):
        assert len(rows) == 20
        before = np.array([rows[(i, 'before')] for i in range(10)])
        after = np.array([rows[(i, 'after')] for i in range(10)])
        delta = after - before
        test = stats.ttest_rel(after, before)
        ci = test.confidence_interval()
        def distribution(values):
            return dict(mean=float(values.mean()), sd=float(values.std(ddof=1)),
                        median=float(np.median(values)), min=float(values.min()), max=float(values.max()))
        family.append(dict(profile=profile, candidate=candidate, mode=mode, rate=rate,
                           blocks=10, unit='ns/stereo frame', before=distribution(before),
                           after=distribution(after), difference=distribution(delta),
                           difference_ci95=[float(ci.low), float(ci.high)],
                           percent_change=float((after.mean()/before.mean()-1)*100),
                           t=float(test.statistic), p=float(test.pvalue),
                           shapiro_p=float(stats.shapiro(delta).pvalue)))
    ordered = sorted(family, key=lambda r: r['p'])
    cumulative = 0.
    for i, row in enumerate(ordered):
        cumulative = max(cumulative, min(1., (len(ordered)-i)*row['p']))
        row['holm_p'] = cumulative
    summary.extend(family)
(R / 'comparison-summary.json').write_text(json.dumps(summary, indent=2))
audio = json.loads((R / 'accuracy.json').read_text())
accuracy = []
for name in sorted({r['candidate'] for r in audio}):
    rows = [r for r in audio if r['candidate'] == name]
    accuracy.append(dict(candidate=name, cases=len(rows), passed=all(r['pass'] for r in rows),
                         worst_relative_rms_db=max(r['relative_rms_db'] for r in rows),
                         worst_tail_relative_rms_db=max(r['tail_relative_rms_db'] for r in rows),
                         max_absolute=max(r['max_absolute'] for r in rows)))
grid = []
for file in sorted(R.glob('grid-*.csv')):
    rows = [{k: float(v) for k,v in row.items()} for row in csv.DictReader(file.open())]
    grid.append(dict(candidate=file.stem[5:], cases=len(rows),
                     worst_relative_rms_db=max(r['relative_db'] for r in rows),
                     worst_tail_relative_rms_db=max(r['tail_db'] for r in rows),
                     max_absolute=max(r['max_absolute'] for r in rows),
                     worst_window=max(rows, key=lambda r:r['worst_window_db'])))
(R / 'audio-summary.json').write_text(json.dumps(dict(regular=accuracy,grid=grid),indent=2))
lines = ['# Reverb / EQ 第4候補の単体比較', '',
         '第1候補へ追加する変更は第1候補を対照とする。高レート比較だけは元の独立8遅延線を対照とする。音声誤差は全て変更前の試作を対照とする。', '',
         '各比較は10ブロックの対応測定。ブロック内の順序をシャッフルし、各ケースに最低1周・100 msのburn-in、ブロック間に5秒の待機を設けた。数値はステレオ1フレーム当たり。95%信頼区間は比較単位であり、同時信頼区間ではない。Holm補正は各プロファイルを1族として実施した。この探索は統合版の正式回帰判定と区別する。', '',
         '| 対照群 | 候補 | 条件 | レート | 変更前 ns | 変更後 ns | 変化 | 対応差95%CI (ns/frame) | Holm p |',
         '|---|---|---|---:|---:|---:|---:|---|---:|']
for row in summary:
    lo,hi=row['difference_ci95']
    lines.append(f"| {row['profile']} | {row['candidate']} | {row['mode']} | {row['rate']} | {row['before']['mean']:.3f} | {row['after']['mean']:.3f} | {row['percent_change']:+.2f}% | [{lo:+.3f}, {hi:+.3f}] | {row['holm_p']:.3g} |")
lines.extend(['','## 元の試作に対する音声精度','','| 候補 | 条件数 | 相対RMS最大 dB | 尾部最大 dB | 最大絶対誤差 |','|---|---:|---:|---:|---:|'])
for row in accuracy:
    lines.append(f"| {row['candidate']} | {row['cases']} | {row['worst_relative_rms_db']:.2f} | {row['worst_tail_relative_rms_db']:.2f} | {row['max_absolute']:.3e} |")
for row in grid:
    lines.append(f"| {row['candidate']} 固定設定グリッド | {row['cases']} | {row['worst_relative_rms_db']:.2f} | {row['worst_tail_relative_rms_db']:.2f} | {row['max_absolute']:.3e} |")
(R / 'README.md').write_text('\n'.join(lines)+'\n')
for row in summary:
    print(row['profile'], row['candidate'], row['mode'], row['rate'],
          round(row['before']['mean'],3), round(row['after']['mean'],3),
          round(row['percent_change'],2), row['holm_p'])
