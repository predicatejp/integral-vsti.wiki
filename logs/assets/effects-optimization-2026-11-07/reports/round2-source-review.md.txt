# 第2回正式比較の候補のコードレビュー

## delay `a92b3ae3fbb21b1985d6b7e3bb8128092fd379c1`

遅延整数部/補間係数を換算時に保存。フェード逆数はprepareで計算し、最大容量で長さ>=2を保証。FX-only早期returnは34音源値不変の時だけ。

## reverb `6a5dd60d8ffe06f99ff8fcd3493248fdc299bb58`

2冪リングのvalidをcapacityまで許可し、最長遅延==capacityの読出しを保持。8列を先に読んでから書く。資源上限16MiBとprepare失敗時の旧状態を維持。Padé引数は実際の設定範囲内で正のfeedbackを保つ。

## chorus `119d19299b5fbcaf0ddbec03c438fce1f163ab5c`

i32化は2^20履歴上限内。LFO更新の左右分離はチャンネル間に依存がなく、読出し後の更新順を保つ。

## flanger `1b7541c6ec95b595bc0ba671f921b9ae7a1cc3ea`

現在writeへの先行storeは最小遅延>1で参照されず、後段feedback書込みが残る。長時間LFOと境界比較を別途保存。

## phaser `f9ef5740a6f660fb27c01cb6b6e37436cde736e8`

左右の入力を先に保持し、更新前の段状態からwetと次状態を算出。π/Fsの保存で追加のState容量を持たない。

## eq `eb30b65a605815c65a153a9eedb61a228a03b930`

各Gain/Frequencyの依存だけをcache更新。Fs変更は両cacheを再構築。左右の積分器の添字転置は更新とresetで一貫。Midのm0=1,m2=0を省略。

## compressor `1032100901cc855a327de29f34d7c3e709cb8779`

元のlog10とlower_gain/curve/時間係数を保持。無音早期returnはrelease履歴の更新後で、乗算によりDAZ時の出力無音を維持。

## limiter `1ec5ce2886d53c98da14375e97b3410cd3e5eaa8`

queue長256と検出窓241を分離。u32 frameのwrap差は有効要素が直近241に限られるため一意。sample遅延240と平均窓241は変更しない。

6種類のSynthState配置変更は、宣言順とFXフィールド位置だけを変更する。所有権、Box確保の時点、保存形式、DSP更新順は維持する。性能採否はこのレビューだけでは決めず、全425条件の独立比較で行う。
