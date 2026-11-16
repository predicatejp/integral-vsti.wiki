# Phaserの音響実験

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[Phaser索引](Effects-Phaser-2026-11-05) · [方式](Effects-Phaser-Methods-2026-11-05) · [比較](Effects-Phaser-Comparison-2026-11-05) · [参考資料](Effects-Phaser-References-2026-11-05)

## PH01: 固定時のノッチ・位相・帰還

課題は、多段化と帰還の音響的な役割を分けて示すことである。48 kHz、中心1 kHz、一次4/6/12段、Mix=0.5の振幅特性を描いた。DF1・Transposed・TPT・正規化Latticeのインパルスを131072サンプル生成し、独立した複素伝達関数と比較した。FFTは矩形窓、レベル補正なし。

一次4/6/12段では2/3/6個のノッチが生じる。Wet単体の群遅延は周波数に依存する。±0.7の帰還では振幅特性が変わり、極性によって強調位置も変わる。二次3段はQを独立に変えられ、一次6段と同じノッチ数でも幅と配置が異なる。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-fixed-response.png|alt=固定特性]]

## PH02: LFOと実現形式

課題は、固定時の等価性が時変の等価性を意味するかを確認することである。入力は振幅0.25の1 kHz正弦波。一次6段を2オクターブへ分散し、中心を80〜4000 Hzの対数軸上で掃引した。左右のLFO位相差は90度。48 kHzで8秒処理し、エネルギー比は最初の2秒を除いた6秒から、スペクトルは4〜8秒の4秒間に周期Hann窓を掛けて求めた。振幅は入力正弦波の0.25を基準とする。FFTの周波数間隔は0.25 Hzであり、0.1 HzのLFO成分を個別に分離する図ではない。

0.5 Hz・帰還なし・Wetのみの条件では、測定区間の出力/入力エネルギー比はDF1=1.00000928、Transposed=1.00000787、TPT=1.00000933、Lattice=1.00000000だった。いずれも変調サイドバンドを持つが、その振幅と短時間RMSは完全には一致しない。帰還0.7・LFO3 Hz・Mix0.5では共振と原音干渉も加わり、短時間の音量変化が大きくなる。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-lfo-realizations.png|alt=LFO時のスペクトルとRMS]]

## PH03: 入力停止後の係数急変

課題は、蓄積した内部状態がパラメーター変更でどのように出力されるかを調べることである。1 kHz正弦波を250 ms入力した後、入力を0にした。同時に中心を80/4000 Hzへ25 msごとに交互変更した。これは通常LFOより厳しい診断条件である。

帰還なし・Wetのみで、入力開始から残響終了までの出力/入力エネルギー比はDF1=1.03933、Transposed=1.03422、TPT=1.03955、正規化Lattice=1.00000000。Latticeの保存則は係数が変わっても成立するが、他形式では内部状態の尺度が係数とともに変わる。この差は静的周波数応答だけでは表せない。エネルギー保存を目的とする場合と、特定回路の変調音を再現する場合では評価の優先度も変わる。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-tail-transients.png|alt=入力停止後の応答]]

## 元データ

[固定特性JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-static.json) · [固定インパルスNPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-static.npz) · [時変JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-ltv.json) · [時変波形・スペクトルNPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-ltv.npz)

## PH04: 係数の保持と補間

課題は、毎sample係数生成の費用を減らす場合の音響差を調べることである。48 kHz、一次6段、2oct分散、80〜4000 Hz、帰還0.7、Mix0.5、左右LFO位相90度、振幅0.25の1 kHz正弦波で比較した。2秒準備後の4秒について、**同じ実現形式で係数を毎sample計算した出力**を参照とした。RMS差はその参照出力RMSを基準とする。スペクトルは4秒の周期Hann窓、入力振幅0.25基準である。

| Latticeの64sample区間（1.333 ms） | LFO0.5 HzのRMS差 | LFO3 HzのRMS差 |
|---|---:|---:|
| 係数を保持 | −30.45 dB | −14.98 dB |
| a,bを線形補間 | −91.57 dB | −60.43 dB |
| aを補間しbを平方根で再計算 | −90.55 dB | −59.41 dB |

a,bの線形補間は単位円の内側を通るため微小な減衰を持つ。平方根版は保存則を維持するが、毎sampleの厳密な周波数換算を再現するわけではない。どちらも次の端点が分かる既知LFOを前提とする。LFO速度・区間長によって差は変わる。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-control-rate.png|alt=係数更新間隔と補間]]

[制御間隔JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-control-rate.json) · [差スペクトルNPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-control-rate.npz)

## PH05: 帰還内の1サンプルと代数解

課題は、帰還内へ挿入した1サンプルによる特性の変化を区別することである。Dryの取り出し位置、段数、係数、帰還量を固定し、帰還だけを変えた。図は48 kHz、6段、2oct分散、帰還+0.7、Mix0.5。1/8 kHzの中心で振幅と群遅延を示す。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-feedback-topology.png|alt=帰還構造による違い]]

44.1/48/96 kHz、中心80/1000/8000 Hz、帰還±0.7、TPT/Latticeを独立した閉ループ伝達関数と照合した。131072サンプルのインパルスFFTの最大複素誤差は2.34e−8。最大だった96 kHz/80 Hz/帰還0.7の条件を524288サンプルへ延ばすと8.29e−13となり、有限長打切りの影響と分離できた。FFTは矩形窓、出力のレベル正規化なし。

## PH06: Qを持つ二次APの状態形式

課題は、二次オールパスのQと正規化された時変状態を両立できるかを確認することである。44.1/48/96 kHz、1/3/6段、中心80/1000/8000 Hz、Q0.5/1/4/8、帰還0.7で108組を比較し、TDF2とSchurの32768サンプルの固定応答差は1e−11未満。独立した複素伝達関数でも照合した。

時変実験は48 kHz、3段、Q4、Wetのみ、帰還なし。振幅0.25の1 kHz正弦波を2秒入力し、その後2秒の無入力を処理した。中心80〜4000 Hzを3 Hzで掃引する条件と、25 msごとに交互変更する条件を分けた。

| 係数の変化 | TDF2の全出力/入力エネルギー比 | Schurの比 |
|---|---:|---:|
| 3 Hzの滑らかなLFO | 1.002910 | 1.000000 |
| 25 msごとの交互変更 | 6.187932 | 1.000000 |

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-second-energy.png|alt=二次APのエネルギー]]

[帰還・二次APの測定JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-feedback-second.json) · [応答・エネルギーNPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-feedback-second.npz)

## PH07: Dryを帰還前・帰還後から取る違い

課題は、同じMix・帰還値でも内部の取り出し位置でノッチが変わることを示すことである。48 kHz、一次6段、2oct分散、帰還0.7、Mix0.5、中心1/8 kHzを使い、[方式の閉ループ式](Effects-Phaser-Methods-2026-11-05#原音を取り出す位置)から解析応答を求めた。Rustの時間測定はすべてDryを帰還前から取る構成であり、この図は取り出し位置だけを分けた固定特性の計算である。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-dry-tap.png|alt=Dry位置によるノッチ]]

帰還後の信号をDryに使うと、APの位相が奇数πの位置でMix0.5の分子が0になり、深いノッチを保つ。帰還前のDryでは、帰還によるWetの増幅も混合に入るので同じ打消し条件にならない。1サンプル帰還と代数解の差も別々に示した。プロットの有限なノッチ深さは200000点の周波数グリッドによるもので、解析的な零点の下限ではない。

[解析条件JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-dry-tap.json) · [複素応答NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-dry-tap.npz)

## PH08: 係数設計f64・状態と演算f32

課題は、正規化状態の性質と浮動小数点精度を分けることである。一次Lattice固定6段、同6段の既知0.5 Hz LFO/64sample係数補間、固定二次Schur3段を、f64とf32で比較した。係数設計はf64、入力変換は準備段階、FTZ/DAZは有効。44.1/48/96 kHz、正弦波・一様雑音・インパルスを使い、非インパルスは2秒準備後の4秒を比較した。

f64入力を基準とし、f32側では処理前の入力量子化も差に含める。内部演算だけを切り離した比較とは区別する。

| 方式 | 9条件での最大絶対差 | 96kHz・雑音のRMS差/参照RMS |
|---|---:|---:|
| Lattice固定6段 | 2.21e−7 | −135.21 dB |
| Lattice係数補間6段 | 5.10e−5 | −100.78 dB |
| Schur固定3段 | 2.87e−7 | −135.10 dB |

補間版では係数の現在値と増分もf32で保持し、64sampleごとに端点へ戻す。固定版と差が異なるため、状態だけでなく制御係数の精度も選択肢になる。f64版は従来の独立試作と全サンプルの数値差0を確認した。

出力領域の再利用は別に検証した。32/256frameに加えて1/127/511frameで、全サンプルと後続128frameの出力が各精度内でto_bits一致した。DSP状態を保持しながら出力バッファだけを上書きする条件である。

[混合精度45条件のJSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/mixed-precision.json) · [混合精度の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/figures/mixed-precision-error.png)

## PH09: 左右のLFO位相とモノ合成

課題は、左右差による広がりとモノ合成時の干渉を分けて示すことである。48 kHz、正規化Lattice6段、2oct分散、80〜4000 Hzの0.5 Hz LFO、帰還0.7、毎sample係数設計。左右へ同じ20 Hz〜18 kHz帯域のGaussian雑音をRMS0.1で入力した（seed511056）。8秒のうち最初の2秒を除いて集計し、モノはM=(L+R)/2、差成分はS=(L−R)/2とする。音量の再正規化は行わない。

| Mix | 左右LFO位相差 | L/R相関 | モノRMS/入力RMS | Sideエネルギー比 |
|---:|---:|---:|---:|---:|
| 0.5 | 0° | 1.0000 | +0.471 dB | 0.0000 |
| 0.5 | 90° | 0.5001 | −0.791 dB | 0.2499 |
| 0.5 | 180° | 0.4471 | −0.946 dB | 0.2764 |
| 1.0 | 0° | 1.0000 | +3.951 dB | 0.0000 |
| 1.0 | 90° | 0.1011 | +1.337 dB | 0.4495 |
| 1.0 | 180° | 0.0069 | +0.956 dB | 0.4966 |

Side比はE(S)/(E(M)+E(S))。左右差を増やすと相関が下がり、モノで打ち消す成分が増える。帰還があるためWet単体でも出力レベルは入力と同じとは限らない。図の周波数別比は8192点Hann・4096点重複のWelch PSDによるモノ/入力比で、時変Phaserの固定伝達関数ではない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-stereo-mono.png|alt=ステレオとモノ合成]]

[条件・相関・RMS JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-stereo-mono.json) · [PSD NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-stereo-mono.npz)

## PH10: 帰還を含む状態エネルギーの照合

[方式の保存式](Effects-Phaser-Methods-2026-11-05#正規化状態と帰還の無入力安定性)を、44.1/48/96 kHz、1/6/12段、各2000組の係数・内部状態・帰還量で照合した。Latticeの1サンプル帰還と代数解、Schurの1サンプル帰還について、恒等式の最大絶対残差は7.44e−15だった。帰還量は各時点で絶対値0.95以下とした。これは局所状態式の数値検証で、CPU測定や任意信号の瞬間ピーク上限ではない。

[検証コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/check_feedback_energy.rs) · [全条件の残差JSONL](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/phaser-feedback-energy.jsonl)

## PH11: 補間差の入力依存性

PH04のLattice6段・帰還0.7・Mix0.5・80〜4000 Hz・左右LFO90度を維持し、入力を80/1000/8000/18000 Hz正弦波（ピーク0.25）、20〜20000 Hz帯域Gaussian雑音（RMS0.1）、4個の単位クリックへ変えた。48/96 kHz、LFO0.5/3 Hz、64sample保持/線形補間を、同じLatticeの毎sample係数設計と比較した。2秒準備後の4秒を評価し、未来端点用の64sampleガードは評価から除外する。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/control-input-dependence.png|alt=入力周波数による補間差]]

48 kHz・LFO3 Hzの線形補間では、RMS差/参照RMSが1 kHz正弦波−60.43 dB、帯域雑音−68.55 dB、クリック−72.18 dBだった。最大絶対差は80 Hz正弦波の6.99e−4で、RMS差が最大の入力と一致しなかった。18 kHz正弦波のRMS差は−84.18 dBとなり、高域入力ほど一方向に誤差が増えるという結果でもない。

96 kHzでは同じ64sampleが半分の時間になり、1 kHz正弦波の差は−72.32 dB、雑音−82.25 dB、クリック−85.86 dBとなった。制御間隔をsample数と実時間の両方で指定し、LFO速度・入力帯域・帰還量と合わせて選ぶ必要がある。

[全条件のJSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/control-input-dependence.json) · [固定条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/control-input-plan.json) · [雑音・クリックの図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/figures/control-input-transients.png) · [再現コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/analyze_control_inputs.py)

## PH12: プラックと持続コードの聴取例

入力は倍音を加算して作った乾いたプラックと持続コード。48 kHz stereo・24-bit PCM・各6秒である。プラックはMIDI60/67/64/69/60を1秒間隔、コードはMIDI48/55/60/64/71。原音の左右は同じ信号とし、Phaserの左右LFO位相差で生じる変化を聴けるようにした。

全処理で中心80〜4000 Hz・2oct分散・0.5 Hz LFO・左右90度・Mix0.5・毎sample係数設計。1次は正規化Lattice、2次は正規化Schur/Q1で、帰還は1sample遅延、Dryは帰還加算前から取る。段数と帰還量だけを表のとおり変える。

| 方式・段数・帰還 | プラック | 持続コード | 帰還0の場合のノッチ数 |
|---|---|---|---:|
| Dry | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-dry.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-dry.wav) | — |
| 1次4段 / 0 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap1-4-fb0.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap1-4-fb0.wav) | 2 |
| 1次8段 / 0 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap1-8-fb0.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap1-8-fb0.wav) | 4 |
| 2次2段 / 0 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap2-2-fb0.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap2-2-fb0.wav) | 2 |
| 2次4段 / 0 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap2-4-fb0.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap2-4-fb0.wav) | 4 |
| 2次8段 / 0 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap2-8-fb0.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap2-8-fb0.wav) | 8 |
| 1次8段 / +0.7 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap1-8-fbp07.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap1-8-fbp07.wav) | — |
| 1次8段 / −0.7 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap1-8-fbm07.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap1-8-fbm07.wav) | — |
| 2次4段 / +0.7 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap2-4-fbp07.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap2-4-fbp07.wav) | — |
| 2次4段 / −0.7 | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-pluck-ap2-4-fbm07.wav) | [WAV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/phaser-chord-ap2-4-fbm07.wav) | — |

EQ例を含む全25ファイルへ共通+1.69337 dBを掛け、丸め前の全体最大ピークを−1 dBFSに揃えた。個別RMS/peak正規化は行わず、帰還や混合による実際の音量差を残す。すべて入力と同じ出力時刻で保存し、オールパスの周波数依存位相は補正しない。1次4段対2次2段、1次8段対2次4段は帰還なしで同じノッチ数を持つが、Qと位相の形は異なる。

[各WAVの設定・実際のRMS・peak・SHA256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/listening-examples.json) · [レベルと波形の図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/figures/listening-examples.png) · [再現コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/create_listening_examples.py)

[WAVヘッダー・全hash・24-bit復号後のレベル検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/listening-validation.json)
