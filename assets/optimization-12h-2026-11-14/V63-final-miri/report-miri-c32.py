import json,pathlib,sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=pathlib.Path(sys.argv[1])
names=[('Integer cast','generated_table_positions_fit_fast_integer_conversion'),('SSE2 pairs','paired_unison_matches_scalar_cells_and_crossfades'),('Single oscillator','single_voice_path_preserves_samples_and_state_at_changes'),('ADAA cells','all_primitive_tables_include_the_endpoint_cell'),('Phase endpoints','folded_lookup_covers_valid_phase_endpoints'),('Shared cutoff','shared_cutoff_series_preserves_prepared_and_modulated_audio')]
rows=[json.loads((r/'results'/f"miri-c32-{n}{'-no-extra-rounding-error' if label in ['Shared cutoff','Integer cast'] else ''}.json").read_text()) for label,n in names]
assert all(x['returncode']==0 for x in rows)
assert len({x['source_commit']for x in rows})==1
sha=rows[0]['source_commit']
(r/'results/miri-c32-summary.json').write_text(json.dumps(rows,indent=2)+'\n')
fig,ax=plt.subplots(figsize=(7.5,3.5));values=[x['elapsed_seconds']for x in rows]
ax.barh([n for n,_ in names],values,color='#24769c');ax.invert_yaxis();ax.set_xlabel('Wall time per selected Miri test (s, logarithmic axis)');ax.set_xscale('log');ax.set_title('C32 DSP memory-safety validation: 6 tests passed')
for i,v in enumerate(values):ax.text(v,i,f' {v:.2f}',va='center')
ax.set_xlim(1,max(values)*1.6);ax.spines[['top','right']].set_visible(False);fig.tight_layout();fig.savefig(r/'results/miri-c32-times.svg');plt.close(fig)
text=f'''# 最終DSP差分の重点Miri検証

検査時の記録IDは`{sha}`。公開用最終コミット`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`のOscillator・Voice・Envelope・Filter・Volumeは検査時のソースと同一である。[検査対象モジュールのmain差分](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/review-c32-voice.diff)を保存した。追加されたSSE2の読出し・直接出力・1発振器専用入口・ADAAセル・Voice間のカットオフ共有を、実際のソースを読み込む依存なしの外部crateで検査した。**6テストすべて成功**した。

![Miri検証時間](assets/miri-c32-times.svg)

| 検証 | 実行時間（秒） | Miri追加丸め誤差 |
|---|---:|---|
'''
for (label,_),row in zip(names,rows):text+=f"| {label} | {row['elapsed_seconds']:.2f} | {'無効（既存project設定）' if row.get('miriflags') else '既定'} |\n"
text+='''
時間は`cargo miri test`の実時間であり、測定ロックの待機時間を除く。テスト間でロックを解放し、CPU16〜31へ固定した。toolchainは`nightly-2026-10-18`（rustc 1.101.0-nightly、コミット8006091eb71ae7d9e9bccb66c6122c9d68af4466、LLVM23.1.4）。

## 再現

最終PRのコミット`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`をcheckoutしたディレクトリを`integral-vsti`、その隣の検証ディレクトリを`miri-check`とし、次のmanifestを用意する。検証用のDSP実装は複製せず、checkout内の固定スイートが参照する製品モジュールを使う。

```toml
[package]
name = "integral-dsp-safety-validation"
version = "0.0.0"
edition = "2024"

[lib]
path = "../integral-vsti/benchmarks/standard.rs"
```

以下の各テスト名を`TEST`に指定する。

```sh
MIRIFLAGS=-Zmiri-no-extra-rounding-error cargo +nightly-2026-10-18 miri test --manifest-path miri-check/Cargo.toml "$TEST" -- --exact --test-threads=1
```

'''
for row in rows:text+=f"- `{row['test']}`\n"
text+='''
SSE2テストは全帯域とクロスフェードを対象に、Miriでは0・1と対称性の折返しを含む5位相点を調べる。通常のCPUテストでは1025点を維持する。SINGLEテストは全波形、レート・周波数・ノート・位相モードの切替、消音中の状態更新を調べる。共有cutoffテストは長さ0/1/7/31/32、準備済み・Glide・位相変調経路を通り、`cfg(test)`でLinux上でもWindowsに使う共有入口を実行する。
'''
text+='''
## 数学関数の非決定的丸めと検証条件

共有cutoffの初回検査では、既存`check-miri.sh`の`-Zmiri-no-extra-rounding-error`を外部検証コマンドへ指定し忘れ、波形のビット一致assertが失敗した。初回のコマンド・失敗ログ・実行時刻を保存し、同じテストを既存のflag付きで再実行した。ソースとassertは変更していない。

Miriは、精度が保証されない浮動小数点演算に追加の丸め誤差を与える。このflagはその追加分を止める設定である。[Miri公式説明](https://github.com/rust-lang/miri#miri--z-flags-and-environment-variables)

独立した小プログラムで同じ入力を64回評価すると、既定設定の`powf`・`tan`は各9種類・8 ULP幅の結果になり、flag付きではそれぞれ1種類・0 ULP幅になった。基本乗算は両設定とも1種類だった。共有前後で数学関数を呼び出す回数が変わるため、追加される誤差を有効にしたまま独立した呼び出し結果のビット一致を要求することは、この検証の目的に適合しない。メモリ安全性の検査と実機での音声比較は個別に記録する。

記録は`miri-float-probe.json`、`miri-float-probe-default.txt`、`miri-float-probe-no-extra-rounding-error.txt`、初回の`miri-c32-shared_cutoff_series_preserves_prepared_and_modulated_audio.json/.txt`、再実行の同名`-no-extra-rounding-error.json/.txt`へ保存した。

最終C36（`e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80`）のOscillator・Voice・Filter・Envelope・Volumeと本検証対象の差分はない。重点Miriスクリプトは古いテスト名を修正し、SSE2の2ユニゾン・SINGLE専用経路・ADAAセルの3項目を追加した。
'''
text+='''
## 変更位置maskの既存Miri記録との照合

`ParameterChanges`の16値単位SSE2実装について、B3 `105421e29fd8b312b0c476fbb6bdd167249c60fe` の既存Miri検証記録を再利用した。検証プログラムは134位置それぞれへ0.5・−0・NaN・Infinityを置き、全位置のcontainsと全範囲anyをスカラーの比較結果と照合して成功している。

C36の`new`・`contains`・`any`は、このprobeの16値版とメソッド本体のテキストが完全一致する。追加された`words`は保持している3個のu64を値として返す安全なアクセサである。`miri-mask-c36-source-audit.json`に各メソッドと検証sourceのSHA-256、`parameter-mask-miri.log`に旧実行ログを保存した。

| 安全性の対象 | 対応する検査 |
|---|---|
| ParameterChangesのSSE2読出し・比較・pack | B3既存Miri＋C36との本体一致照合 |
| ユニゾン2本のSSE2係数読出し・出力store | SSE2 pairs |
| 準備済み生成・SINGLE経路の参照と状態更新 | Single oscillator |
| 通常波形の整数castと表の先頭・中間・終端 | Integer cast |
| ADAAの整数cast・周期折返し・48Bセル | ADAA cells / Phase endpoints |
| 共有cutoffの32sample配列と系列境界 | Shared cutoff |

マスクの検査を再実行する代わりに、既存成功記録と最終本体の一致を確認した。所要時間の図は今回実行した6項目の実測値である。
'''
(r/'reports/V63-final-miri.md').write_text(text)
print(json.dumps({'tests':len(rows),'total_seconds':sum(values),'source':sha}))
