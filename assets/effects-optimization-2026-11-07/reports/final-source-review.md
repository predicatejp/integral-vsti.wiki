# 最終確認へ進めるソースのレビュー

対象commitはround4/heads.jsonとfinal-source-size.jsonへ固定。Delay/EQ/Flangerは元draftを維持する。

- Reverb：2冪リングのvalidはcapacityまで許可し、最長遅延==capacityを保持。8列を読んでから書く。資源上限16MiBとprepare失敗時の旧状態を維持。Padé引数は実設定範囲で正のfeedbackを保つ。
- Chorus：i32換算は2^20履歴上限内。LFO左右処理の更新順を維持し、読出し後に更新する。
- Phaser：左右の入力を先に保持し、更新前の段状態からwetと次状態を算出。π/Fsを保持して毎回の除算を除く。
- Compressor：元のlog10、lower_gain、curve、時間係数を保持。無音の早期returnはrelease履歴更新後で、sample * 0によりsigned zero/DAZを扱う。極小Kneeの参照出力も別途照合した。
- Limiter：queue容量256と検出窓241を分離。u32 frameの差は直近241要素のため折返しでも一意。遅延240と平均窓241を維持する。

Reverb/Chorus/Phaserの短縮ループは、Clipper=Noneかつ全体FX-Offのサンプル系列だけへ適用。previous_dryとprevious_master_gainを更新し、dry * previous_gain + 0.0で元の時間対応とゼロの符号を保持する。1サンプル経路・クリッパー遷移・FX-Onは既存経路を使う。最終425条件の起動直後・測定区間のWave照合を通した。

SynthStateのC順・FX末尾化は所有権、確保時点、履歴の更新順を変えない。パラメータ換算の置換は全て撤回し、従来の保存・復元式を保持する。追加のruntime依存はない。

性能の採否は静的レビューだけで決めず、固定した全425条件で比較する。

- delay: `de8708e21f2f138f10826a200f1f60a028b159ad`
- reverb: `b9fb5bb590c7f017781e0f83be8aafe9ce371877`
- chorus: `a6247d3d58a432e742227c431704f7d0c4c2c1fa`
- flanger: `a4aa3ead8f1e095fea73a246b6d4e909153adea6`
- phaser: `b0f027a36ecff13028a90b53da1a0ac2beae4e8f`
- eq: `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d`
- compressor: `195411ef12caccae0d6f8dad9edf652c52ad1e40`
- limiter: `b38b50366e6b18d84c26bd053df2bfe69b8bd79b`
