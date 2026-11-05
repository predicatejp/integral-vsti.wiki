# DX07: True-peak sidechain CPU比較の入力Gain統一

DX02のbenchは通常Limiterのdefault Gain+6dBに対し、TruePeakLimiterの外側Gainが0dBだった。音響renderは両側へ明示的に設定しているため、この違いはDX02のCPU試験条件に限られる。

TruePeakLimiter::newで共通LimiterParameters::default()を明示適用し、外側に+6dB、内側の未使用Gainに0dBを設定する。音声処理式は変えない。

固定条件は48kHz/256frame/準備2秒/測定4秒、3入力Bass/Pad/Drums、先読み1/5ms、sample BoxとITU4x detector+Box。bypass3を含む15job、6比較。両方ceiling−1dB/Input Gain+6dB/release100ms。seed2026110507、10blocks、5秒cooldown、CPU0、6比較を1族でHolm補正する。

新factoryと旧factoryへ同じ明示パラメーターを与えた場合の音声/gain一致、defaultが明示設定に等しいこと、既存テストを確認する。DX02の元結果は保持し、CPU差の結論は条件を揃えたDX07を使用する。
