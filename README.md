# raycast-gitinit

Raycast Extension（TypeScript）。ghq 管理ディレクトリ配下にローカル Git リポジトリを対話的に作成する。

## 概要

`ghq root` 配下の `<hostname>/<org>/<repo>` 構造に沿ってリポジトリを作成する。hostname と org は既存のディレクトリ一覧から動的に取得して Dropdown で選択できる。GitHub 等のリモート作成は行わず、ローカルのみで完結。

## 前提条件

- macOS
- [ghq](https://github.com/x-motemen/ghq) がインストール済み
- [git](https://git-scm.com/) がインストール済み
- [Raycast](https://www.raycast.com/) がインストール済み
- Node.js 20+

## セットアップ

```bash
# リポジトリを clone
git clone <this-repo>
cd raycast-gitinit

# 依存インストール
npm install

# Raycast で開発モード起動
npm run dev
```

Raycast から `Create Local Git Repo (ghq)` で検索して実行する。

## フォーム入力

| # | フィールド | 型 | 説明 |
|---|-----------|-----|------|
| 1 | Hostname | Dropdown | `ghq root` 直下のディレクトリ一覧から動的取得 |
| 2 | Org / Owner | Dropdown | 選択した Hostname 直下のディレクトリ一覧から動的取得 |
| 3 | Repository Name | TextField | リポジトリ名（英数字、`.`、`-`、`_`） |
| 4 | Create initial commit | Checkbox | 初期コミットを作成するか |
| 5 | Open After Create | Dropdown | `None` / `Finder` / `VS Code` |

### 依存 Dropdown

Hostname を変更すると Org / Owner の候補が自動更新される。

### 入力例

| Hostname | Org / Owner | Repository Name | 作成先 |
|----------|-------------|-----------------|--------|
| `github.com` | `ikedaosushi` | `my-app` | `~/ghq/github.com/ikedaosushi/my-app` |
| `ikedaosushi-github.com` | `ini-inc` | `my-app` | `~/ghq/ikedaosushi-github.com/ini-inc/my-app` |
| `ini.backlog.jp` | `avio` | `my-app` | `~/ghq/ini.backlog.jp/avio/my-app` |

## 処理内容

1. `ghq root` を取得し、hostname 一覧をロード
2. Hostname 選択に応じて org 一覧をロード
3. Submit 時にバリデーション
4. ディレクトリ作成（既存の場合はエラー）
5. `git init` + `git branch -M main`
6. `README.md` 生成
7. `.gitignore` 生成（`.DS_Store`, `.idea/`, `.vscode/`）
8. 初期コミット作成（選択時のみ、失敗してもリポジトリ作成は成功扱い）
9. Open After Create に応じて Finder / VS Code で開く

## 生成されるファイル

### README.md

```markdown
# <repo名>
```

### .gitignore

```
.DS_Store
.idea/
.vscode/
```

## エラーハンドリング

| 状況 | 動作 |
|------|------|
| `ghq` コマンドが見つからない | Toast でエラー表示 |
| hostname ディレクトリが存在しない | Toast でエラー表示 |
| リポジトリ名が不正 | フォーム上にインラインエラー表示 |
| ディレクトリが既に存在 | Toast でエラー表示 |
| 初期コミットが失敗（user.name 未設定等） | リポジトリは作成済み、Toast で commit 失敗を通知 |
| VS Code が見つからない | Finder にフォールバック |

## プロジェクト構成

```
.
├── package.json
├── tsconfig.json
├── raycast-env.d.ts
└── src/
    ├── create-local-git-repo.tsx   # メインコマンド（Form UI）
    └── utils/
        ├── exec.ts                 # シェルコマンド実行
        ├── ghq.ts                  # ghq ディレクトリ操作
        └── git.ts                  # Git 操作
```

## 開発

```bash
# 開発モード（Raycast にホットリロードで反映）
npm run dev

# ビルド
npm run build

# Lint
npm run lint
npm run fix-lint
```

## ライセンス

MIT
