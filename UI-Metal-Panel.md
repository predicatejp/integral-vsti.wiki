# 金属パネルGUIと描画の再利用

[音源仕様・操作](Instrument-Reference#gui) · [素材生成と開発](Development#gui素材と描画)

実装: [`0a6434e`](https://github.com/predicatejp/integral-vsti/tree/0a6434e859021aa4bc266cc6273cdb8115c2917d)。

## 外観

1076×768 pxの金属板へ、銀面と黒い外周を持つノブ、緑色LCDの選択欄、黒いラバー製ボタンを配置する。ロゴとグループ境界は浅い彫り込みとして描く。照明は上側に揃え、ノブとボタンの影は下方向へ落とす。

![通常画面](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/gui-panel.png)

[選択状態](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/gui-choices.png) · [操作中](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/gui-overlay.png)

Master VolとPanはそれぞれ4.8物理px左へ移し、Limiterとの間隔を24pxとする。Offのエフェクトスロットでは薄いロゴ・Mix・区切り線を残す。Mixは0位置の表示専用で、各エフェクトの保存済みMixは保持する。

素材はPythonプログラムから生成し、生成済みRGB/RGBAをプラグインへ埋め込む。SVG原版は`artwork/`、生成器は`scripts/textures/`に置く。ノブやロゴは等倍、LCDとボタンは外周を固定する9分割で描く。

## 固定表示と動的表示

| 順序 | 内容 | 更新条件 |
| --- | --- | --- |
| 固定背景 | 金属板、ロゴ、ノブ本体と影、目盛り、ラベル、彫り込み線 | 配置・Off状態・画像寸法の変化 |
| 動的ノブ | 黒い指針と緑色の発光弧 | ノブごとの整数tick・位置・表示倍率の変化時にメッシュを生成 |
| 固定前景 | Offの50%背景合成、LCD、ボタン、メーターの未点灯面 | 固定背景と同じ条件 |
| 動的前景 | 選択文字、ボタンの押下・点灯、メーター、オーバーレイ、ポップアップ | 表示状態の変化 |

2層に分ける理由は、Offの背景合成をノブの指示部より後、LCDの選択文字より前に保つため。個々の部品を別々に半透明にして影が透けることを避ける。押下中は固定面の未押下ボタンと影を消してから、下へ1px移動した面を描く。

固定面はRGBA8のGPU画像として保持し、画面更新時に再利用する。1076×768 pxの2枚で約6.3 MiBを使用する。FBOを利用できない場合は同じ固定メッシュを保持して描く。フォント画像の寸法が変わったときは、固定文字のUVも更新する。GL資源は画面ごとに所有し、その画面のGLコンテキストが有効な間に作成・解放する。

`FixedDisplay`が固定図形の記録と動的前景の順序を管理し、`Surfaces`がGPU画像を管理する。`KnobIndicators`は値ごとの指示部を保持する。操作判定とVST3の編集通知は既存の経路を使う。静止中は継続的な再描画を要求せず、値・メーター・入力の変化時に描く。

## 検証

- RustのGUI関連5テストとClippy、Windows MSVC向けコンパイル検査。
- SDKヘッダーを使うABI検証：100インスタンス、float32/64、ノート、保存復元、ライフサイクル。
- Linuxの実ウィンドウで全134コントロールの操作、編集通知、カーソル復帰、メニュー、全ノブのオーバーレイ境界、Limiterの移動・長押し・取消、メーター、Off表示と再表示。
- OffスロットのMixを操作しても通知や保存値が変化せず、再びエフェクトを選ぶと以前の値が表示されること。
- 素材5種類を生成器から再計算し、埋め込んだデータと一致すること。
- FBO生成を一時的に無効にした版でもGUIとABIを検証。通常版との8画面比較は、実時間で減衰するメーター領域を除きRGB成分の最大差2/255。通常・Off・発音中は画面全体でも同じ上限。
- Limiterと交換矢印の押下を撮影し、上矢印の押下による隣の下矢印領域の変化が0画素であること。Windows MSVCのreleaseビルドも成功。

## 描画コストの比較

比較対象は、同じ金属外観を全描画していたキャッシュ導入前のローカル版と、固定面をGPU画像へ保持する版、固定メッシュだけを保持する版。`main`の旧外観との速度比較ではない。目的は、固定面とノブ指示部の再生成を減らす効果、およびGPU画像化とメッシュ保持の描画コストを区別すること。

測定は実ウィンドウを使い、メーター更新、Master Vol更新、エフェクト種類の切替をそれぞれ繰り返した。各試行は起動から3秒burn-in後に64フレームを測定し、10ブロックで比較順を無作為化、ブロック間に3秒の間隔を置いた。種類切替を毎フレーム行う条件は固定面再生成の費用を見るもので、通常操作の代表値とは区別する。

図形生成とtessellationはUIスレッドのCPU時間で測る。描画全体はUIスレッドCPU時間、ソフトウェアOpenGLのワーカーを含むプロセスCPU時間、wall timeを分けて測る。表示ドライバーはllvmpipeなので、描画全体の値にはCPU上でのラスタライズが含まれる。

環境はIntel Core i9-14900K、Linux、Rust 1.99.1のreleaseビルド、AVX2/FMA、1076×768 px。UIスレッドを論理CPU 2へ固定し、llvmpipeは1ワーカーを使う。Chorus・Delay・Compressorを表示し、Filter=LowPass2、EQ=Onとする。乱数seedは20261115。クールタイムだけで試行間の独立性が保証されるとは扱わず、実行順も無作為化した。

![描画コスト比較](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/ui-cache-performance.svg)

各値は10ブロックの平均。1ブロックの標本は64フレームの平均値とし、個々のフレームを独立した標本として数えない。

| 更新内容 | キャッシュ前・図形CPU | GPU固定面・図形CPU | 削減率 |
| --- | ---: | ---: | ---: |
| メーター | 1.183 ms | 0.577 ms | 51.3% |
| ノブ1個 | 1.175 ms | 0.584 ms | 50.3% |
| 毎フレーム種類切替 | 6.276 ms | 0.955 ms | 84.8% |

| 更新内容 | キャッシュ前・全プロセスCPU | GPU固定面・全プロセスCPU | 削減率 |
| --- | ---: | ---: | ---: |
| メーター | 20.529 ms | 19.208 ms | 6.4% |
| ノブ1個 | 20.459 ms | 19.047 ms | 6.9% |
| 毎フレーム種類切替 | 29.231 ms | 22.926 ms | 21.6% |

対応のある両側t検定（df=9）をSciPy 1.17.1で算出し、全36比較にHolm補正を適用した。JSONには各実装の平均・標準偏差・最小・最大、対応差の平均・標準偏差・95%信頼区間、t値・未補正p値・Holm補正p値を記録する。信頼区間は各比較の95%区間で、同時信頼区間ではない。

定常更新時の描画primitiveは42個から6個へ減った。固定メッシュのみの案は図形生成だけではさらに短いが、定常表示の全プロセスCPU時間はGPU案より長い。毎フレームの種類切替における両案の全プロセスCPU差は有意ではない。通常のメーター更新とノブ操作の結果から、GPU固定面を採用する。

[90実行のブロック平均CSV](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/ui-cache-blocks.csv) · [統計量JSON](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/ui-cache-summary.json) · [条件とソースSHA](https://github.com/predicatejp/integral-vsti/wiki/assets/ui-metal-panel/ui-cache-method.json)

測定版と最終版の差は、押下中のボタンを消す矩形を横2px・縦5pxへ絞った点。3測定条件はいずれもボタン非押下であり、測定経路は同じ。キャッシュ前のスナップショットも含め、比較する描画ソースのSHA256を条件JSONへ記録した。
