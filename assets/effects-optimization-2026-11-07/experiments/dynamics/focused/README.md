# Dynamics focused follow-up

Limiterのu32 timestampとCompressorの減衰0でのexp2省略を、他のモジュールはRound1 firstのまま比較する。48kHz/256frames、warm2秒＋測定4秒。LimiterはSineのOn/Offを含む8条件、Compressorはidle/slow-pad/Sineを含む9条件を使う。firstと元draftを別の基準として34対を同じHolm familyへ登録する。10 blocks、100ms burn-in、5秒cool、CPU6、seed2026110712。

`prepare.py --build`、`audio_audit.py`、`harness/paired.py`の順に実行する。前2件は共通perf.lockで囲み、paired.pyは内部のlockを使う。音声は全6秒と測定4秒のRMS差/参照RMS≤1e−4、Offはbit一致を要求する。Limiterのwrap-test.rsも別に実行し、u32境界を通る音声とresetをu64基準へ照合する。これらは追加候補の比較であり、first全体の425ケースと同じ効果量として扱わない。
