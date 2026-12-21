# mountainmouth.xyz の開発と公開

Node.js 22 と pnpm 10.11.1 を使用する。mise 利用時はリポジトリ直下で `mise install` を実行する。
依存関係を変えるときは pnpm で操作し、pnpm-lock.yaml を一緒にコミットする。

| コマンド | 内容 |
| --- | --- |
| `make setup` | ロックファイルに従ってインストール |
| `make run` | Astro の開発サーバーを起動 |
| `make check` | Astro の型検査 |
| `make build` | dist に静的サイトを生成 |
| `make preview` | ビルド後にローカルの Workers で確認 |
| `make workers-check` | 出力確認と Wrangler のドライラン。公開操作なし |
| `make clean` | 生成物を削除。依存関係と Workers の状態は維持 |

## Workers Builds に接続する手順

1. Pages の本番デプロイを維持したまま、Cloudflare で GitHub の `MountainMouth-Inc/mountainmouth.xyz` を Workers に接続する。既存の同名 Worker が別用途なら上書きしない。
2. Worker 名は `mountainmouth-xyz`、本番ブランチは `main`、ルートはリポジトリ直下にする。ビルド環境は Node 22、pnpm 10.11.1 を確認。Pages 固有の変数やリダイレクトがあれば移行前に確認する。
3. ビルドコマンドは `pnpm run build`、デプロイは `pnpm exec wrangler deploy`。プレビューを有効にする場合は `pnpm exec wrangler preview`（wrangler.jsonc の previews 設定を使用）。静的ファイルの場所は wrangler.jsonc の assets.directory に指定済み。
4. workers.dev でトップ、画像、存在しないパスの HTTP 404、/sitemap-index.xml、旧 /about/ と /posts/business/ の遷移先、/fuji.webpを確認する。canonical は本番ドメインを指す。

## 後日の独自ドメイン切り替え

この変更では DNS とルートを設定しない。切り替え前に Pages のドメイン設定、DNS レコード、www の扱いを記録する。
必要に応じて一時 Route `mountainmouth.xyz/*` で本番通信を確認する。この時点では Route を削除すると Pages に戻せる。
ダッシュボードで移行する場合は、対象の Pages CNAME を削除して Pages 側の独自ドメインを解除し、直ちに Worker の Custom Domain に `mountainmouth.xyz` を登録する。短時間の中断があり得る。メール関連のレコードには触れない。
一時 Route があれば解除し、HTTPS と上記の項目を再検証する。Pages プロジェクトは安定するまで保持する。
切り戻す場合は Worker 側の Custom Domain を解除し、記録した Pages の独自ドメインと DNS 設定を復元する。

[Cloudflare 公式移行ガイド](https://developers.cloudflare.com/workers/static-assets/migration-guides/migrate-from-pages/)
