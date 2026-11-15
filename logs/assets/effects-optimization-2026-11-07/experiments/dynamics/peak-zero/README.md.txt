# Compressor無音出力の計算省略候補

ステレオpeakが0の場合にもreduction_dbの時刻更新を先に行い、その後で入力をそのまま返す。元の符号付きゼロを保持し、exp2と出力乗算を省略する。追加状態はない。

44.1/48/96/192 kHzの各条件で通常4秒、2秒発音→30秒無音→2秒再発音（Release 10000 ms）、同じ区間中にMakeup/Mix変更の3パターンを比較した。全12条件でサンプルbit一致、最大絶対誤差0。accuracy.jsonlのzero_framesは明示的に与えた無音フレーム数を表す。

source: compressor.rs / reference.rs、生成: prepare.py、正確性検証: accuracy.rs、指紋: prepared.json。

追加のsubnormal境界検査ではFTZ+DAZ有効時に元の算術が±0へ変換する入力をそのまま返す差があった。通常信号が一致してもFTZ/DAZの意味を変えるため、このreturn input案は不採用とする。subnormal.jsonlに生bitを記録した。
