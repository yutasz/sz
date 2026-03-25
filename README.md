# sz — URL Shortener + Analytics

短縮URLの作成・管理と、クリック数などのアナリティクスが見られる個人用ツール。
GitHub Pages + Supabase で完全に無料で動作します。

## セットアップ

### 1. Supabase プロジェクト作成

1. [supabase.com](https://supabase.com) でアカウント作成・プロジェクト作成
2. **SQL Editor** を開き、`supabase/schema.sql` の内容を貼り付けて実行
3. **Authentication → Users** から「Add user」でアカウントを作成（自分用）

### 2. config.js を設定

**Project Settings → API** から以下をコピーして `config.js` を編集:

```js
window.SZ_CONFIG = {
  supabaseUrl: "https://YOUR_PROJECT.supabase.co",
  supabaseKey: "eyJhbGc..." // anon/public キー
};
```

> **Note:** anon キーはクライアントに公開されますが、RLS (Row Level Security) により
> 認証なしではリンク作成・削除・クリックデータ閲覧ができない設計になっています。

### 3. GitHub Pages の有効化

**Repository Settings → Pages** で `main` ブランチのルートを公開。

### 4. commit & push

```sh
git add config.js
git commit -m "Configure Supabase"
git push
```

## 使い方

| URL | 説明 |
|-----|------|
| `https://your-site.github.io/sz/` | ダッシュボード（要ログイン） |
| `https://your-site.github.io/sz/?c=abc123` | 短縮URL（リダイレクト） |

### ダッシュボード

- **URL入力 + 短縮** → 6文字ランダムコードで短縮（カスタムコードも可）
- **クリック数** → 各リンクの総クリック数が一覧表示
- **アナリティクス** → クリック数をクリックで詳細表示（グラフ・流入元・履歴）

## 技術スタック

- **Frontend**: Vanilla JS, Tailwind CSS, Chart.js (すべて CDN)
- **Backend**: Supabase (PostgreSQL + Auth + REST API)
- **Hosting**: GitHub Pages

## データ構造

```
links    : short_code, long_url, title, created_at
clicks   : link_id, clicked_at, referrer, user_agent
```

## セキュリティ

- リンク作成・削除は認証ユーザーのみ (Supabase Auth)
- クリック追跡は匿名可能 (anon key で INSERT)
- クリックデータ閲覧は認証ユーザーのみ
