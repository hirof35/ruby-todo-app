require 'sinatra'

# 本来はデータベースを使いますが、今回は簡易的にメモリ上に保存します
# アプリを再起動するとリセットされます
$todos = [
  { id: 1, title: "買い物に行く" },
  { id: 2, title: "Rubyの勉強をする" }
]

# 1. トップページ（Todo一覧の表示）
get '/' do
  @todos = $todos
  erb :index
end

# 2. タスクの追加処理
post '/add' do
  task_title = params[:title]
  unless task_title.empty?
    # 新しいIDを生成して追加
    new_id = $todos.empty? ? 1 : $todos.last[:id] + 1
    $todos << { id: new_id, title: task_title }
  end
  redirect '/' # 処理が終わったらトップページに戻る
end

# 3. タスクの削除処理
post '/delete/:id' do
  target_id = params[:id].to_i
  $todos.reject! { |todo| todo[:id] == target_id }
  redirect '/' # 処理が終わったらトップページに戻る
end