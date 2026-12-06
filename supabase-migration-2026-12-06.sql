-- TikTokアカウント管理 — 投稿予約の最小管理 (2026-12-06)
-- 既存プロジェクト project-tasks (qhafoblkcwrfrdtcvuhh) の tiktok_accounts に
-- 「連続して予約できている最終日」を入れる日付列を1つ追加する
-- Supabase ダッシュボード > SQL Editor に全文貼って Run

alter table public.tiktok_accounts
  add column if not exists reserved_until date;
