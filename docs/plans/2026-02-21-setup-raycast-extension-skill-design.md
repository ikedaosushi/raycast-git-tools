# Setup Raycast Extension Skill Design

## Overview

Raycast Extension の新規作成をガイドするユーザー共通スキル。ユーザーが「Raycast Extensionを作りたい」と言ったときに自動発動し、要件ヒアリングからプロジェクト作成・動作確認まで一貫してガイドする。

## Skill Metadata

- **Name:** `setup-raycast-extension`
- **Location:** `~/.claude/skills/setup-raycast-extension/SKILL.md`
- **Trigger:** ユーザーが Raycast Extension の新規作成を依頼したとき
- **Type:** コマンド実行ガイド型（ray CLI を活用）

## Workflow

1. **要件ヒアリング** — 1問ずつ確認:
   - Extension名（kebab-case）
   - コマンドタイプ（Form, Detail, List, Grid, MenuBar, AI, No View）
   - Extension の概要説明

2. **前提条件チェック** — `ray` CLI と `node` の存在確認

3. **プロジェクト作成** — `npx @raycast/api@latest create-extension` を実行
   - `--name`, `--title`, `--description`, `--template` オプション指定

4. **アイコン作成** — `assets/` に Extension の内容に合ったアイコン（PNG/SVG）を生成

5. **依存関係インストール** — `npm install`

6. **動作確認** — `npm run dev` で開発サーバー起動確認

7. **完了報告** — ディレクトリ構成と次のステップを案内

## Approach

コマンド実行ガイド型を採用。Raycast公式CLIを活用することで:
- 常に最新のテンプレートを使用
- スキル自体の保守コストが低い
- 公式の推奨構成に準拠
