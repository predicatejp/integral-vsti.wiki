# Reverb/EQの探索図

- [Gain操作時の指数関数](eq-batch-01-audio.png): Gainのexp2と範囲限定Padéを、元draftから独立に比較。
- [Shelfのsqrt(A)キャッシュ](eq-batch-02-audio.png): sqrt(A)を保持しAを二乗で得る案。元draftからの値であり、既存キャッシュ案との差は別表の対応を参照。
- [積分器の等価式](eq-batch-03-audio.png): v2=s2+g*v1、さらにv1を集約した等価式。命令数の削減と速度差を分けて評価。
- [初期候補の規定準拠再測定](reverb-batch-04-audio.png): 初期5候補の同じbinaryを、10ブロック・200 ms以上と最低1周のburn-in・5秒クールタイムで再比較。
- [初期候補の規定準拠再測定](eq-batch-04-audio.png): 初期5候補の同じbinaryを、10ブロック・200 ms以上と最低1周のburn-in・5秒クールタイムで再比較。
- [初期候補の診断記録](reverb-batch-05-audio.png): 2秒クールタイムの旧診断。採否の根拠から除外し、後の同一binary再測定と分けて保存。
- [初期候補の診断記録](eq-batch-05-audio.png): 2秒クールタイムの旧診断。採否の根拠から除外し、後の同一binary再測定と分けて保存。
- [Dampingの指数計算](reverb-batch-06-audio.png): DampingにもPadéを使った独立候補。f64/f32リングと指数キャッシュの交換条件を比較。
- [係数保持・精度・対数換算](reverb-batch-07-audio.png): Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。
- [係数保持・精度・対数換算](reverb-batch-07-parameters.png): Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。
- [係数保持・精度・対数換算](eq-batch-07-audio.png): Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。
- [係数保持・精度・対数換算](eq-batch-07-parameters.png): Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。
- [出力射影と加算順序](reverb-batch-08-audio.png): 二組の符号和へまとめる射影と帰還の加算順序。f32候補も独立に比較。
- [近似式と並列配置](reverb-batch-09-audio.png): Decay二乗回数、FDNループ分割、EQ tan近似と左右状態配置。元draftからの独立候補。
- [近似式と並列配置](eq-batch-09-audio.png): Decay二乗回数、FDNループ分割、EQ tan近似と左右状態配置。元draftからの独立候補。
- [8本の履歴管理の共有](reverb-batch-10-audio.png): 共通の2の冪リングをf64/f32で比較。遅延長と初回到着は同じ。
- [共通リング上の二乗回数](reverb-batch-11-audio.png): 共通リングとDamping Padéを組み合わせ、Decayの縮小率を8/4へ変更した候補。
- [Padé[3/3]/4とPadé[2/2]/8の直接選択](reverb-pade-direct.png): 同じf64共通リングの係数式だけを比較。3比較のHolm補正で追加短縮が明確でなく、精度余裕の大きい3/3を選択。
- [全候補の通常音声・急変・尾部誤差](reverb-accuracy-all.png): 各候補の記録した条件中の最大値。参照は元draft。丸印は全区間、×印は尾部全区間。極小の1秒窓は別図で基準RMSとともに扱う。exactは観測差0。
- [全候補の通常音声・急変・尾部誤差](eq-accuracy-all.png): 各候補の記録した条件中の最大値。参照は元draft。丸印は全区間、×印は尾部全区間。極小の1秒窓は別図で基準RMSとともに扱う。exactは観測差0。
- [共通リングのメモリ交換条件](reverb-memory.png): 共通cursor/validによる短縮と引き換えに、全列の容量を揃える。履歴のbytesのみをMiBへ換算し、State全体の大きさとは区別する。
- [f32の極小尾部と相対誤差](reverb-f32-long-tail.png): 全27条件・3240窓を表示。−80 dBを超える304窓で最も大きい参照RMSも−549.07 dBFSだった。通常区間の誤差と極小分母で拡大する比を区別する。
- [命令数削減と処理時間の違い](reverb-assembly.png): 命令数とコードサイズを図示。速度は対応する計時図で判断し、この図だけから高速化を断定しない。
- [命令数削減と処理時間の違い](eq-assembly.png): 命令数とコードサイズを図示。速度は対応する計時図で判断し、この図だけから高速化を断定しない。
- [強減衰での係数絶対誤差と相対誤差](reverb-coefficient-error.png): 各式の同じ指数域100万区間を走査した保存値。強減衰では係数自体が小さいため、係数の相対誤差だけで音声誤差を判断せず、絶対差と音声比較を併用する。
- [225設定での帰還誤差の拡大](reverb-grid-accuracy.png): 各T60で、記録したFs・Damping・Sizeのうち最大となる誤差を表示。図の最大値だけでなく全225条件のCSVを保存している。
- [対数軸の等価換算](parameter-conversion-error.png): 追加パラメータを正規化値100001点で比較した最大相対差。音声RMS誤差や処理時間とは単位を分けて示す。

全計時バッチをcoverage.jsonへ対応付けた。各図の入力ファイルとPNG SHAはmanifest.jsonに保存する。
