-- TikTokアカウント管理 — 1日2投稿までの予約管理 (2026-12-16)
-- tiktok_accounts に「日付ごとの予約投稿数」JSON列を追加する
-- 例: {"2026-12-16": 2, "2026-12-17": 1}
-- Supabase ダッシュボード > SQL Editor に全文貼って Run

alter table public.tiktok_accounts
  add column if not exists reserved_counts jsonb not null default '{}'::jsonb;
