# 最適化実験の再現資料

アーカイブは全候補のソース、測定計画、順序と生値、統計、音声差、図、生成コードを保持する。`round1`および後続の`round*`も同じ構成で格納する。音声入力などの`.f64`はデータとして保持する。

ソースのライセンスと上流表示は`LICENSE`、`COPYRIGHT`、`THIRD_PARTY_NOTICES.txt`、`licenses/`へ同梱する。

## 公開原本の照合と作業コピー

Python 3.10以降とGitを使用する。展開した公開原本で次を実行する。

```sh
python3 harness/bootstrap_experiments.py --verify-only
git clone https://github.com/predicatejp/sample-vsti.git ../project
python3 harness/bootstrap_experiments.py \
  --project-repo ../project --destination ../experiment --fetch-missing
```

公開原本はそのまま保持し、別の作業ディレクトリへコピーする。機械固有の実験rootは`@EXPERIMENT_ROOT@`へ置き換えてあり、作業コピーで選んだrootへ復元する。GUI検証ログ等の外部依存パスは、必要に応じて`--path-root X11_ROOT=/your/x11/root`のように役割名で指定できる。

`publication-manifest.json`の`measured_sha256`はパス置換前の実測ファイルの指紋、`published_sha256`は公開アーカイブ内の指紋を示す。生の計時値や測定時のソース指紋は保持する。作業ディレクトリへ置換し直したテキストは、異なる絶対パスになるため元の指紋と一致するとは限らない。公開原本を先に照合し、ローカルの変換後指紋は`reproduction/local-restoration.json`へ記録する。

## 本体ソースと大きいテーブル

`before/<effect>`、`after/<effect>`、`round*/source/<effect>`は`reproduction/source-snapshots.json`にcommitとtreeを記録する。元のGit commitが取得できれば`git archive`で取り出す。取得できない途中版は、公開mainに含まれる基準commitのtreeへ同梱のbinary patchを適用する。いずれも`git write-tree`の結果が記録したtree IDと一致することを必須とする。大きい既存波形テーブルはGitから復元されるため、アーカイブへ重複同梱しない。

作業コピーには、生成スクリプトによる`git rev-parse HEAD`照会のため、検証したtreeを指すローカルcommitを作る。これは測定時の履歴を作り直したものではない。実測commit IDは元の登録JSONで確認する。

## 実験の実行

使用したRustのバージョンとコンパイルflagsは各測定計画・生成スクリプトにある。正式スイートの生成器は`harness/standard_effects.py`、単体は`harness/unit.py`、ブロック単位の無作為順・burn-in・クールタイム・対応検定は`harness/paired.py`にまとまっている。初回は`harness/formal_audit.py`、最終候補は`harness/audio_audit.py`で音声を照合し、`harness/plot_formal.py`が図を生成する。個別候補は対応する`experiments`内のREADME・report・生成器を使う。

SciPy・NumPy・Matplotlibは検証用Python環境へ導入する。本体の`benchmarks/requirements.txt`も確認する。計測は専用CPUへ固定し、同時の重い処理を止め、`perf.lock`を共有して直列化する。計画に記録されたseed・ブロック数・burn-in・測定区間を維持する。パラメーターの候補探索と、採用候補の正式全体比較を区別する。

## 統計の再生成と別環境での再測定

保存した生値から統計を再生成する場合は、作業コピーで `python3 harness/paired.py round2/plan.json round2/formal --analyze-only` を実行する。公開原本にある計画・生値・指紋を保持し、生成した統計を照合する。

別環境で再測定する場合は、登録したソースと設定から生成器でバイナリを再構築し、新しい測定計画へそのSHAを記録する。コンパイラーや絶対パスが異なるとバイナリSHAも変わり得る。元のバイナリSHAを新しい値で上書きせず、測定区間・条件・ブロック数・無作為化・音声監査を維持した別の測定記録として保存する。`prepare_round2.py`の固定SHA確認は今回の測定に別のソースやバイナリが混ざるのを防ぐためのものである。

## 最終アーカイブの作成

全測定を完了し、各本体snapshotをcommitした後に、研究rootで実行する。

```sh
python3 harness/preflight_publication.py
python3 harness/archive_experiments.py --output ../reproduction-final.tar.gz
```

ソースsnapshotがdirty、固定headと不一致、未分類の個人パスを含む場合は作成を停止する。実行ファイル、object、Git metadata、build cache、実行用lock、作業連絡用checkpointは除く。各ファイルの公開指紋を含むmanifestも、アーカイブと同名のsidecarへ出力する。アーカイブ内の相対パス・権限・時刻を一定にして、同じ入力から同じ圧縮ファイルを生成する。
