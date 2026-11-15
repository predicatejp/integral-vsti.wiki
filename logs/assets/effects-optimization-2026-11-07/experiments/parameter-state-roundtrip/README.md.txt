# Phaser Centerの保存・再保存の丸め

候補commit `0daa1236edd4f19273df4d5163b11b521e67367a` の実プラグインをC++ ABI試験で検証すると、`checkStateReload`の保存bytes一致assertに失敗した。全40設定を保存し、新規インスタンスへ復元した後の正規化値比較（許容差1e−12）は通過し、再保存したbytesの比較で失敗している。実行記録は`final-validation/phaser-abi-gui-0015.log`。

Phaser Centerの実単位733.3 Hzについて、元の`100 * pow(40, normalized)`と候補の`100 * exp2(log2(40) * normalized)`を比較した。復元はどちらも`ln(Hz/100)/ln(40)`。元式の保存・再保存は`0x4086ea6666666665`で一致し、候補は`0x4086ea6666666667`から`0x4086ea6666666668`へ1 ULP変わる（1.1368683772161603e−13 Hz）。

`diagnostic.json`と`reproduce.py`はこの式をPythonの倍精度libmで照合した記録である。実プラグインの失敗記録とは区別し、CPU性能や波形誤差の測定値として扱わない。実行は`python3 reproduce.py`。libm実装によって末尾bitは変わり得る。

最終候補は、追加の丸め・保存値cache・形式変更を導入せず、全エフェクトで`parameters.rs`の換算を元draftの式へ戻す。Compressor/Limiterの時間換算も含む。DSP本体のgain計算・係数計算・テーブル等の採用判断は個別の精度・性能検証に従う。変更後のsourceを固定し直して最終比較を行う。
