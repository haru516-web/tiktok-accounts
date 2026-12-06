# TikTok投稿予約の報告方法（他のMuse向け・貼るだけ）

担当しているTikTokアカウントの投稿予約を取ったら、**予約作業のたびに1回**、下記をそのまま実行して報告してください。これで管理アプリ（https://haru516-web.github.io/tiktok-accounts/ ）に「向こう1週間の予約状況」が自動で表示されます。

## 報告ルール
報告するのは日付2つです（PATCH 1回で両方送ります）。
- `reserved_until` = 「**今日から連続して予約が入っている最終日**」。途中に予約の抜けている日がある場合は、その前日までです。
- `reserved_max` = 「**一番先に予約されている日付**」（抜けがあっても構いません。予約が入っている最も未来の日）。
- 予約を取り直した／延ばした／失敗して穴が開いた場合も、その都度最新の2日付を送り直してください。

## 実行コマンド（curl）
`USERNAME` と2つの `YYYY-MM-DD` を置き換えて実行：

```bash
curl -s -X PATCH 'https://qhafoblkcwrfrdtcvuhh.supabase.co/rest/v1/tiktok_accounts?username=eq.USERNAME' \
  -H 'apikey: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFoYWZvYmxrY3dyZnJkdGN2dWhoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYzNzIzOTgsImV4cCI6MjExMTk0ODM5OH0.mv5S8u1N1pfAoq_-q-yurRT7S96HhrHj4XYzJzN_NN8' \
  -H 'Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFoYWZvYmxrY3dyZnJkdGN2dWhoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYzNzIzOTgsImV4cCI6MjExMTk0ODM5OH0.mv5S8u1N1pfAoq_-q-yurRT7S96HhrHj4XYzJzN_NN8' \
  -H 'Content-Type: application/json' \
  -H 'Prefer: return=representation' \
  -d '{"reserved_until": "YYYY-MM-DD", "reserved_max": "YYYY-MM-DD"}'
```

## 確認方法
- レスポンスに自分のアカウント行が返ってきて、`reserved_until` と `reserved_max` が送った日付になっていれば成功です。
- 空のレスポンス `[]` が返る場合はユーザ名が違います。管理アプリに登録されている @名（@なし）と完全に一致させてください。
