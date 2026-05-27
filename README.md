# Sinatra Todo App

Rubyの軽量Webフレームワーク「Sinatra」を使用した、シンプルでスタイリッシュなWeb版Todoリストアプリケーションです。
ブラウザ上で直感的にタスクの追加と削除が行えます。
<img width="1452" height="1026" alt="スクリーンショット 2026-05-28 052757" src="https://github.com/user-attachments/assets/cfbfb95d-8f68-445d-97c4-ae4bcc019c24" />

## 機能
- **Todoの一覧表示**: 現在のタスクを一覧で確認できます。
- **Todoの追加**: 入力フォームから新しいタスクを即座に追加できます。
- **Todoの削除**: 完了したタスクや不要になったタスクをワンクリックで削除できます。

## 開発環境（動作確認済み）
- OS: Windows 11 (PowerShell)
- Ruby: 3.4.2
- Sinatra: 4.2.1
- Web Server: Puma 8.0.0

## セットアップと実行方法

### 1. リポジトリのクローン
まずはリポジトリをローカル環境に保存します。
```bash
git clone [https://github.com/あなたのユーザー名/ruby-todo-app.git](https://github.com/あなたのユーザー名/ruby-todo-app.git)
cd ruby-todo-app
2. 必要なGemのインストール
Sinatraがインストールされていない場合は、以下のコマンドを実行してください。

Bash
gem install sinatra
3. アプリケーションの起動
Bash
ruby app.rb
4. ブラウザでアクセス
サーバーが起動したら、ブラウザを開いて以下のURLにアクセスします。
ホスト名：http://localhost:4567

ディレクトリ構造
Plaintext
ruby-todo-app/
  ├── app.rb          # バックエンド処理（ルーティング・データ管理）
  ├── .gitignore      # Git管理除外設定
  ├── README.md       # このファイル
  └── views/
        └── index.erb # フロントエンド画面（HTML/CSS）
今後のアップデート予定（実装アイデア）
[ ] データの永続化（SQLite3などのデータベース連携）

[ ] タスクの完了チェック状態の保持

[ ] タスクの編集（編集モーダルやインライン編集）
