-- 數據小鎮資料表（通用版）。執行前把【老闆的 Email】換成老闆登入看板用的 Email。
-- 員工 Bot 透過 Supabase 連接器寫入；看板用老闆登入後的身分讀取。

create extension if not exists pgcrypto;

create table if not exists public.town_owners (
  email text primary key
);
insert into public.town_owners(email) values ('【老闆的 Email】') on conflict do nothing;

create table if not exists public.staff (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  title text not null,          -- 職稱，例如 IG 寫手
  dept text,                    -- 部門
  reports_to text,              -- 向誰報告
  build_mode text               -- 自動／半自動
);

create table if not exists public.drafts (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  dept text not null,
  author text,                  -- 哪位員工
  title text not null,
  url text,                     -- 成品連結
  type text,                    -- 貼文、影片、腳本、廣告、報告…
  status text not null default '草稿' check (status in ('草稿','待核准','已核准','退回','已發布','作廢')),
  note text
);

create table if not exists public.pending_approvals (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  asked_by text not null,
  item text not null,           -- 要老闆決定的事
  detail text,
  url text,
  deadline timestamptz,
  status text not null default '待確認' check (status in ('待確認','同意','不同意','逾期')),
  decided_at timestamptz,
  decision_note text
);

create table if not exists public.todos (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  title text not null,
  detail text,
  due_date date,
  priority text default '中' check (priority in ('高','中','低')),
  status text not null default '未完成' check (status in ('未完成','完成','取消')),
  source text
);

create table if not exists public.schedule_items (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  platform text not null,
  scheduled_at timestamptz,
  topic text,
  body text,
  status text not null default '草稿' check (status in ('草稿','待核准','已核准','已排程','已發布','退回','撤回')),
  zernio_post_id text,
  url text,
  author text
);

create table if not exists public.reply_approvals (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  platform text not null,
  kind text not null check (kind in ('留言','私訊','評論','提及')),
  from_name text,
  original_text text,
  draft_reply text,
  status text not null default '待核准' check (status in ('待核准','已核准','已送出','退回','不回')),
  zernio_ref text,
  decided_at timestamptz
);

create table if not exists public.agent_activity (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  from_agent text not null,
  to_agent text not null,
  task text not null,
  status text not null default '已派工' check (status in ('已派工','進行中','已交件','已驗收','退回'))
);

create table if not exists public.social_metrics (
  id uuid primary key default gen_random_uuid(),
  metric_date date not null,
  platform text not null,
  followers integer,
  impressions bigint,
  engagement bigint,
  posts integer,
  ad_spend numeric,             -- 廣告花費（沒有就留空）
  source text not null default 'Zernio',
  unique (metric_date, platform)
);

-- 權限：全部開 RLS；只有 town_owners 裡的 Email 登入後可讀寫。未登入什麼都看不到。
do $$
declare t text;
begin
  foreach t in array array['town_owners','staff','drafts','pending_approvals','todos','schedule_items','reply_approvals','agent_activity','social_metrics']
  loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists owner_all on public.%I', t);
    execute format($p$create policy owner_all on public.%I for all to authenticated
      using ((auth.jwt() ->> 'email') in (select email from public.town_owners))
      with check ((auth.jwt() ->> 'email') in (select email from public.town_owners))$p$, t);
  end loop;
end $$;
