# 最終GUI画像の目視確認

確認時刻: 2026-11-07T05:00:25.563196+00:00

8種類×4状態の生成済みPNGを`view_image`で個別に表示した。全32枚で、コントロール・文字・オーバーレイ・点灯表示の画面外への欠けは見られなかった。各PNGのSHA256、サイズ、commit、treeは成果物manifestと一致し、全8種のcommitは公開するHEADと一致した。

| 種類 | 右パネルで確認した項目 | 画像サイズ | 結果 |
| --- | --- | --- | --- |
| delay | Delay mode, Time, Feed, Mix, Beat, Route | 1239×672 | 4状態とも画面内 |
| reverb | Reverb On/Off, Decay, Damp, Size, Mix | 1277×672 | 4状態とも画面内 |
| chorus | Chorus On/Off, Time, Depth, Rate, Mix | 1239×672 | 4状態とも画面内 |
| flanger | Flanger On/Off, Time, Depth, Rate, Feed, Mix | 1239×672 | 4状態とも画面内 |
| phaser | Phaser On/Off, Center, Depth, Rate, Feed, Mix | 1239×672 | 4状態とも画面内 |
| eq | EQ On/Off, Low F, Low G, Mid F, Mid G, Q, High F, High G | 1277×672 | 4状態とも画面内 |
| compressor | Compressor On/Off, Thresh, Ratio, Attack, Release, Knee, Makeup, Mix | 1354×672 | 4状態とも画面内 |
| limiter | Limiter On/Off, Ceiling, Release, Gain | 1238×672 | 4状態とも画面内 |

`panel`は全体配置、`choices`は選択後の表示値、`overlay`はUnison・1の2行表示、`voices`はピークメーターと発音インジケーターを確認した。オーバーレイは左端付近でも背景と2行の文字が収まる。

配置差として、CompressorとLimiterのメーターは既存Master上（およそx=617〜921）にあり、他6種類は拡幅後の画面右端にある。どちらもタイトルバー内に収まる。

最終採否の反映後、Reverb・Chorus・Phaserの12枚を公開する元draftのcommitで再表示し、同じ確認を行った。Limiterはcommit `b38b50366e6b18d84c26bd053df2bfe69b8bd79b`の画像を確認した。

## 各画像の指紋

| 画像 | commit | SHA256 |
| --- | --- | --- |
| `deliverables/gui/delay-gui-panel.png` | `de8708e21f2f138f10826a200f1f60a028b159ad` | `c3323e96dcd734ecc9899a3853c6e850e56403ea7f1a830f843804ba9e57b48c` |
| `deliverables/gui/delay-gui-choices.png` | `de8708e21f2f138f10826a200f1f60a028b159ad` | `c088fd402d5f04d211615faf7cab938e56bd6b45e86379deb7a9e2bcf7dae4b8` |
| `deliverables/gui/delay-gui-overlay.png` | `de8708e21f2f138f10826a200f1f60a028b159ad` | `a31c5661d51c4ded4973982fa5718df8e4dfa0776c5ec6e6082832ff3ba3957e` |
| `deliverables/gui/delay-gui-voices.png` | `de8708e21f2f138f10826a200f1f60a028b159ad` | `aec47d75d603bcc2904cf775d4a1069a65d5be66927e350e2a0ae800a5246373` |
| `deliverables/gui/reverb-gui-panel.png` | `9d68a552eb56928dc6533c0db68ff21ca866c54d` | `83bb2925fff2b67e76a9c75e70f5c2938f87f3530c52c2de3732721dabf0a023` |
| `deliverables/gui/reverb-gui-choices.png` | `9d68a552eb56928dc6533c0db68ff21ca866c54d` | `0458b9b25b2bd1f50352d1face65a8f162aff674a7ecc5d6d43437a0b0469321` |
| `deliverables/gui/reverb-gui-overlay.png` | `9d68a552eb56928dc6533c0db68ff21ca866c54d` | `f0841ecb8e34ca9c3db1a9ebf1c7e3ccb4f34dafdae9e884a2dfc028bbda2670` |
| `deliverables/gui/reverb-gui-voices.png` | `9d68a552eb56928dc6533c0db68ff21ca866c54d` | `2794d8292800c6082114035091c78ab580a99e0fc3ec3052704ff478f7d6c1f1` |
| `deliverables/gui/chorus-gui-panel.png` | `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` | `d8424ca5cf5d9a24de82dcc0f3c0f7922070285dbf5c3f30c7d27e52a37ab60c` |
| `deliverables/gui/chorus-gui-choices.png` | `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` | `4494471b2d493de2c960afcd80f847d4bbdcef1511b90a951feaff1efde82c01` |
| `deliverables/gui/chorus-gui-overlay.png` | `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` | `0f604383ceecad547443d0099284c0e928bf724045784bdf8c87eb7f6a0372e7` |
| `deliverables/gui/chorus-gui-voices.png` | `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` | `5d6e9e6d13ce26c256147ef5d5653d6ac2fc6500e5fa106898c58193dee33c2a` |
| `deliverables/gui/flanger-gui-panel.png` | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` | `8cfc05665acb3786f7a291fe4516ddf0d627f621c5e98e7653d323f2fb19db45` |
| `deliverables/gui/flanger-gui-choices.png` | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` | `06f6c68a9fd1576d97cf719bc4017a00a352ec5a19eb4ea980f015492897c53b` |
| `deliverables/gui/flanger-gui-overlay.png` | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` | `f4ebdecd29534ffae9c35104d8027cb66818a55d46eddb44f61957c41311034b` |
| `deliverables/gui/flanger-gui-voices.png` | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` | `7004bfb6e16960b9ff769155c66039231ead34e0d3dad3d13076d9538fc80073` |
| `deliverables/gui/phaser-gui-panel.png` | `840a80525bc63f3fd16a4462b43c2f11601d0a81` | `2c7b03bbabcd27a9638e678238a106e716c1dd1c608b3bd7d9b28758fee9cce3` |
| `deliverables/gui/phaser-gui-choices.png` | `840a80525bc63f3fd16a4462b43c2f11601d0a81` | `1159a655556a4c10f37d772b0d7f6e5a1e2167057e982b3b23c1edb9b51bd0b0` |
| `deliverables/gui/phaser-gui-overlay.png` | `840a80525bc63f3fd16a4462b43c2f11601d0a81` | `5cfb0efd7d8218f88aaeb02a25cfb48b028ad5a593cda03d1afd56237345ffd4` |
| `deliverables/gui/phaser-gui-voices.png` | `840a80525bc63f3fd16a4462b43c2f11601d0a81` | `b4094cd4d98ca4be08d651f159f1745930f01ec861c19d198b896a8124fb0f2d` |
| `deliverables/gui/eq-gui-panel.png` | `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` | `5d3613d16149b1c9f161280bdedf70dfe4d5c1feb2ee0615e625267f0d2102ab` |
| `deliverables/gui/eq-gui-choices.png` | `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` | `119b3644f2b0c3c323ed9c7f3aea257e37ab2740b1b66e6f9705000ff97b0319` |
| `deliverables/gui/eq-gui-overlay.png` | `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` | `39e2e01fdc7583e13a20534562bdddf07cb679232c21e52281e7350243a08b3a` |
| `deliverables/gui/eq-gui-voices.png` | `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` | `a85e4d50e885a5fb4a424616948b613e4833ba490acfa40f61b29da68f633bc3` |
| `deliverables/gui/compressor-gui-panel.png` | `195411ef12caccae0d6f8dad9edf652c52ad1e40` | `eaae8e383a648238fd075728339fcbd757b933a9d85cf03d219bdd5989ba92c3` |
| `deliverables/gui/compressor-gui-choices.png` | `195411ef12caccae0d6f8dad9edf652c52ad1e40` | `5df9b059eb4ae255f969734cd69dcae4f3ab7daaae4b7ad07c9e5f65faafbd36` |
| `deliverables/gui/compressor-gui-overlay.png` | `195411ef12caccae0d6f8dad9edf652c52ad1e40` | `d62cb59e101b40f2046ae6a1b01fa84c6073101a95e3621e64e21a216132e80a` |
| `deliverables/gui/compressor-gui-voices.png` | `195411ef12caccae0d6f8dad9edf652c52ad1e40` | `7dcbf13c5ab220286a726986e354134eb4a73030f0e1e36a3fa8d0bdb64178b1` |
| `deliverables/gui/limiter-gui-panel.png` | `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` | `0378bb602ebf1791ddd794a184990f21d701b668f5e9c17df125522b3c67d56b` |
| `deliverables/gui/limiter-gui-choices.png` | `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` | `ec39a1754a7c32aa44613f7d16b64be812cba8cb0cb55ddc9e3f52e2a20395fb` |
| `deliverables/gui/limiter-gui-overlay.png` | `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` | `dc6d2513b7b07a5568cd10ce8722b8e9175abdde359631ae337257f1eeec9e69` |
| `deliverables/gui/limiter-gui-voices.png` | `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` | `1361732ccff88233b0454fcd1b75ade7a3320f3163924a9a0bb5515d05f0903f` |

各画像の寸法・ファイルサイズ・確認所見は[JSON](final-gui-review.json)に記録した。
