-- Data Town tables (general version). Before running, replace [Boss's email] with the email the boss uses to log in to the dashboard.
-- Employee Bots write through the Supabase connector; the dashboard reads as the logged-in boss.

create extension if not exists pgcrypto;

create table if not exists public.town_owners (
  email text primary key
);
insert into public.town_owners(email) values ('[Boss\'s email]') on conflict do nothing;

create table if not exists public.staff (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  title text not null,          -- job title, for example Instagram Writer
  dept text,                    -- department
  reports_to text,              -- reports to
  build_mode text               -- auto / semi-auto
);

create table if not exists public.drafts (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  dept text not null,
  author text,                  -- which employee
  title text not null,
  url text,                     -- link to the work
  type text,                    -- post, video, script, ad, report…
  status text not null default 'draft' check (status in ('draft','awaiting approval','approved','sent back','published','void')),
  note text
);

create table if not exists public.pending_approvals (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  asked_by text not null,
  item text not null,           -- what the boss needs to decide
  detail text,
  url text,
  deadline timestamptz,
  status text not null default 'to confirm' check (status in ('to confirm','agreed','not agreed','expired')),
  decided_at timestamptz,
  decision_note text
);

create table if not exists public.todos (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  title text not null,
  detail text,
  due_date date,
  priority text default 'medium' check (priority in ('high','medium','low')),
  status text not null default 'open' check (status in ('open','done','cancelled')),
  source text
);

create table if not exists public.schedule_items (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  platform text not null,
  scheduled_at timestamptz,
  topic text,
  body text,
  status text not null default 'draft' check (status in ('draft','awaiting approval','approved','scheduled','published','sent back','withdrawn')),
  zernio_post_id text,
  url text,
  author text
);

create table if not exists public.reply_approvals (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  platform text not null,
  kind text not null check (kind in ('comment','message','review','mention')),
  from_name text,
  original_text text,
  draft_reply text,
  status text not null default 'awaiting approval' check (status in ('awaiting approval','approved','sent','sent back','no reply')),
  zernio_ref text,
  decided_at timestamptz
);

create table if not exists public.agent_activity (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  from_agent text not null,
  to_agent text not null,
  task text not null,
  status text not null default 'assigned' check (status in ('assigned','in progress','handed in','accepted','sent back'))
);

create table if not exists public.social_metrics (
  id uuid primary key default gen_random_uuid(),
  metric_date date not null,
  platform text not null,
  followers integer,
  impressions bigint,
  engagement bigint,
  posts integer,
  ad_spend numeric,             -- ad spend (leave empty if none)
  source text not null default 'Zernio',
  unique (metric_date, platform)
);

-- Permissions: RLS on for everything; only emails in town_owners can read and write after logging in. Without logging in, nothing is visible.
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
