from pathlib import Path
import json,math,statistics
r=Path(__file__).resolve().parent
summary=[]
for path in sorted(r.glob('performance-screen*.json')):
 name=path.stem.removeprefix('performance-');rows=json.loads(path.read_text());errors=json.loads((r/f'errors-{name}.json').read_text())
 for variant in sorted(set(x['variant']for x in rows)):
  effect=variant.split('_')[0];reference=effect+'_baseline' if any(x['variant']==effect+'_baseline' for x in rows) else effect+'_initial_adopted';error=[x for x in errors if x['variant']==variant and x['case']!=14]
  maxrel=max(x['relative_rms']for x in error)
  record={'screen':name,'variant':variant,'performance_reference_variant':reference,'normal_max_relative_rms':maxrel,'normal_relative_db':20*math.log10(maxrel)if maxrel else None,'normal_max_absolute':max(x['max_absolute']for x in error),'ceiling_over':max(x['ceiling_over']for x in error),'performance':{}}
  for case in sorted(set(x["case"] for x in rows)):
   after=[x for x in rows if x['variant']==variant and x['case']==case]
   before=[x for x in rows if x['variant']==reference and x['case']==case]
   pairs=[(a['ns_per_frame']/next(b['ns_per_frame']for b in before if b['block']==a['block'])-1)*100 for a in after]
   record['performance'][str(case)]={'median_ns_per_frame':statistics.median(x['ns_per_frame']for x in after),'median_paired_percent':statistics.median(pairs),'blocks':len(after)}
  summary.append(record)
(r/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
lines=['# Dynamics 候補のスクリーニング結果','','固定・全設定の連続変更・Offを別々に計測する。通常誤差は振幅4までの入力、公開範囲の設定、44.1〜192kHzの結果。振幅1e80の数値ストレスは別のcase14に保持し、通常音声の最大絶対誤差へ混ぜない。正式な採否は統合Synthの共通試験で判断する。','','| 測定 | 候補 | 固定 ns/frame | 連続変更 ns/frame | Off ns/frame | 最大RMS差 dB | 最大絶対差 |','| --- | --- | ---: | ---: | ---: | ---: | ---: |']
for row in summary:
 perf=row['performance'];db='bit一致'if row['normal_relative_db']is None else f"{row['normal_relative_db']:.2f}"
 lines.append('| '+row['screen']+' | '+row['variant']+' | '+' | '.join(f"{perf[str(c)]['median_ns_per_frame']:.3f}"for c in[0,4,5])+f" | {db} | {row['normal_max_absolute']:.3e} |")
extra=[row for row in summary if '1' in row['performance'] or '7' in row['performance']]
if extra:
 lines+=['','## 小振幅と無音の追加スクリーニング','','| 測定 | 候補 | 閾値以下 ns/frame | 無音 ns/frame |','| --- | --- | ---: | ---: |']
 for row in extra:
  perf=row['performance']; lines.append('| '+row['screen']+' | '+row['variant']+' | '+' | '.join(f"{perf[str(c)]['median_ns_per_frame']:.3f}" if str(c) in perf else '—' for c in [1,7])+' |')
lines+=['','## 現時点の選択理由','','- Compressor: 標準ライブラリのln/exp2による等価式へ変更。新しい近似関数やcacheを必要とせず、対数多項式と同等以上の速度が得られた。','- Limiter: 検出窓は241サンプルのまま、queueのみ256要素にしmaskで折り返す。240/241点の音声・平均履歴は境界で折り返す。Ceilingを241倍した単位でsumと比較し、毎サンプルの平均除算を省く。設定時はexp2を使う。','- 初案のln/exp2へRatio傾き1値だけのcacheを加える案と、状態f64を保ってln/exp2のみf32にする案も比較した。screen06ではどちらも初案より固定・連続変更の中央値が高く、追加機構を採用する根拠は得られなかった。','- gain商cacheは最大値ではなくsumを照合する必要があり、測定では固定・Offが悪化した。head/tail化とu8 age化も利点がなかった。','- Compressorの状態f32化は10000msのAttackでRMS差−52.58dBとなり失格。Limiterの包絡/移動和f32化はRMS差−69.07dB・ceiling超過2.97e−4となり失格。精度を戻す補償機構は追加しない。','- 120秒相当の入力・設定変化を4レートで検証し、現候補の最大相対RMS差はCompressor 8.74e−16、Limiter 1.62e−13。最大絶対差はそれぞれ1.24e−13、2.53e−13。','- Limiterのgainをenabled分岐へ移動する案はLLVMが既に同じ命令列を生成しているため採用しない。enabled-assembly/result.jsonに匿名のpanic位置定数以外の一致を保存した。','- 追加時間のexp2換算案は全402tickの整数往復が一致し、100万正規化値に対する最大相対差1.26e−15。追加FXの時間だけを対象とする。','','原データ・生成方法はREADME.md、errors-*.json/jsonl、performance-*.json、generate*.py、harness-template.rs、run-screen.pyへ保持する。screen01は共通排他導入前の参考測定、screen02以降は排他付き。']
(r/'REPORT.md').write_text('\n'.join(lines)+'\n')
print('summary rows',len(summary))
