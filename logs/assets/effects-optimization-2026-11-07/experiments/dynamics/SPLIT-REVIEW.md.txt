# Synthのパラメーター配送を2群へ分ける案の静的レビュー

対象は `experiments/shared/verified-split/compressor/synth.rs`。追加FXの正規化値34以降と、音源・Masterの0〜33を比較し、FXだけが変わる場合はVoiceへの設定配送を省く。

この案は比較結果のローカルboolを2個追加するだけで、新しい永続state、cache、ルーティング用の抽象層を導入しない。Compressorの設定更新をVoiceの設定配送より前へ移しても、その間にサンプル処理がなく、減衰履歴はVoice/Clipperから独立している。On/Off・Master・Clipper・Voice設定が同時に変わる場合も、次のサンプルが見る最終設定は同じになる。入力が変わったかを返すboolも全設定の変更を反映する必要がある。

比較を再利用したまま短くするなら、次の形も候補となる。

```rust
let effect_changed = values[34..] != self.state.parameters[34..];
if effect_changed {
    self.state.compressor.set_parameters(
        parameters::compressor(&values),
        self.state.sample_rate,
    );
}
if values[..34] == self.state.parameters[..34] {
    if effect_changed {
        self.state.parameters = values;
    }
    return effect_changed;
}
// 以後は既存のMasterとVoiceの配送。
```

これにより `source_changed` と冒頭の「両群とも未変更」の分岐を省ける。全設定が未変更なら配列のコピーを行わずfalse、FXだけが変わるならFXを反映して配列を保存しtrue、音源設定が変わるなら既存の配送へ進む。

FXをここで適用済みなら、既存Master専用shortcutの比較も `values[14..] == previous[14..]` から `values[14..34] == previous[14..34]` へ限定できる。これによりMasterとFXだけが同時に変わる場合もVoice配送を省ける。Master倍率と、Off時の直前Master倍率・Dry履歴の更新順序は変更しない。

これらは読み取りから導いた等価な短縮候補である。部分配列の比較順と分岐順が変わるため、性能は静的な行数だけで決定できない。既存の通常オートメーション・複数設定同時変更・Off切替を含む音声比較と、対応付き速度比較を経て採否を判断する。
