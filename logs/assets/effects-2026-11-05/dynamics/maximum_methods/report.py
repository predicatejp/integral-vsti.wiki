#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Report the frozen DX08 family without collecting new timings."""
from pathlib import Path
import hashlib
import json
import math
import os
import random
import statistics

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / 'dynamics/maximum_methods'
OUT = ROOT / 'dynamics/results/maximum-methods'
DATA = ROOT / 'dynamics/results/DX08-performance.json'
PAGE = ROOT / 'dynamics/manuscripts/limiter/MaximumMethods.md'
os.environ.setdefault('MPLCONFIGDIR', str(OUT / 'mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def dump(path, value):
    path.write_text(json.dumps(value, indent=2, allow_nan=False) + '\n')


def main():
    data = json.loads(DATA.read_text())
    registration = json.loads((SOURCE / 'registration.json').read_text())
    plan = json.loads((SOURCE / 'performance-plan.json').read_text())
    assert data['status'] == 'complete'
    assert data['plan'] == plan and len(data['blocks']) == plan['blocks'] == 10
    assert data['plan_sha256'] == registration['plan_sha256'] == digest(SOURCE / 'performance-plan.json')
    assert data['binary_sha256'] == registration['binary_sha256']
    for path, expected in registration['sources'].items():
        assert digest(ROOT / path) == expected
    jobs = [job['id'] for job in plan['jobs']]
    rng = random.Random(plan['seed'])
    callbacks = {name: [] for name in jobs}
    primary = {name: [] for name in jobs}
    fingerprints = {}
    counted_durations = 0
    for number, block in enumerate(data['blocks'], 1):
        assert block['number'] == number
        order = list(range(len(jobs)))
        rng.shuffle(order)
        assert data['orders'][number - 1] == order
        assert [run['job_id'] for run in block['runs']] == [jobs[i] for i in order]
        assert len(block['runs']) == len(jobs)
        if number > 1:
            assert block['started_ns'] - data['blocks'][number - 2]['finished_ns'] >= 5e9
        for run in block['runs']:
            name, row = run['job_id'], run['measurement']
            primary[name].append(row['ns_per_frame'])
            assert row['case_id'] == name and row['frames'] == 192000 and row['channels'] == 2
            assert row['burn_in_ns'] >= 3e9 and row['burn_in_cycles'] >= 1
            method, lookahead, buffer, signal = name.split('-')
            assert row['latency_samples'] == int(lookahead) * 48
            fingerprint = {key: value for key, value in row.items() if key not in (
                'elapsed_ns', 'ns_per_frame', 'burn_in_ns', 'burn_in_cycles', 'callback_timing')}
            assert fingerprints.setdefault(name, fingerprint) == fingerprint
            summary = {'block': number}
            for kind in ('effect', 'bypass'):
                timing = row['callback_timing'][kind]
                durations = timing['durations_ns']
                assert len(durations) == timing['count'] == math.ceil(row['frames'] / int(buffer))
                assert all(isinstance(value, int) and value >= 0 for value in durations)
                values = sorted(durations)
                recalculated = {
                    'mean_ns': statistics.mean(durations),
                    'p99_nearest_rank_ns': values[math.ceil(len(values) * .99) - 1],
                    'observed_max_ns': values[-1],
                }
                for key, value in recalculated.items():
                    assert math.isclose(timing[key], value, abs_tol=1e-9)
                summary[kind] = recalculated
                counted_durations += len(durations)
            callbacks[name].append(summary)
    pair_fingerprints = []
    for pair in plan['comparisons']:
        a, b = fingerprints[pair['reference']], fingerprints[pair['candidate']]
        fields = ('frames', 'channels', 'checksum', 'peak', 'rms', 'latency_samples')
        assert all(a[field] == b[field] for field in fields)
        pair_fingerprints.append({'reference': pair['reference'], 'candidate': pair['candidate'],
                                  'audio_fingerprint_equal': True})
    for signal in ('music', 'stress'):
        for ms in (5, 10):
            for method in ('deque', 'tree'):
                first = fingerprints[f'{method}-{ms}-16-{signal}']
                for buffer in (64, 256):
                    other = fingerprints[f'{method}-{ms}-{buffer}-{signal}']
                    assert all(first[field] == other[field] for field in fields)
    for comparison in data['analysis']['comparisons']:
        before, after = primary[comparison['reference']], primary[comparison['candidate']]
        differences = [a - b for b, a in zip(before, after)]
        assert differences == comparison['differences_ns']
        for values, key in ((before, 'before'), (after, 'after'), (differences, 'difference')):
            assert math.isclose(statistics.mean(values), comparison[key]['mean'], abs_tol=1e-12)
            assert math.isclose(statistics.stdev(values), comparison[key]['sd'], abs_tol=1e-12)
    audit = {'status': 'PASS', 'family': 'DX08', 'blocks': 10, 'jobs': len(jobs),
             'runs': 10 * len(jobs), 'comparison_pairs': pair_fingerprints,
             'callback_durations_recomputed': counted_durations,
             'plan_sha256': registration['plan_sha256'], 'binary_sha256': data['binary_sha256'],
             'checks': ['registered source/plan/binary identity', 'randomized orders and complete blocks',
                        '3-second wall burn-in, >=1 cycle, 5-second block cooldown',
                        'per-job non-timing identity and pair audio identity',
                        'audio identity across 16/64/256-frame chunk sizes',
                        'primary means/SD and paired difference vectors from raw runs',
                        'all callback mean/nearest-rank p99/maximum from raw durations']}
    dump(OUT / 'performance-audit.json', audit)
    dump(OUT / 'callback-summary.json', {'unit': 'ns/callback', 'trials': callbacks,
         'interpretation': 'Each trial is summarized separately; callback observations are not treated as independent paired-test samples.'})

    comparisons = data['analysis']['comparisons']
    summaries = data['analysis']['summaries']
    def number(value):
        return 'undefined' if value is None else f'{value:.9g}'
    statistics_lines = [
        '# DX08 全12比較の統計', '',
        '単位は ns/stereo frame。before=deque、after=tree、差=tree−deque。'
        '10ブロック、df=9。CIは個別比較の95%区間、Holmは登録した12比較全体。', '',
        '| 比較 | before mean / SD / median / min / max | after mean / SD / median / min / max | 差 mean / SD / median / min / max | CI95 | t | df | p | Holm p | Shapiro p | lag1 |',
        '| --- | --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |',
    ]
    for comparison in comparisons:
        groups = [' / '.join(number(comparison[group][field]) for field in ('mean', 'sd', 'median', 'min', 'max'))
                  for group in ('before', 'after', 'difference')]
        ci = comparison['ci95']
        statistics_lines.append('| ' + ' | '.join([
            comparison['reference'] + ' → ' + comparison['candidate'], *groups,
            'undefined' if ci is None else ' / '.join(map(number, ci)),
            number(comparison['t']), str(comparison['df']), number(comparison['p']),
            number(comparison['p_holm']), number(comparison['shapiro_p']), number(comparison['lag1']),
        ]) + ' |')
    (OUT / 'statistics.md').write_text('\n'.join(statistics_lines) + '\n')
    colors = {'deque': '#307a60', 'tree': '#b96935', 'bypass': '#999999'}
    configurations = [(ms, buffer) for ms in (5, 10) for buffer in (16, 64, 256)]
    labels = [f'{ms} ms / B{buffer}' for ms, buffer in configurations]
    x = np.arange(6)
    fig, axes = plt.subplots(1, 2, figsize=(13, 4.6), layout='constrained')
    for ax, signal in zip(axes, ('music', 'stress')):
        for i, method in enumerate(('deque', 'tree')):
            means = [summaries[f'{method}-{ms}-{buffer}-{signal}']['mean'] for ms, buffer in configurations]
            sd = [summaries[f'{method}-{ms}-{buffer}-{signal}']['sd'] for ms, buffer in configurations]
            ax.bar(x + (i - .5) * .36, means, .36, yerr=sd, capsize=2, label=method, color=colors[method])
        ax.set(title=signal, ylabel='Primary DSP mean (ns/stereo frame)')
        ax.set_xticks(x, labels, rotation=25, ha='right')
        ax.grid(axis='y', alpha=.2); ax.legend()
    fig.suptitle('DX08: entire DSP interval; error bars are SD across 10 trials')
    fig.savefig(OUT / 'primary-performance.png', dpi=155); plt.close(fig)

    keys = [('mean_ns', 'Mean'), ('p99_nearest_rank_ns', 'p99'), ('observed_max_ns', 'Observed maximum')]
    fig, axes = plt.subplots(2, 3, figsize=(15, 8), layout='constrained')
    for row_index, signal in enumerate(('music', 'stress')):
        for ax, (key, title) in zip(axes[row_index], keys):
            for i, method in enumerate(('deque', 'tree', 'bypass')):
                groups = []
                for ms, buffer in configurations:
                    if method == 'bypass':
                        # Both method trials provide an equivalent bypass reference (20 observations).
                        groups.append([r['bypass'][key] / 1000 for m in ('deque', 'tree')
                                       for r in callbacks[f'{m}-{ms}-{buffer}-{signal}']])
                    else:
                        groups.append([r['effect'][key] / 1000 for r in callbacks[f'{method}-{ms}-{buffer}-{signal}']])
                medians = [statistics.median(values) for values in groups]
                error = [[m - min(v) for m, v in zip(medians, groups)],
                         [max(v) - m for m, v in zip(medians, groups)]]
                ax.errorbar(x + (i - 1) * .18, medians, yerr=error, fmt='o', markersize=4,
                            capsize=2, color=colors[method], label=method)
            ax.set(title=f'{signal}: {title}', ylabel='Diagnostic callback time (µs)', yscale='log')
            ax.set_xticks(x, labels, rotation=25, ha='right'); ax.grid(axis='y', alpha=.2)
            if row_index == 0 and key == 'mean_ns': ax.legend()
    fig.suptitle('Separate callback diagnostic: median and min–max of trial summaries; bypass is not subtracted')
    fig.savefig(OUT / 'callback-performance.png', dpi=155); plt.close(fig)

    fig, axes = plt.subplots(2, 1, figsize=(13, 6), layout='constrained')
    for ax, ms in zip(axes, (5, 10)):
        for callback in (15, 47, 79, 111):
            ax.axvline(callback, color='#777777', alpha=.2, linewidth=1)
        for method in ('deque', 'tree'):
            name = f'{method}-{ms}-16-stress'
            run = next(r for r in data['blocks'][0]['runs'] if r['job_id'] == name)
            # The first chronological trial and fixed prefix avoid choosing a favorable example.
            durations = run['measurement']['callback_timing']['effect']['durations_ns'][:128]
            ax.plot(np.arange(len(durations)), np.array(durations) / 1000, label=method, color=colors[method])
        ax.set(title=f'Stress, {ms} ms lookahead, B16: first trial, first 128 callbacks',
               xlabel='Callback index', ylabel='Diagnostic time (µs)')
        ax.grid(alpha=.2); ax.legend()
    fig.savefig(OUT / 'callback-prefix.png', dpi=155); plt.close(fig)

    rows = []
    for comparison in comparisons:
        _, ms, buffer, signal = comparison['reference'].split('-')
        ci = comparison['ci95']
        p = comparison['p_holm']
        status = '検定未定義' if p is None else ('差を検出せず' if p >= .05 else ('treeが遅い' if comparison['difference']['mean'] > 0 else 'treeが速い'))
        interval = 'undefined' if ci is None else f'[{ci[0]:+.3f}, {ci[1]:+.3f}]'
        rows.append(f"| {signal} | {ms} | {buffer} | {comparison['before']['mean']:.3f} | {comparison['after']['mean']:.3f} | {(comparison['mean_ratio'] - 1) * 100:+.2f}% | {comparison['difference']['mean']:+.3f} {interval} | {number(p)} | {status} |")
    faster = sum(c['p_holm'] is not None and c['p_holm'] < .05 and c['difference']['mean'] < 0 for c in comparisons)
    slower = sum(c['p_holm'] is not None and c['p_holm'] < .05 and c['difference']['mean'] > 0 for c in comparisons)
    mean_changes = [(c['mean_ratio'] - 1) * 100 for c in comparisons]
    b16_p99_changes = []
    b16_p99_details = []
    for signal in ('music', 'stress'):
        for ms in (5, 10):
            medians = [statistics.median(r['effect']['p99_nearest_rank_ns']
                       for r in callbacks[f'{method}-{ms}-16-{signal}']) for method in ('deque', 'tree')]
            b16_p99_changes.append((medians[1] / medians[0] - 1) * 100)
            b16_p99_details.append({'signal': signal, 'lookahead_ms': ms, 'buffer_frames': 16,
                'deque_p99_median_ns': medians[0], 'tree_p99_median_ns': medians[1],
                'reduction_percent': 100 * (1 - medians[1] / medians[0])})
    comparison_summary = {'mean_cpu_change_percent': [min(mean_changes), max(mean_changes)],
        'b16_p99_median_reduction_percent': [-max(b16_p99_changes), -min(b16_p99_changes)],
        'b16_conditions': b16_p99_details,
        'calculation': 'Each p99 is nearest-rank within one trial. The ratio uses the unrounded median of ten trial p99 values. Primary CPU ratios use unrounded recorded means.'}
    dump(OUT / 'comparison-summary.json', comparison_summary)
    memory = []
    for ms in (5, 10):
        a, b = [fingerprints[f'{method}-{ms}-16-music'] for method in ('deque', 'tree')]
        memory.append(f"| {ms} | {a['state_bytes']:,} | {b['state_bytes']:,} | {a['latency_samples']} |")
    operations = json.loads((OUT / 'operations.json').read_text())
    operation_rows = []
    for case in operations['cases']:
        if case['rate'] != 48000: continue
        d, t = case['deque'], case['tree']
        operation_rows.append(f"| {case['signal']} | {case['lookahead_ms']} | {d['total_comparisons']/case['frames']:.3f} | {d['maximum_pops_per_sample']} | {d['maximum_comparisons_per_sample']} | {t['maximum_node_updates_per_sample']} |")
    callback_rows = []
    for signal in ('music', 'stress'):
        for ms, buffer in configurations:
            entries = []
            for method in ('deque', 'tree'):
                trials = callbacks[f'{method}-{ms}-{buffer}-{signal}']
                entries += [f"{statistics.median([r['effect'][key] for r in trials])/1000:.3f}" for key, _ in keys]
            bypass = [r['bypass']['mean_ns'] for method in ('deque', 'tree') for r in callbacks[f'{method}-{ms}-{buffer}-{signal}']]
            callback_rows.append(f"| {signal} | {ms}/{buffer} | " + ' | '.join(entries) + f" | {statistics.median(bypass)/1000:.3f} |")
    all_maximum_rows = []
    for signal in ('music', 'stress'):
        for ms, buffer in configurations:
            values = [max(r['effect']['observed_max_ns'] for r in callbacks[f'{method}-{ms}-{buffer}-{signal}']) / 1000
                      for method in ('deque', 'tree')]
            all_maximum_rows.append(f"| {signal} | {ms}/{buffer} | {values[0]:.3f} | {values[1]:.3f} |")
    text = f'''# DX08: Limiter最大値更新の平均費用と瞬間負荷

同じMax＋Box先読みLimiterの最大値管理だけを、単調dequeと配列segment treeで比較した。全12比較のうち、主DSP平均はtreeが有意に速い条件が{faster}、遅い条件が{slower}、差を検出しない条件が{12-faster-slower}だった。音声・gain・共通状態は同一で、方式選択の差は最大値更新の費用分布と保持メモリにある。

## 方式と評価範囲

過去D+1点の最大値を求め、release100ms、D+1点Box平均、D点音声遅延を経て共通gainを左右へ掛ける。入力Gain+6dB、ceiling−1dB、48kHz、stereo/f64。lookahead5/10msはD=240/480。左右の検出はmaxで連動し、両候補のLimiter式と演算順序を共有した。

dequeは期限切れの先頭を捨て、新入力以下の末尾をwhileで削除してから追加する。各要素は高々1回追加・削除されるため全列では償却O(1)だが、1回の更新はO(D)になり得る。treeはD+1以上の最小2冪個の葉を確保し、環状に1葉を書き換えて根まで毎回更新する。48kHzの5/10msでは比較・内部node更新は常に8/9段となる。これは操作回数の上限であり、実時間のWCET保証ではない。

musicは固定seedの打撃ノイズ・55Hz低音・3つの持続音を混ぜた合成信号。stressは512sampleごとに1.4→0.8の減少列の後へ2.0のspikeを置く人工信号で、dequeの一括popを起こす。通常の音楽信号とは別に集計した。

## 音声・状態・操作数

3レート44.1/48/96kHz、5/10ms、music/stress、急なceiling/Gain/release変更、reset、0を含む可変chunkを検証した。元MaxBox参照、deque、treeの音声とgainはto_bitsで一致し、deque/treeの共通Stateも一致した。最大値は素朴な全走査とも照合し、計数あり/なし経路の結果・Stateを一致させた。処理・設定変更・resetの動的確保/解放は0。既存参照5件を含む8テストが成功した。[テスト記録](../../results/maximum-methods/tests.log)、[音声JSON](../../results/maximum-methods/audio-validation.json)、[共通波形NPZ](../../results/maximum-methods/audio.npz)。

![同一音声](../../results/maximum-methods/identical-audio.png)

次表は6秒列の計数で、CPU測定経路にはカウンタを入れていない。deque比較は期限のindex比較と値比較の合計、treeは値比較であり、1比較の命令費用を同一視しない。

| 信号 | lookahead ms | deque平均比較/frame | deque最大pop/更新 | deque最大比較/更新 | tree比較・node更新/更新 |
|---|---:|---:|---:|---:|---:|
{chr(10).join(operation_rows)}

![平均と瞬間操作数](../../results/maximum-methods/operation-counts.png)

全レートの[操作数JSON](../../results/maximum-methods/operations.json)も保存した。stressの5/10msで1更新に241/481個をpopしたうち、1個は期限切れ先頭、240/480個は新入力による末尾削除である。

## 主DSP平均: 事前登録した12比較

24条件を各block内でshuffleし、10block・block間5秒・seed2026110608で測定。各実行は実時間3秒以上かつ準備2秒＋測定4秒の信号を1周以上処理してburn-inし、resetと2秒準備の後に4秒分を計る。入力・全出力は事前確保し、block単位に全出力へ書き込む。主区間は時計を1組だけ使い、callback時計は入れない。

差はtree−deque、率は平均値の比。検定の標本は10個のblock内対応差、両側t検定と12比較族のHolm補正。CIは差の個別95%区間で、同時信頼区間ではない。非有意は同等性の証明ではない。

| 信号 | ms | frame/callback | deque ns/frame | tree ns/frame | tree相対差 | 差 ns/frame [95%CI] | Holm p | 判定 |
|---|---:|---:|---:|---:|---:|---|---:|---|
{chr(10).join(rows)}

![主DSP平均](../../results/maximum-methods/primary-performance.png)

全12比較の[平均・SD・中央値・最小/最大・対応差・t値・df・p値・95%区間](../../results/maximum-methods/statistics.md)も表形式で保存した。Shapiro pとlag-1は小標本の補助診断であり、正規性や独立性の証明には使わない。

## 別passのcallback診断

主計時後にreset＋2秒準備をやり直し、各callbackをInstantで囲んだ。durationの保存は計時外、集計は全callback終了後。全出力指紋は主計時と一致する。同じ入力・出力・chunk・black_box・時計呼出しでcopyだけを行うbypass診断も保存し、時計とコピーの参考費用として示す。差引きによる補正はしない。このpass順は全条件で固定である。

下表は各試行のmean/p99/observed maximumを先に求め、その10個の中央値をµsで示す。p99はnearest-rank。bypassは両方式に付属する20試行の平均値の中央値。図の棒は試行集約値の最小〜最大であり、数千callbackを独立標本とした検定ではない。観測最大にはOS割込み・時計・キャッシュ等も含まれ、deadlineやWCETの保証にはならない。

| 信号 | ms/B | deque mean | deque p99 | deque max | tree mean | tree p99 | tree max | bypass mean |
|---|---|---:|---:|---:|---:|---:|---:|---:|
{chr(10).join(callback_rows)}

![callback診断](../../results/maximum-methods/callback-performance.png)

全10試行中の最大観測時間も別に示す。表の単位はµs。最大値を平均や中央値へ置き換えず保存する一方、割込みを含む単発観測を方式固有の実行時間上限とは解釈しない。

| 信号 | ms/B | deque全試行最大 | tree全試行最大 |
|---|---|---:|---:|
{chr(10).join(all_maximum_rows)}

最初のblock・先頭128callbackを固定して示した波形状の図も保存した。縦線は既知のspikeが入るcallback位置で、代表試行を結果から選び直していない。

![callback先頭列](../../results/maximum-methods/callback-prefix.png)

## 費用・遅延と選択上の意味

state_bytesはコンポーネント本体と保持bufferの容量であり、共通入力・出力配列は含まない。両候補の音声遅延は同じで、treeへ変更しても音響方式は変わらない。

| lookahead ms | deque bytes | tree bytes | latency samples |
|---|---:|---:|---:|
{chr(10).join(memory)}

今回のtreeは主DSP平均が{min(mean_changes):.1f}〜{max(mean_changes):.1f}%長くなった。一方、B16の4条件では、各試行p99の中央値がdequeより{-max(b16_p99_changes):.1f}〜{-min(b16_p99_changes):.1f}%短かった。[丸め前の中央値と割合](../../results/maximum-methods/comparison-summary.json)から計算した値である。これは別passの記述統計であり、主DSP平均に対する対応t検定の結論とは区別する。B64/256では同じp99上の利点は見られず、入力依存の集中処理がブロックへどう収まるかによって判断が変わる。

平均の軽さ、瞬間の操作数、実測callback分布は別の判断材料である。treeは根までの固定段数を持つ一方で、毎sampleの比較・書込みを増やす。dequeは平均費用が小さくても、入力列によって削除処理が集中する。この試験のmusic/stress・buffer・CPUで観測した差を、全入力・全環境の優劣へ広げない。

## 再現資料と一次資料

[全性能生値・全callback duration（gzip圧縮JSON）](../../results/DX08-performance.json.gz)、[callback試行集約](../../results/maximum-methods/callback-summary.json)、[240実行・全durationの監査](../../results/maximum-methods/performance-audit.json)、[事前計画](../../maximum_methods/PLAN.md)、[固定条件JSON](../../maximum_methods/performance-plan.json)、[source/binary登録](../../maximum_methods/registration.json)、[追加調査時の環境](../../../common/extension-environment.json)、[集計・図・本文の生成](../../maximum_methods/report.py)、[音声・操作数の生成](../../maximum_methods/analyze_audio.py)、[再現アーカイブ](../../reproduction/maximum-methods-reproduction.tar.gz)。圧縮JSONを展開すると全240実行・全callback時間を取得できる。再現アーカイブには展開済みの元JSONを収録する。

[独立展開からのビルド・8テスト・音声・全統計・図表の再現照合](../../reproduction/maximum-methods-extraction.json)と、[gzip展開後の元JSON一致](../../reproduction/maximum-methods-gzip.json)を記録した。[独立監査コード](../../maximum_methods/audit_package.py)から同じ手順を実行できる。

Daniel Lemire, *Streaming Maximum-Minimum Filter Using No More than Three Comparisons per Element*, Nordic Journal of Computing 13(4), 328–339, 2006。[著者公開版](https://arxiv.org/abs/cs/0610046)。Proposition 2の比較数上限はn要素全体で3n以下という意味で、各1更新が3回以下という主張ではない。今回のmax-only dequeは同論文の同時min/max方式そのものではなく、独立した構造として操作数を記録した。

[Limiter方式比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-Comparison-2026-11-05)へ戻る。
'''
    PAGE.parent.mkdir(parents=True, exist_ok=True)
    PAGE.write_text(text)
    print(json.dumps({'audit': 'PASS', 'runs': audit['runs'], 'durations': counted_durations,
                      'faster': faster, 'slower': slower, 'page': str(PAGE.relative_to(ROOT))}))


if __name__ == '__main__':
    main()
