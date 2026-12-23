# Copilot Development Toolkit

GitHub Copilot向けの共通Agent・Skill・Instructionsを一元管理するリポジトリです。

## 管理内容

- `.github/agents/`：ホグワーツ開発評議会のカスタムAgent
- `.github/instructions/`：Agent共通の指示
- `skills/`：リポジトリをまたいで利用するユーザー共通Skill
- `prompts/`：Skillの原文・設計資料（Pages用サイトを利用しない場合も、管理用の資料として保持）

## 共通Skill

| Skill | 用途 |
|---|---|
| `bug-investigation` | バグ原因調査・根本原因分析 |
| `flow-analysis` | 処理フロー・呼び出し関係・データフロー解析 |
| `code-review` | Java/Vueコードレビュー |
| `ut-test-design` | 単体テスト設計 |
| `it-test-design` | 結合テスト設計 |
| `curl-api-analysis` | API解析・JSON可視化・curl生成 |
| `translation` | 日本語から自然な英語への翻訳 |

## インストール

リポジトリをCloneし、ルートディレクトリで実行します。

```bash
bash ./install-global-agents.sh
```

以下のユーザー共通ディレクトリに配置します。

- `~/.copilot/agents/`
- `~/.copilot/instructions/`
- `~/.copilot/skills/`

これにより、同じPC上の複数のVS Codeワークスペースから共通Agent・Skillを利用できます。

## 更新

リポジトリをPullしてから、同じインストールスクリプトを再実行してください。

```bash
git pull
bash ./install-global-agents.sh
```

## 注意

- VS CodeのGitHub Copilotがユーザー共通Skillを認識するには、対応バージョン・設定が必要です。
- インストール後、認識されない場合はVS Codeを再読み込みしてください。
- Skillは作業内容に応じてCopilotが自動選択するほか、対応するチャット環境では明示的に呼び出せます。
- 機密情報・個人情報・認証情報はプロンプトやログに含める前にマスキングしてください。
