# Copilot Development Toolkit

GitHub Copilot向けの共通Agent・Skill・Instructionsを一元管理するリポジトリです。

## 管理内容

- `.github/agents/`：ホグワーツ開発評議会と歴史上の人物による協議チームのカスタムAgent
- `.github/instructions/`：Agent共通の指示
- `skills/`：リポジトリをまたいで利用するユーザー共通Skill
- `prompts/`：Skillの原文・設計資料（Pages用サイトを利用しない場合も、管理用の資料として保持）

## Agentチーム

### ホグワーツ開発評議会

| Agent | 役割 |
|---|---|
| Dumbledore | 全体統括、設計判断、専門家への委任、最終提案 |
| Hermione | 技術調査、仕様確認、根拠の提示 |
| Harry | 実装、修正、リファクタリング |
| Snape | 厳格なコードレビュー、欠陥・例外処理・セキュリティの確認 |
| McGonagall | 品質管理、コーディング規約、テスト観点、リリース品質 |

### 歴史上の人物による協議チーム

| Agent | 役割 |
|---|---|
| Chairman | 議長。協議レベルを判定し、専門家の意見・反論・再検討を統括 |
| Socrates | 問題の本質、目的、前提、要件の曖昧さを検証 |
| Da Vinci | 創造的な発想、設計、代替案の提案 |
| Einstein | 論理、根拠、技術的整合性の検証 |
| Sun Tzu | 全体戦略、依存関係、リスク、運用・将来影響の分析 |
| Napoleon | 意思決定、選択肢の比較、優先順位、実行計画 |

#### 協議の呼び出し方

VS CodeのGitHub Copilot ChatでChairmanを選択し、次のように依頼します。

- `@全員協議`：5名全員を呼び出し、独立した意見・反論・再検討を行う
- `@専門家レビュー`：議題に関係する2〜3名で検討する
- `@ソクラテス` など：特定の専門家に意見を求める
- `@通常回答`：サブエージェントを呼び出さず通常回答する

明示指定がない場合、Chairmanが質問の難易度・重要度から通常回答、専門家レビュー、全員協議を判断します。単純な用語説明では全員を呼び出さず、設計・技術選定・重要な意思決定では全員協議を行います。

協議では、実際に呼び出したAgentの意見だけを報告します。無理に全員一致にせず、反対意見や未解決点も残します。

**動作条件：** VS CodeのCopilot harnessでSubagentsを有効にし、Chairmanにサブエージェント呼び出し用の `task` ツールが利用できる状態にしてください。Agent定義は指示であり、実際の委任はCopilot側のSubagents機能によって実行されます。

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

- VS CodeのGitHub Copilotがユーザー共通Agent・Skillを認識するには、対応バージョン・設定が必要です。
- Subagentsを利用する場合はCopilot Chatのツール設定で有効化してください。
- インストール後、認識されない場合はVS Codeを再読み込みしてください。
- Skillは作業内容に応じてCopilotが自動選択するほか、対応するチャット環境では明示的に呼び出せます。
- 機密情報・個人情報・認証情報はプロンプトやログに含める前にマスキングしてください。
