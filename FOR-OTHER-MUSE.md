# TikTok投稿予約の報告方法（他のMuse向け・貼るだけ）

担当しているTikTokアカウントの投稿予約を取ったら、**予約作業のたびに1回**、下記をそのまま実行して報告してください。これで管理アプリ（https://haru516-web.github.io/tiktok-accounts/ ）に「向こう1週間の予約状況（1日2投稿まで）」が自動で表示されます。表示は ●=2投稿予約済み／△=1投稿だけ／○=予約なし です。

## 報告ルール（2026-12-16改定：日付ごとの投稿数）
報告するのは「日付ごとの予約投稿数」の対応表です。
- `reserved_counts` = `{"YYYY-MM-DD": 投稿数, ...}`。投稿数は 1 か 2。予約のない日は入れない（0は書かない）。
- 過去の日付は入れない。今日以降、予約が入っている全ての日を入れる。
- あわせて `reserved_until`（今日から連続して予約が入っている最終日。途中に抜けがあればその前日）と `reserved_max`（一番先に予約されている日付）も同じPATCHで送る。
- 予約を取り直した／延ばした／失敗して穴が開いた場合も、その都度最新の全体を送り直してください（部分更新ではなく全体の置き換えです）。

## 実行コマンド（curl）
`USERNAME` と日付・投稿数を置き換えて実行（例は 12/16に2投稿、12/17に1投稿、12/18に2投稿の場合）：

```bash
curl -s -X PATCH 'https://qhafoblkcwrfrdtcvuhh.supabase.co/rest/v1/tiktok_accounts?username=eq.USERNAME' \
  -H 'apikey: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFoYWZvYmxrY3dyZnJkdGN2dWhoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYzNzIzOTgsImV4cCI6MjExMTk0ODM5OH0.mv5S8u1N1pfAoq_-q-yurRT7S96HhrHj4XYzJzN_NN8' \
  -H 'Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFoYWZvYmxrY3dyZnJkdGN2dWhoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYzNzIzOTgsImV4cCI6MjExMTk0ODM5OH0.mv5S8u1N1pfAoq_-q-yurRT7S96HhrHj4XYzJzN_NN8' \
  -H 'Content-Type: application/json' \
  -H 'Prefer: return=representation' \
  -d '{"reserved_counts": {"2026-12-16": 2, "2026-12-17": 1, "2026-12-18": 2}, "reserved_until": "2026-12-18", "reserved_max": "2026-12-18"}'
```

## 確認方法
- レスポンスに自分のアカウント行が返ってきて、`reserved_counts` が送った内容になっていれば成功です。
- 空のレスポンス `[]` が返る場合はユーザ名が違います。管理アプリに登録されている @名（@なし）と完全に一致させてください。
