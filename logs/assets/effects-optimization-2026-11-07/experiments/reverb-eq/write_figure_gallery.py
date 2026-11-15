"""図・課題・生値の対応をWiki原稿へまとめる。"""
from pathlib import Path
import hashlib
import json

R=Path(__file__).resolve().parent
ROOT=R.parent.parent
BASE='https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/experiments/reverb-eq/'
records=json.loads((R/'figures/manifest.json').read_text())
existing=[
 ('reverb','stage2/reverb-stage2.png','第2段階：小さい追加変更','空でないassert、長さu32、Taylor、Padé4を第1候補と対応比較。19比較のHolm族。','stage2/performance-observations.json'),
 ('eq','stage2/eq-stage2.png','第2段階：有理式の正規化','P/Qを正規化まで分けて保持するEQ案。対照は第1候補で、追加Stateと速度の交換条件を検査。','stage2/performance-observations.json'),
 ('reverb','stage2/reverb-high-rate.png','高レートでの履歴配置','元の独立8遅延線に対し、48/192/384 kHzで共通リングを比較。9比較のHolm族。','stage2/high-rate-observations.json'),
 ('reverb','stage3/reverb-stage2.png','第3段階：充填分岐・加算木・Padé次数','第1候補に対してfilled fast path、balanced sum、Padé[2/2]を独立比較。12比較のHolm族。','stage3/performance-observations.json'),
 ('reverb','stage4/reverb-stage2.png','第4段階：定数逆数を明示したTaylor','Taylorの/6・/24を逆数乗算へ変更。命令列で除算削減を確認したうえで、第1候補と計時。6比較のHolm族。','stage4/performance-observations.json'),
]

for effect in ('reverb','eq'):
    title='Reverb' if effect=='reverb' else 'EQ'
    page=f'Effects-Optimization-{title}-Experiments-2026-11-07'
    lines=[f'# {title}：各探索実験の比較図','',
           f'[最適化調査](Effects-Optimization-2026-11-07) / [{title}の要約](Effects-Optimization-{title}-2026-11-07)','',
           '課題ごとの全探索群を、採用しなかった候補も含めて図示した。速度図はコンポーネント単体で、全音源の正式回帰とは区別する。前半の各候補は元draftから独立に比較し、後半の追加候補は図ごとに指定した対照を使う。','',
           '初期の適合107比較は同じHolm族。追加段階は各事前計画の族を使う。対応差の線はpointwise 95%CI、緑は補正後に短縮、赤は悪化、適合比較の灰色は差を検出しなかった条件、診断図の灰色は判定対象外を示す。灰色を同等と解釈しない。旧2秒クールタイムの18比較は診断専用と明示し、適合した再測定と別の図にした。','',
           '音声と換算の処理時間はそれぞれns/stereo frame、ns/updateで表示する。速度差と音声誤差、履歴メモリ、命令数は別の尺度として扱う。','']
    selected=[x for x in records if x['effect'] in (effect,'both')]
    for x in selected:
        lines += [f"## {x['topic']}",'',x['caption'],'',
                  f"![{x['topic']}]({BASE}figures/{x['name']}.png)",'',
                  '根拠: '+ ' / '.join(f'[{s}]({BASE}{s})' for s in x['sources']),'']
    for fx,path,topic,caption,raw in existing:
        if fx!=effect:continue
        lines += [f'## {topic}','',caption,'',f'![{topic}]({BASE}{path})','',f'[全観測]({BASE}{raw}) / [統計表]({BASE}{str(Path(raw).parent)}/README.md)','']
    if effect=='reverb':
        lines += ['## 遅延到着と資源上限の境界','',
                  '最長遅延がリング容量と同じ8192/16384/32768/65536サンプルとなる境界、Size変更、prepare失敗後を合計1,597,440フレーム検査し、同じ係数を使う独立リングとビット一致した。36通りのレート・上限近傍・不正値でprepareの成否も一致した。これらは速度差ではなく、前記メモリ配置変更の機能上の境界確認である。','',
                  f'[リング境界]({BASE}ring-boundary.json) / [prepare全条件]({BASE}prepare-boundary.csv)','']
    lines += ['## 図の再生成','',
              f'[生成スクリプト]({BASE}plot_all_experiments.py) / [各図の入力とSHA]({BASE}figures/manifest.json) / [計時群の網羅性]({BASE}figures/coverage.json)','',
              '図は保存済みのJSON/CSVから生成する。元の計時・音声比較を再実行せずに図だけ再生成できる。','', '```sh', 'python3 experiments/reverb-eq/plot_all_experiments.py', 'python3 experiments/reverb-eq/write_figure_gallery.py', '```', '']
    (ROOT/'report-drafts'/f'{page}.md').write_text('\n'.join(lines))
    main=ROOT/'report-drafts'/f'Effects-Optimization-{title}-2026-11-07.md'
    text=main.read_text();link=f'[各探索実験の比較図]({page})'
    if link not in text:
        needle='## 独立候補の比較'
        text=text.replace(needle,needle+'\n\n'+link+'に、全探索群の課題・比較図・生値の対応をまとめた。採用しなかった候補と初期診断も区別して掲載する。')
        main.write_text(text)

covered={}
for x in records:
    for source in x['sources']:
        covered.setdefault(source,[]).append('figures/'+x['name']+'.png')
    x['source_sha256']={source:hashlib.sha256((R/source).read_bytes()).hexdigest() for source in x['sources']}
for _,path,_,_,source in existing:covered.setdefault(source,[]).append(path)
audit=json.loads((R/'protocol-audit.json').read_text())
coverage=[dict(raw=x['raw'],comparisons=x['comparisons'],protocol_eligible=x['protocol_eligible'],figures=covered.get(x['raw'],[])) for x in audit]
assert all(x['figures'] for x in coverage)
(R/'figures/coverage.json').write_text(json.dumps(coverage,indent=2,ensure_ascii=False)+'\n')
(R/'figures/manifest.json').write_text(json.dumps(records,indent=2,ensure_ascii=False)+'\n')
(R/'figures/README.md').write_text('# Reverb/EQの探索図\n\n'+
    '\n'.join(f"- [{x['topic']}]({x['name']}.png): {x['caption']}" for x in records)+
    '\n\n全計時バッチをcoverage.jsonへ対応付けた。各図の入力ファイルとPNG SHAはmanifest.jsonに保存する。\n')
print('covered',len(coverage),'timing batches;',sum(x['comparisons'] for x in coverage),'paired comparisons including historical diagnostics')
