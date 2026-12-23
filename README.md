# Development Prompts

開発業務で使えるAIプロンプト集です。

## 公開サイト
GitHub Pages の設定後、以下で公開します。

https://7n76drftjr-design.github.io/development-prompts/

## 収録内容

- [ホグワーツ開発評議会](agents/)：GitHub Copilot向けの7人のカスタムエージェント構成、役割分担、議論の進め方

- [curlコマンド生成・APIリクエスト解析](prompts/api/curl-generator.md)：JavaのResource・DTO・Enum等からAPI情報とリクエストボディを解析し、編集可能なJSONとcurlを生成

- [UTテストケース作成](prompts/testing/ut-test.md)：Javaのクラス・メソッド単位の単体テスト設計
- [ITテストケース作成](prompts/testing/it-test.md)：画面・API・Java・DBの結合テスト設計

## ローカル確認
index.html をブラウザで開くだけで確認できます。ビルドツールは不要です。

## 使い方
1. サイトから用途に合うプロンプトをコピー
2. PBI・ソースコード・設計書などを入力
3. AIの出力を仕様・実装・テスト環境と照合

> 注意：機密情報、個人情報、認証情報は入力前にマスキングしてください。AIの出力は必ず人が確認してください。
