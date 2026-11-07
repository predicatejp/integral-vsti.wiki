# Wiki添付ファイルへのブラウザ経路

画像・CSV・ZIPなどへの公開リンクは、`https://github.com/predicatejp/sample-vsti/wiki/assets/...` に揃える。Wiki本文とPRの双方で同じ絶対URLを使い、最初の取得をGitHub.comの認可経路へ通す。署名URLや認証値を文書へ埋め込まない。

## 確認した挙動

- 本Wikiの既存PNGは、raw.githubusercontent.comへの認証ヘッダー付きGETで200、匿名GETで404だった。これはファイルの存在とAPI認証での取得を確認する結果である。
- GitHub Markdown APIへリポジトリcontext付きでraw Wiki PNGを渡すと、生成された`img src`は元のraw URLのままだった。APIの認証情報が画像URLへ追加される動作はなかった。
- 公開Wikiの`https://github.com/<owner>/<repository>/wiki/<画像の保存パス>`をGETすると、raw Wiki URLへ302、その先で200・`image/png`を取得した。先頭8bytesはPNG署名`89504e470d0a1a0a`と一致した。
- 同Wikiの画像説明ページは、実際のHTMLでも画像の相対パスを`img src`へ指定していた。この相対指定はブラウザで上記GitHub.comのWiki asset経路へ解決される。
- 公開WikiのPDFも`/wiki/<ファイルの保存パス>`から302→raw→200だった。MIMEは`application/octet-stream`、先頭は`%PDF-1.7`だった。画像以外のバイナリにも同じ入口が存在する。

`/wiki/_raw/...`や`/wiki/raw/master/...`はこの検証で目的のファイルへ到達しなかった。`/wiki/<保存パス>`への`?raw=true`追加は不要だった。

## 一次資料と判断の範囲

[GitHub公式の画像記法](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#images)は、リポジトリ内画像に相対リンクを推奨し、private画像の閲覧には読み取り権限が必要と説明している。[Wiki編集の公式説明](https://docs.github.com/en/communities/documenting-your-project-with-wikis/editing-wiki-content#adding-images)も、Wikiへの画像埋め込みを扱う。

公開WikiのPNGとPDFについてGitHub.comの実際のrouteを確認した。CSV・ZIPも保存パスを保った同一origin URLへ統一する。

raw URLへの認証GET成功と、ログイン済みブラウザでの画像表示は異なる検証である。今回の証拠は、公開Wikiの同一origin route、実際の画像HTML、private rawへの認証取得である。privateブラウザの最終描画はGitHubのログインセッションと閲覧権限による認可に依存する。同一origin化はこの認可入口を利用するための選択であり、raw認証GETをブラウザ描画成功と読み替えない。
