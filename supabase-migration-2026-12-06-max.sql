-- TikTokアカウント管理 — 一番先の予約日 (2026-12-06 追加)
-- tiktok_accounts に「一番先に予約されている日付」を入れる日付列を追加する
-- (reserved_until = 連続して予約が入っている最終日、とは別に保持する)
-- Supabase ダッシュボード > SQL Editor に全文貼って Run

alter table public.tiktok_accounts
  add column if not exists reserved_max date;
