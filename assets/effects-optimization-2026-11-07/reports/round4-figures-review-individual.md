# round4個別8図の目視レビュー

2名で各4枚を分担し、実際のPNG画像を表示して確認した。全8枚PASS、修正指摘なし。

- 全8枚のタイトル・ケース名・軸ラベル・脚注を画像として確認
- N=16、Holm補正の族425、pointwise 95% CIと基準の観測平均による換算を明記
- 変化率は%、負値が短縮、Off/On/専用automation/単体を分離
- 長いCIも端点が表示され、ラベル・図・脚注に欠けなし
- Compressor/Limiterは有意増加点なし、Reverb/Chorus/Phaserの増加点が一次判定と一致
- Delay/Flanger/EQの差未検出表示は同一source対照と整合

対象は`round4/figures/{delay,reverb,chorus,flanger,phaser,eq,compressor,limiter}-cases.png`。画像ごとのSHA-256を`round4-figures-review-individual.json`に保存した。
