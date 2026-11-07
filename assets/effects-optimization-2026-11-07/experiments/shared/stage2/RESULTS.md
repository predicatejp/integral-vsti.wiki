# Synth設定配送の共同比較

第1案の各FXを固定し、Synthのset_parametersだけを置換した。48 kHz、256 frame、4秒相当生成、100ms以上かつ最低1周のburn-in、10ブロック、5秒休止。全264対を単一Holm familyとして補正した。正確性は通常264対とMaster/FX同時変更64対を検証し、Offはbit一致を要求した。

|候補|有意短縮|差未検出|有意悪化|
|---|---:|---:|---:|
|verified-split|19|36|11|
|compact|10|51|5|
|compact-master|14|47|5|
|compact-slice|27|31|8|

FX専用オートメーションでは短縮があっても、Voice設定を動かす条件で悪化が生じた。4案の一律採用は支持しない。これらは第1案に対する配送だけの独立比較であり、元draftに対する最終統合結果ではない。

全精度328対PASS、性能5280実行を保存した。生値results/raw.jsonl、統計results/comparisons.json、音声audit audio-audit.json、追加同時変更audio-only-plan.json。
