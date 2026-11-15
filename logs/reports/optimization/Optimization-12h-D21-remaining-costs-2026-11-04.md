# D21: 最終版に残るDistortionのコストと次の課題

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

最終版のSoftは、原始関数F2の評価、3入力の並べ替え、区間に応じた差商・近接点評価を継続する。統合途中の `8c9754d` を測った[Callgrind記録](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-P3-residual-profile-2026-11-04)では、Soft bassの命令数に対してADAA系列が11.45%、`soft::second`が7.11%を占めた。これは初期化・準備を含む動的命令の比率であり、最終版のCPU時間配分ではない。

[D19の小振幅モーメント式](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D19-final-soft-moments-2026-11-04)は、統合後のautoDrive/autoMixを10.49〜11.37%、Noise 0dBを6.84%短縮した。しかしSoft bassは2.72%、Noise 9dBは11.10%、高Gainの3条件は5.89〜6.39%悪化した。高Gainでは小振幅経路の利用が減り、判定・履歴復元の費用が残ると考えられる。210音声条件のf64最大差は0.0001612だったが、大きいDryを加算するとf32丸め境界をまたぎ、30条件で絶対差0.001を超えた（最大0.0078125）。小さいWet誤差だけでは最終出力の絶対誤差を保証できない。

[D20の厳密なF2遅延生成](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D20-exact-lazy-2026-11-04)は、既存の同一セル・飽和式を保持し、210音声条件と約1021万ステレオフレームでbit一致した。それでもSoft bassが6.30%、追加8条件すべてが4.92〜15.08%悪化した。D19・D20とも不採用とし、F2評価回数の削減と実行時間の短縮を別々に評価する。

経路の違いも大きい。NoneはADAAを通らず、無音休止は[Filter=None・Clipper=Noneの発音終了後](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-R61-post-release-cold-2026-11-04)で成立する。SoftのIIR残響や履歴を同じ理由で省略することはできない。[mono共有](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D3-distortion-mono-2026-11-04)は現在値と過去2点が左右一致した場合だけ働き、単体Softを31.73%短縮した。左右独立の高Gain単体では2.23%増加も観測した。[Hardの積分式整理](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D5-hard-integral-2026-11-04)はF2表を使わず、単体を1.14〜27.87%短縮している。これらは各独立比較の結果であり、改善率を加算しない。

次に検証する候補は、Softの同一セル・飽和・一般差商の利用率と、履歴管理・表参照・除算の費用を分離する測定である。通常波形／Noise、低／高Gain、mono／stereo、純Wet／高振幅Dry混合を別条件にし、左右独立のHard積分を2レーン化する案も独立して比較する。いずれも将来の検証案であり、速度効果はこれから判定する。近似を使う場合は、多Voice加算・Master・最終f32変換まで含む誤差予算を先に定める。
