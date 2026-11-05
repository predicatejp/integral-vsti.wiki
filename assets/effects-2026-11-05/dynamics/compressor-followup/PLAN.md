# DX03: 定常減衰を合わせた検出方式とAR構造

## 校正

48 kHz・1 kHz・ピーク−6 dBFSの正弦波を2秒入力する。最後の0.5秒のoutput/input RMS比が−6 dBとなるよう、方式ごとにthresholdだけを−48〜0 dBの二分探索32回で決める。ratio4、knee6、attack10ms、release100ms、RMS IIR10ms/窓20ms、makeup0、Max-linkを固定。これは基準正弦波の減衰量を合わせる操作であり、異なる信号の出力音量や時間応答が同じになる保証ではない。

## ARの追加方式

初回C1はゲイン減衰dBのtargetとstateを比較してattack/release係数を切り替えるsmooth branching方式。追加C6は

```
h[n] = max(target[n], aR*h[n-1] + (1-aR)*target[n])
r[n] = aA*r[n-1] + (1-aA)*h[n]
```

とするsmooth decoupled方式。Giannoulis et al. 2012のEq.17を参照した独立実装で、既存の未使用detector履歴をhへ使うため新しいState欄はない。release時にもattack平滑化が作用するため、同じ2つの時定数を与えても応答が同じとは扱わない。

## 固定評価

- 6方式の同一controls / 1kHz定常減衰を校正したcontrols。
- DC level step、40/80/1000Hz THD、19kHz全帯域非基本波残差。
- 1kHz carrierのAMを1/2/4/8/16/32Hzとし、入力/出力のsideband比による変動抑制を観測。
- knee幅0/6/12dBの比較は別の軸としてC1/C6へ適用。
- CPU: 3合成信号×6校正済み方式、C1/C6は同一controls条件も併測。同じbinary内で方式間比較し、初回別binaryとの速度差を改善率として扱わない。
- CPU planは音響確認とsource固定後に別JSONへ保存する。
