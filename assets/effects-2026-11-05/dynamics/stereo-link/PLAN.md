# DX04: RMS検出とstereo linkの順序

## 課題

初回Max-linkは瞬時powerのmaxを先に選び、その後でRMSを平均する。左右のRMSを別々に計算してからmaxを選ぶ構成とは、相関の違うstereo信号で結果が変わる。

## 比較

IIR RMS / 矩形窓RMSそれぞれについて、max-before、max-after、energy-average、independentを比較。threshold−18dB、ratio4、knee6dB、attack10ms、release100ms、RMS IIR10ms/窓20ms、48kHzを固定。

音響: 1kHzの左右位相差0/45/90/135/180°、左右1000/1000.5Hzによるゆっくりした位相ドリフト、左だけのバースト。平均音量、共通gain変動、左右gain差を保存する。max-afterは左右に独立RMS履歴を持つが、gain smoothingと出力gainは共有する。

理想的な時間平均では、左右90°の同振幅sinのmax-before検出powerはA²(1/2+1/π)、平均後のmaxはA²/2。離散サンプリングと有限RMS時定数による差を実測値として分ける。

CPU: 共通Bass/Pad/Drums×2RMS方式×4linkとbypass3の27条件。3link候補をmax-beforeと比較し18ペアを1族としてHolm補正。音響効果の違いを伴う費用比較。

共通処理の検出部分を前段へまとめ、既存方式の音声/gainが同じかを別試験で確認する。最大値選択の後に片側RMS履歴を他方へ上書きしないよう、max-afterでは左右の検出履歴を保持する。
