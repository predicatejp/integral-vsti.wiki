from pathlib import Path
import json,statistics,math
from scipy import stats
p=Path(__file__).resolve().parent
result={'purpose':'component screening; final acceptance uses whole-Synth paired runs','time_unit':'ns/stereo frame','audio_error':[],'timing':[]}
for file in sorted(p.glob('*-error.json')):
 data=json.loads(file.read_text())
 for fx in data['variants']:
  for v in data['variants'][fx]:
   rows=[r for r in data['runs'] if r['effect']==fx and r['variant']==v]
   if not rows:continue
   result['audio_error'].append({'experiment':file.name,'effect':fx,'variant':v,'cases':len(rows),'finite':all(r['finite'] for r in rows),'bit_equal':all(r['exact'] for r in rows),'max_absolute_error':max(r['max_absolute_error'] for r in rows),'worst_relative_rms_db':max(r['relative_error_db'] for r in rows)})
for file in sorted(p.glob('*-bench*.json')):
 data=json.loads(file.read_text())
 if 'end_utc' not in data:continue
 for fx,variants in data['variants'].items():
  for case in data['cases']:
   a={r['block']:r['ns_per_frame'] for r in data['runs'] if r['effect']==fx and r['variant']=='base' and r['case']==case}
   for v in variants:
    if v=='base':continue
    b={r['block']:r['ns_per_frame'] for r in data['runs'] if r['effect']==fx and r['variant']==v and r['case']==case}
    keys=sorted(a.keys()&b.keys());av=[a[k] for k in keys];bv=[b[k] for k in keys];d=[b[k]-a[k] for k in keys]
    if len(keys)<2:continue
    t=stats.ttest_rel(bv,av);ci=t.confidence_interval()
    result['timing'].append({'experiment':file.name,'effect':fx,'variant':v,'case':case,'blocks':len(keys),'baseline_mean':statistics.mean(av),'baseline_sd':statistics.stdev(av),'baseline_median':statistics.median(av),'baseline_min':min(av),'baseline_max':max(av),'candidate_mean':statistics.mean(bv),'candidate_sd':statistics.stdev(bv),'candidate_median':statistics.median(bv),'candidate_min':min(bv),'candidate_max':max(bv),'change_percent':100*(statistics.mean(bv)/statistics.mean(av)-1),'paired_difference_mean':statistics.mean(d),'paired_difference_sd':statistics.stdev(d),'difference_95ci':[ci.low,ci.high],'t':float(t.statistic),'df':float(t.df),'p_two_sided':float(t.pvalue)})
(p/'screening-summary.json').write_text(json.dumps(result,indent=2,allow_nan=False)+'\n')
lines=['# Chorus / Flanger / Phaser 最適化候補の比較','', '各候補は既存draft実装との独立比較。時間はns/stereo frame。直接コンポーネント試験は候補選別用であり、全音源の正式判定と分ける。','', '## 音声差','', '|対象|候補|条件数|最大絶対差|相対RMS最大(dB)|ビット一致|','|---|---|---:|---:|---:|---|']
for r in result['audio_error']:lines.append(f"|{r['effect']}|{r['variant']}|{r['cases']}|{r['max_absolute_error']:.4g}|{r['worst_relative_rms_db']:.2f}|{r['bit_equal']}|")
lines+=['','## CPUスクリーニング','', 'Case 0=通常固定、1=通常操作のオートメーション、2=Rate、12=Phaser Centerの正規化換算を含む、13=Mix変更に伴う一定Centerの換算。10ブロック、ブロック間3秒、ブロック内順序無作為化、jobごと50ms以上burn-in後4秒相当生成。p値は探索用であり、多重比較補正前。','', '|対象|候補|case|変更前|候補|差%|対応差95%CI|t|p|','|---|---|---:|---:|---:|---:|---|---:|---:|']
for r in result['timing']:lines.append(f"|{r['effect']}|{r['variant']}|{r['case']}|{r['baseline_mean']:.3f}|{r['candidate_mean']:.3f}|{r['change_percent']:+.2f}|[{r['difference_95ci'][0]:.3f}, {r['difference_95ci'][1]:.3f}]|{r['t']:.3f}|{r['p_two_sided']:.3g}|")
(p/'screening-summary.md').write_text('\n'.join(lines)+'\n')
print('audio',len(result['audio_error']),'timing',len(result['timing']))
