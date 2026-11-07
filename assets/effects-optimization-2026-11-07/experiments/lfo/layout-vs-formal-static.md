# 配置探索と正式round2の静的照合

比較対象はChorus・Flanger・Phaserのhot-order探索版とround2固定版。計時は行わず、生成ソースと既存バイナリを読む。

- crate名、Rust flags、standard_effects生成器、パラメータ設定生成器は一致。
- 標準ハーネス本文はmodule pathを除いて一致。
- Chorus/Phaserの製品ソース差はSynthStateの説明コメント1行。Flangerはそれに先行store削除が加わる。
- SynthesizerとVoiceのnew/generate_sample/generate_samples計18関数は、アドレスとRIP相対参照を正規化すると命令列が全一致。
- 関数位置はChorusが−16bytes、Flanger/Phaserが−32bytes移動した。関数の長さは同じ。

探索では第1案を対照、正式では元draftを対照にしている。配置変更の前後で同じ演算列でも命令アドレスが動くため、探索での短縮を配置の一般的な効果と断定できない。次候補は固定レイアウトの細工を増やさず、Clipper=Noneかつ全体FXがOffの系列区間で最後の分岐を区間外へ出し、サンプルごとの実処理を減らす。

対応するsourceは `../shared/bypass-series/chorus/synth.rs`、生成・build登録・波形比較は同directoryに保存する。元版はround2、50個の標準条件の全6秒波形はビット一致した。速度の採否は別の固定計画で判断する。
