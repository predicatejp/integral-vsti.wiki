# 無音出力省略のFTZ/DAZ契約を保つ修正版

reduction_db更新後にpeak==0なら入力へ0を乗じて返す。これによりexp2・Makeup・Mixの係数計算を省略しつつ、符号付き0とDAZ有効時のsubnormal→0を維持する。

通常12条件とFTZ/DAZの有無×0/最小subnormal/最大subnormal/最小normalの8境界条件で参照とbit一致した。
