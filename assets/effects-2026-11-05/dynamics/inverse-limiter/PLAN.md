# DX05: 振幅包絡と逆振幅包絡の平滑化

## 課題と式

振幅の最大値窓とFIR平均を通してから逆数へ変換する初回Box/Triangleに対し、逆振幅を最初に求めて最小値窓とFIR平均を適用する。固定ceilingではgain-domainの平滑化に相当する。

```
p[n] = max(abs(L[n]), abs(R[n]))  # input gain適用後
q[n] = 1 / max(C[n], p[n])
u[n] = min(q[n], ..., q[n-D])
e[n] = min(u[n], aR*e[n-1] + (1-aR)*u[n])
s[n] = sum(h[j]*e[n-j], j=0..D)
g[n] = min(1, C[n]*s[n])
y[n] = delayed_audio[n-D]*g[n]
```

hは非負・総和1で、Boxまたは2段BoxのTriangle。逆数はFIR後から検出側へ移り、全体の除算回数が自動的に減るわけではない。逆数の位置が変わるため出力gain曲線は異なる。

## サンプル上限

C[n]>0、0≤aR≤1、包絡の初期値が非負、FIRの全係数が非負・総和1で支持が0〜Dという前提。Triangleも2段Boxの支持長が合計D+1になるよう設計する。

q[k]≤1/p[k]。各u[n-j]の窓にはq[n-D]が含まれるため、e[n-j]≤q[n-D]≤1/p[n-D]、よってs[n]≤1/p[n-D]。現在の出力時刻のC[n]を最後に掛ければ、ceiling変更時にも実数演算でabs(y[n])≤C[n]となる。p=0はqを1/Cへ制限するため有限。初期履歴は音声0・q=1/C。

normalized gain=C/p自体を履歴へ保存すると、ceilingを下げた直後に古い上限の要求値が残る。今回はCを掛ける前の逆振幅を保持し、その問題を分けた。

## 固定評価

- Amplitude Box/Triangle vs Inverse Box/Triangle、lookahead1/5ms、ceiling−1dB、release100ms。
- 44.1/48/96kHz、孤立peak、80Hz burst、40/80/1kHz tone、19kHz非基本波残差、synthetic Bass/Pad/Drums。
- ceiling−1→−12→−1dB、input gain0→12→0dB、release100→0→300msを変更し、現在の出力ceilingに対するsample超過を調べる。
- Sample上限と64x再構成peakを区別し、丸め超過も無加工で記録する。
- 基準の共通coreが以前と同じ出力を返すことを比較し、系列/単サンプル・allocationを確認。
- CPUは3信号×4方式×2lookahead+bypass3＝27条件。同じbinary内で比較する。

方式による過渡音量とrelease形状の違い、CPU、memory、latencyを分けて判断する。
