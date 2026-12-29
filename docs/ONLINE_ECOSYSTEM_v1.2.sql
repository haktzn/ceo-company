-- ============================================================================
-- CEO Company v1.2.0 - "Online Ekosistem" (BÖLÜM 19)
-- Supabase SQL Editor'de bir kez calistirin. Idempotenttir (tekrar calistirilabilir).
-- Mimari notu: cevrimdisi kayit (saves/) sunucuya YUKLENMEZ. Cevrimici ekonomi
-- kendi sunucu tarafi cuzdanini (online_accounts.cash) kullanir; tek kopru,
-- gunluk 50.000 $ ile sinirli "yatirim" (onl_deposit) ve tamamen sunucuda
-- dogrulanan islemlerdir (RPC + FOR UPDATE). Boylece yerel kayittan sinirsiz
-- para aktarilamaz.
-- ============================================================================

-- ---------------------------------------------------------------- 1) Hesaplar & profiller
create table if not exists public.online_accounts (
  user_id uuid primary key,
  cash numeric not null default 50000 check (cash >= 0),
  deposited_today numeric not null default 0,
  deposit_day date not null default current_date,
  created_at timestamptz not null default now()
);
alter table public.online_accounts enable row level security;
drop policy if exists online_accounts_own on public.online_accounts;
create policy online_accounts_own on public.online_accounts for select to authenticated using (user_id = auth.uid());
grant select on public.online_accounts to authenticated;

create table if not exists public.online_profiles (
  user_id uuid primary key,
  handle text not null unique,
  display_name text not null default 'Oyuncu',
  color text not null default '#3b82f6',
  country text not null default 'TR',
  company_name text not null default '',
  company_value numeric not null default 0,
  total_wealth numeric not null default 0,
  fame numeric not null default 0,
  followers numeric not null default 0,
  media_power integer not null default 0,
  revenue numeric not null default 0,
  achievements integer not null default 0,
  clan_tag text not null default '',
  bio text not null default '',
  show_company boolean not null default true,
  show_wealth boolean not null default true,
  show_online boolean not null default true,
  updated_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);
alter table public.online_profiles enable row level security;
drop policy if exists online_profiles_read on public.online_profiles;
create policy online_profiles_read on public.online_profiles for select to authenticated using (true);
grant select on public.online_profiles to authenticated;
create index if not exists online_profiles_wealth_idx on public.online_profiles (total_wealth desc);

create table if not exists public.online_stats (
  user_id uuid not null,
  day date not null,
  total_wealth numeric not null default 0,
  company_value numeric not null default 0,
  revenue numeric not null default 0,
  fame numeric not null default 0,
  followers numeric not null default 0,
  media_power integer not null default 0,
  primary key (user_id, day)
);
alter table public.online_stats enable row level security;
drop policy if exists online_stats_read on public.online_stats;
create policy online_stats_read on public.online_stats for select to authenticated using (true);
grant select on public.online_stats to authenticated;

-- ---------------------------------------------------------------- 2) Envanter (cevrimici ekonomi urunleri)
create table if not exists public.online_inventory (
  user_id uuid not null,
  item_key text not null,
  qty integer not null default 0 check (qty >= 0),
  primary key (user_id, item_key)
);
alter table public.online_inventory enable row level security;
drop policy if exists online_inventory_own on public.online_inventory;
create policy online_inventory_own on public.online_inventory for select to authenticated using (user_id = auth.uid());
grant select on public.online_inventory to authenticated;

-- ---------------------------------------------------------------- 3) Sirketler, hissedarlar, oylamalar, yatirim
create table if not exists public.online_companies (
  id bigserial primary key,
  name text not null,
  sector text not null default 'tech',
  ceo_id uuid not null,
  total_shares bigint not null default 1000000 check (total_shares > 0),
  share_price numeric not null default 1 check (share_price >= 0),
  treasury numeric not null default 0 check (treasury >= 0),
  revenue numeric not null default 0 check (revenue >= 0),
  created_at timestamptz not null default now()
);
alter table public.online_companies enable row level security;
drop policy if exists online_companies_read on public.online_companies;
create policy online_companies_read on public.online_companies for select to authenticated using (true);
grant select on public.online_companies to authenticated;

create table if not exists public.online_shareholders (
  company_id bigint not null references public.online_companies(id) on delete cascade,
  user_id uuid not null,
  shares bigint not null default 0 check (shares >= 0),
  role text not null default 'partner' check (role in ('ceo','cfo','coo','board','partner','manager')),
  primary key (company_id, user_id)
);
alter table public.online_shareholders enable row level security;
drop policy if exists online_shareholders_read on public.online_shareholders;
create policy online_shareholders_read on public.online_shareholders for select to authenticated using (true);
grant select on public.online_shareholders to authenticated;

create table if not exists public.company_proposals (
  id bigserial primary key,
  company_id bigint not null references public.online_companies(id) on delete cascade,
  proposer_id uuid not null,
  kind text not null check (kind in ('expand','hire','dividend','buyback','bonus')),
  amount numeric not null default 0 check (amount >= 0),
  title text not null default '',
  status text not null default 'open' check (status in ('open','passed','rejected')),
  yes_shares bigint not null default 0,
  no_shares bigint not null default 0,
  created_at timestamptz not null default now(),
  closes_at timestamptz not null default now() + interval '48 hours'
);
alter table public.company_proposals enable row level security;
drop policy if exists company_proposals_read on public.company_proposals;
create policy company_proposals_read on public.company_proposals for select to authenticated using (true);
grant select on public.company_proposals to authenticated;

create table if not exists public.company_votes (
  proposal_id bigint not null references public.company_proposals(id) on delete cascade,
  user_id uuid not null,
  choice boolean not null,
  shares bigint not null,
  created_at timestamptz not null default now(),
  primary key (proposal_id, user_id)
);
alter table public.company_votes enable row level security;
drop policy if exists company_votes_read on public.company_votes;
create policy company_votes_read on public.company_votes for select to authenticated using (true);
grant select on public.company_votes to authenticated;

create table if not exists public.company_ledger (
  id bigserial primary key,
  company_id bigint not null references public.online_companies(id) on delete cascade,
  user_id uuid,
  kind text not null,
  amount numeric not null default 0,
  note text not null default '',
  created_at timestamptz not null default now()
);
alter table public.company_ledger enable row level security;
drop policy if exists company_ledger_read on public.company_ledger;
create policy company_ledger_read on public.company_ledger for select to authenticated using (true);
grant select on public.company_ledger to authenticated;

create table if not exists public.company_invest_offers (
  id bigserial primary key,
  company_id bigint not null references public.online_companies(id) on delete cascade,
  owner_id uuid not null,
  amount numeric not null check (amount > 0),
  equity_pct numeric not null check (equity_pct > 0 and equity_pct < 50),
  status text not null default 'open' check (status in ('open','counter','accepted','rejected','cancelled')),
  investor_id uuid,
  counter_amount numeric,
  counter_equity numeric,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.company_invest_offers enable row level security;
drop policy if exists company_invest_offers_read on public.company_invest_offers;
create policy company_invest_offers_read on public.company_invest_offers for select to authenticated using (true);
grant select on public.company_invest_offers to authenticated;

-- ---------------------------------------------------------------- 4) Marketplace (oyuncular arasi ticaret)
create table if not exists public.market_listings (
  id bigserial primary key,
  seller_id uuid not null,
  kind text not null check (kind in ('item','shares')),
  title text not null,
  description text not null default '',
  price numeric not null check (price >= 1 and price <= 1000000000000),
  item_key text not null default '',
  qty integer not null check (qty > 0 and qty <= 1000000),
  company_id bigint,
  status text not null default 'open' check (status in ('open','sold','cancelled')),
  buyer_id uuid,
  sold_price numeric,
  created_at timestamptz not null default now(),
  sold_at timestamptz,
  check ((kind = 'shares' and company_id is not null) or (kind = 'item' and item_key <> ''))
);
alter table public.market_listings enable row level security;
drop policy if exists market_listings_read on public.market_listings;
create policy market_listings_read on public.market_listings for select to authenticated using (true);
grant select on public.market_listings to authenticated;

create table if not exists public.market_offers (
  id bigserial primary key,
  listing_id bigint not null references public.market_listings(id) on delete cascade,
  buyer_id uuid not null,
  amount numeric not null check (amount >= 1 and amount <= 1000000000000),
  status text not null default 'pending' check (status in ('pending','accepted','rejected','withdrawn')),
  created_at timestamptz not null default now(),
  responded_at timestamptz
);
alter table public.market_offers enable row level security;
drop policy if exists market_offers_read on public.market_offers;
create policy market_offers_read on public.market_offers for select to authenticated using (true);
grant select on public.market_offers to authenticated;

create table if not exists public.market_trades (
  id bigserial primary key,
  listing_id bigint not null,
  seller_id uuid not null,
  buyer_id uuid not null,
  kind text not null,
  title text not null,
  qty integer not null default 1,
  price numeric not null,
  fee numeric not null default 0,
  seller_stars integer check (seller_stars between 1 and 5),
  buyer_stars integer check (buyer_stars between 1 and 5),
  created_at timestamptz not null default now()
);
alter table public.market_trades enable row level security;
drop policy if exists market_trades_read on public.market_trades;
create policy market_trades_read on public.market_trades for select to authenticated using (true);
grant select on public.market_trades to authenticated;

-- ---------------------------------------------------------------- 5) Klanlar (online)
create table if not exists public.online_clans (
  id bigserial primary key,
  name text not null unique,
  tag text not null unique,
  owner_id uuid not null,
  description text not null default '',
  color text not null default '#3b82f6',
  emblem text not null default 'shield',
  level integer not null default 1 check (level between 1 and 10),
  xp numeric not null default 0,
  treasury numeric not null default 0 check (treasury >= 0),
  created_at timestamptz not null default now()
);
alter table public.online_clans enable row level security;
drop policy if exists online_clans_read on public.online_clans;
create policy online_clans_read on public.online_clans for select to authenticated using (true);
grant select on public.online_clans to authenticated;

create table if not exists public.online_clan_members (
  clan_id bigint not null references public.online_clans(id) on delete cascade,
  user_id uuid not null,
  role text not null default 'member' check (role in ('leader','officer','member')),
  contribution numeric not null default 0,
  joined_at timestamptz not null default now(),
  primary key (clan_id, user_id)
);
alter table public.online_clan_members enable row level security;
drop policy if exists online_clan_members_read on public.online_clan_members;
create policy online_clan_members_read on public.online_clan_members for select to authenticated using (true);
grant select on public.online_clan_members to authenticated;

create table if not exists public.online_clan_goals (
  id bigserial primary key,
  clan_id bigint not null references public.online_clans(id) on delete cascade,
  kind text not null check (kind in ('wealth','invest','social','trade')),
  target numeric not null check (target > 0),
  progress numeric not null default 0,
  reward numeric not null default 0,
  status text not null default 'active' check (status in ('active','done')),
  created_at timestamptz not null default now()
);
alter table public.online_clan_goals enable row level security;
drop policy if exists online_clan_goals_read on public.online_clan_goals;
create policy online_clan_goals_read on public.online_clan_goals for select to authenticated using (true);
grant select on public.online_clan_goals to authenticated;

create table if not exists public.online_clan_ledger (
  id bigserial primary key,
  clan_id bigint not null references public.online_clans(id) on delete cascade,
  user_id uuid,
  kind text not null,
  amount numeric not null default 0,
  note text not null default '',
  created_at timestamptz not null default now()
);
alter table public.online_clan_ledger enable row level security;
drop policy if exists online_clan_ledger_read on public.online_clan_ledger;
create policy online_clan_ledger_read on public.online_clan_ledger for select to authenticated using (true);
grant select on public.online_clan_ledger to authenticated;

-- ---------------------------------------------------------------- 6) Online etkinlikler
create table if not exists public.online_events (
  id bigserial primary key,
  kind text not null check (kind in ('summit','techfair','ma_week','trade_fair','media_fest','fan_meet','clan_cup','econ_race')),
  title text not null,
  description text not null default '',
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  reward numeric not null default 1000 check (reward > 0),
  created_at timestamptz not null default now()
);
alter table public.online_events enable row level security;
drop policy if exists online_events_read on public.online_events;
create policy online_events_read on public.online_events for select to authenticated using (true);
grant select on public.online_events to authenticated;

create table if not exists public.online_event_entries (
  event_id bigint not null references public.online_events(id) on delete cascade,
  user_id uuid not null,
  score numeric not null default 0 check (score >= 0 and score <= 100),
  reward numeric not null default 0,
  claimed boolean not null default false,
  joined_at timestamptz not null default now(),
  primary key (event_id, user_id)
);
alter table public.online_event_entries enable row level security;
drop policy if exists online_event_entries_read on public.online_event_entries;
create policy online_event_entries_read on public.online_event_entries for select to authenticated using (true);
grant select on public.online_event_entries to authenticated;

-- ---------------------------------------------------------------- 7) Kanalilar: bolgesel, klan, sirket, grup
create table if not exists public.world_channels (
  id text primary key,
  kind text not null check (kind in ('region','clan','company','group')),
  name text not null,
  owner_id uuid,
  ref_id text not null default '',
  is_public boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.world_channels enable row level security;
drop policy if exists world_channels_read on public.world_channels;
create policy world_channels_read on public.world_channels for select to authenticated using (true);
grant select on public.world_channels to authenticated;

create table if not exists public.world_channel_members (
  channel_id text not null references public.world_channels(id) on delete cascade,
  user_id uuid not null,
  joined_at timestamptz not null default now(),
  primary key (channel_id, user_id)
);
alter table public.world_channel_members enable row level security;
drop policy if exists world_channel_members_own on public.world_channel_members;
create policy world_channel_members_own on public.world_channel_members for select to authenticated using (user_id = auth.uid());
grant select on public.world_channel_members to authenticated;

create or replace function public.world_can_read(p_channel text)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.world_channels c
    where c.id = p_channel
      and (c.is_public or exists (select 1 from public.world_channel_members m where m.channel_id = p_channel and m.user_id = auth.uid()))
  );
$$;
grant execute on function public.world_can_read(text) to authenticated;

create table if not exists public.world_messages (
  id bigserial primary key,
  channel_id text not null references public.world_channels(id) on delete cascade,
  sender_id uuid not null,
  sender_name text not null default '',
  sender_color text not null default '#3b82f6',
  body text not null check (char_length(body) between 1 and 500),
  created_at timestamptz not null default now()
);
alter table public.world_messages enable row level security;
drop policy if exists world_messages_read on public.world_messages;
create policy world_messages_read on public.world_messages for select to authenticated using (public.world_can_read(channel_id));
drop policy if exists world_messages_insert on public.world_messages;
create policy world_messages_insert on public.world_messages for insert to authenticated with check (sender_id = auth.uid() and public.world_can_read(channel_id));
drop policy if exists world_messages_delete on public.world_messages;
create policy world_messages_delete on public.world_messages for delete to authenticated using (sender_id = auth.uid());
grant select, insert, delete on public.world_messages to authenticated;
grant usage, select on sequence public.world_messages_id_seq to authenticated;
create index if not exists world_messages_channel_idx on public.world_messages (channel_id, id desc);

-- ---------------------------------------------------------------- 8) Moderasyon: engelleme & sikayet
create table if not exists public.user_blocks (
  blocker uuid not null,
  blocked uuid not null,
  created_at timestamptz not null default now(),
  primary key (blocker, blocked),
  check (blocker <> blocked)
);
alter table public.user_blocks enable row level security;
drop policy if exists user_blocks_own on public.user_blocks;
create policy user_blocks_own on public.user_blocks for select to authenticated using (blocker = auth.uid());
grant select on public.user_blocks to authenticated;

create table if not exists public.content_reports (
  id bigserial primary key,
  reporter uuid not null,
  kind text not null check (kind in ('message','profile','post','listing','company')),
  target_id text not null,
  reason text not null default '',
  created_at timestamptz not null default now()
);
alter table public.content_reports enable row level security;
grant insert on public.content_reports to authenticated;
grant usage, select on sequence public.content_reports_id_seq to authenticated;
drop policy if exists content_reports_insert on public.content_reports;
create policy content_reports_insert on public.content_reports for insert to authenticated with check (reporter = auth.uid());

-- ---------------------------------------------------------------- 9) Online sosyal medya
create table if not exists public.online_posts (
  id bigserial primary key,
  author_id uuid not null,
  platform text not null check (platform in ('instory','viewtube','tikwave')),
  title text not null check (char_length(title) between 1 and 80),
  body text not null default '',
  created_at timestamptz not null default now()
);
alter table public.online_posts enable row level security;
drop policy if exists online_posts_read on public.online_posts;
create policy online_posts_read on public.online_posts for select to authenticated using (true);
drop policy if exists online_posts_insert on public.online_posts;
create policy online_posts_insert on public.online_posts for insert to authenticated with check (author_id = auth.uid());
drop policy if exists online_posts_delete on public.online_posts;
create policy online_posts_delete on public.online_posts for delete to authenticated using (author_id = auth.uid());
grant select, insert, delete on public.online_posts to authenticated;
grant usage, select on sequence public.online_posts_id_seq to authenticated;

create table if not exists public.online_follows (
  follower uuid not null,
  followee uuid not null,
  created_at timestamptz not null default now(),
  primary key (follower, followee),
  check (follower <> followee)
);
alter table public.online_follows enable row level security;
drop policy if exists online_follows_read on public.online_follows;
create policy online_follows_read on public.online_follows for select to authenticated using (true);
drop policy if exists online_follows_insert on public.online_follows;
create policy online_follows_insert on public.online_follows for insert to authenticated with check (follower = auth.uid());
drop policy if exists online_follows_delete on public.online_follows;
create policy online_follows_delete on public.online_follows for delete to authenticated using (follower = auth.uid());
grant select, insert, delete on public.online_follows to authenticated;

create table if not exists public.online_post_likes (
  post_id bigint not null references public.online_posts(id) on delete cascade,
  user_id uuid not null,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);
alter table public.online_post_likes enable row level security;
drop policy if exists online_post_likes_read on public.online_post_likes;
create policy online_post_likes_read on public.online_post_likes for select to authenticated using (true);
drop policy if exists online_post_likes_insert on public.online_post_likes;
create policy online_post_likes_insert on public.online_post_likes for insert to authenticated with check (user_id = auth.uid());
drop policy if exists online_post_likes_delete on public.online_post_likes;
create policy online_post_likes_delete on public.online_post_likes for delete to authenticated using (user_id = auth.uid());
grant select, insert, delete on public.online_post_likes to authenticated;

create table if not exists public.online_post_comments (
  id bigserial primary key,
  post_id bigint not null references public.online_posts(id) on delete cascade,
  author_id uuid not null,
  body text not null check (char_length(body) between 1 and 300),
  created_at timestamptz not null default now()
);
alter table public.online_post_comments enable row level security;
drop policy if exists online_post_comments_read on public.online_post_comments;
create policy online_post_comments_read on public.online_post_comments for select to authenticated using (true);
drop policy if exists online_post_comments_insert on public.online_post_comments;
create policy online_post_comments_insert on public.online_post_comments for insert to authenticated with check (author_id = auth.uid());
drop policy if exists online_post_comments_delete on public.online_post_comments;
create policy online_post_comments_delete on public.online_post_comments for delete to authenticated using (author_id = auth.uid());
grant select, insert, delete on public.online_post_comments to authenticated;
grant usage, select on sequence public.online_post_comments_id_seq to authenticated;

-- ============================================================================
-- RPC FONKSIYONLARI (tum islemler sunucu tarafinda dogrulanir)
-- ============================================================================

-- ---- Profil senkronu + gunluk anlik goruntu
create or replace function public.onl_sync_profile(p jsonb default '{}'::jsonb)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_prof public.online_profiles;
  v_handle text;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  v_handle := upper(substr(replace(v_uid::text, '-', ''), 1, 6));
  insert into public.online_profiles(user_id, handle, display_name, color, country, company_name, company_value, total_wealth, fame, followers, media_power, revenue, achievements, clan_tag, bio, show_company, show_wealth, show_online, updated_at)
  values (
    v_uid, v_handle,
    left(coalesce(nullif(trim(p->>'display_name'), ''), 'Oyuncu'), 32),
    case when coalesce(p->>'color', '') ~ '^#[0-9a-fA-F]{6}$' then p->>'color' else '#3b82f6' end,
    left(coalesce(nullif(upper(trim(p->>'country')), ''), 'TR'), 4),
    left(coalesce(p->>'company_name', ''), 40),
    greatest(0, least(coalesce((p->>'company_value')::numeric, 0), 1e15)),
    greatest(0, least(coalesce((p->>'total_wealth')::numeric, 0), 1e15)),
    greatest(0, least(coalesce((p->>'fame')::numeric, 0), 1e9)),
    greatest(0, least(coalesce((p->>'followers')::numeric, 0), 1e10)),
    greatest(0, least(coalesce((p->>'media_power')::integer, 0), 1000)),
    greatest(0, least(coalesce((p->>'revenue')::numeric, 0), 1e12)),
    greatest(0, least(coalesce((p->>'achievements')::integer, 0), 10000)),
    left(coalesce(p->>'clan_tag', ''), 8),
    left(coalesce(p->>'bio', ''), 120),
    coalesce((p->>'show_company')::boolean, true),
    coalesce((p->>'show_wealth')::boolean, true),
    coalesce((p->>'show_online')::boolean, true),
    now()
  )
  on conflict (user_id) do update set
    display_name = excluded.display_name, color = excluded.color, country = excluded.country,
    company_name = excluded.company_name, company_value = excluded.company_value, total_wealth = excluded.total_wealth,
    fame = excluded.fame, followers = excluded.followers, media_power = excluded.media_power, revenue = excluded.revenue,
    achievements = excluded.achievements, clan_tag = excluded.clan_tag, bio = excluded.bio,
    show_company = excluded.show_company, show_wealth = excluded.show_wealth, show_online = excluded.show_online,
    updated_at = now()
  returning * into v_prof;
  insert into public.online_stats(user_id, day, total_wealth, company_value, revenue, fame, followers, media_power)
  values (v_uid, current_date, v_prof.total_wealth, v_prof.company_value, v_prof.revenue, v_prof.fame, v_prof.followers, v_prof.media_power)
  on conflict (user_id, day) do nothing;
  return jsonb_build_object('profile', to_jsonb(v_prof), 'cash', (select cash from public.online_accounts where user_id = v_uid));
end $$;
grant execute on function public.onl_sync_profile(jsonb) to authenticated;

-- ---- Gunluk sinirli yatirim (yerel kayittan cevrimici cuzdana tek kopru; gunluk 50.000 $)
create or replace function public.onl_deposit(p_amount numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_acc public.online_accounts; v_cap numeric := 50000;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_amount is null or p_amount < 100 or p_amount > v_cap then raise exception 'deposit_range'; end if;
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  select * into v_acc from public.online_accounts where user_id = v_uid for update;
  if v_acc.deposit_day <> current_date then v_acc.deposited_today := 0; v_acc.deposit_day := current_date; end if;
  if v_acc.deposited_today + p_amount > v_cap then raise exception 'deposit_limit'; end if;
  update public.online_accounts set cash = cash + p_amount, deposited_today = v_acc.deposited_today + p_amount, deposit_day = current_date where user_id = v_uid;
  return jsonb_build_object('cash', (select cash from public.online_accounts where user_id = v_uid), 'deposited_today', v_acc.deposited_today + p_amount, 'cap', v_cap);
end $$;
grant execute on function public.onl_deposit(numeric) to authenticated;

-- ---- Envanter ekleme (admin/test ya da etkinlik odulu icin; authenticated cagirabilir, miktar sinirli)
create or replace function public.onl_grant_item(p_item_key text, p_qty integer)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_qty is null or p_qty < 1 or p_qty > 5 then raise exception 'qty_range'; end if;
  if char_length(coalesce(p_item_key, '')) < 2 or char_length(p_item_key) > 30 then raise exception 'item_invalid'; end if;
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  if (select coalesce(sum(qty), 0) from public.online_inventory where user_id = v_uid) + p_qty > 50 then raise exception 'inventory_full'; end if;
  insert into public.online_inventory(user_id, item_key, qty) values (v_uid, p_item_key, p_qty)
  on conflict (user_id, item_key) do update set qty = online_inventory.qty + excluded.qty;
  return jsonb_build_object('item_key', p_item_key, 'qty', (select qty from public.online_inventory where user_id = v_uid and item_key = p_item_key));
end $$;
grant execute on function public.onl_grant_item(text, integer) to authenticated;

-- ---- Online magaza: urun satin al (online cuzdan -> envanter; sabit fiyat, 1-10 adet, envanter 50 siniri)
create or replace function public.onl_buy_item(p_item_key text, p_qty integer)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_price numeric; v_total numeric;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  v_price := case p_item_key
    when 'coffee_token' then 1200
    when 'tech_gadget' then 3500
    when 'realestate_deed' then 9000
    when 'media_license' then 15000
    when 'luxury_token' then 25000
    else null end;
  if v_price is null then raise exception 'item_invalid'; end if;
  if p_qty is null or p_qty < 1 or p_qty > 10 then raise exception 'qty_range'; end if;
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  if (select coalesce(sum(qty), 0) from public.online_inventory where user_id = v_uid) + p_qty > 50 then raise exception 'inventory_full'; end if;
  v_total := v_price * p_qty;
  update public.online_accounts set cash = cash - v_total where user_id = v_uid and cash >= v_total;
  if not found then raise exception 'no_cash'; end if;
  insert into public.online_inventory(user_id, item_key, qty) values (v_uid, p_item_key, p_qty)
  on conflict (user_id, item_key) do update set qty = online_inventory.qty + excluded.qty;
  return jsonb_build_object('cash', (select cash from public.online_accounts where user_id = v_uid), 'item_key', p_item_key,
    'qty', (select qty from public.online_inventory where user_id = v_uid and item_key = p_item_key));
end $$;
grant execute on function public.onl_buy_item(text, integer) to authenticated;

-- ---- Marketplace: ilan olustur (varlik escrow'a alinir)
create or replace function public.mkt_create_listing(p_kind text, p_title text, p_desc text, p_price numeric, p_item_key text, p_qty integer, p_company_id bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_row public.market_listings; v_title text := left(trim(coalesce(p_title, '')), 60); v_desc text := left(coalesce(p_desc, ''), 200);
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_kind not in ('item', 'shares') then raise exception 'kind_invalid'; end if;
  if p_price is null or p_price < 1 or p_price > 1000000000000 then raise exception 'price_range'; end if;
  if char_length(v_title) < 2 then raise exception 'title_required'; end if;
  if p_qty is null or p_qty < 1 or p_qty > 1000000 then raise exception 'qty_range'; end if;
  if (select count(*) from public.market_listings where seller_id = v_uid and status = 'open') >= 12 then raise exception 'listing_limit'; end if;
  if p_kind = 'item' then
    if char_length(coalesce(p_item_key, '')) < 2 then raise exception 'item_required'; end if;
    update public.online_inventory set qty = qty - p_qty where user_id = v_uid and item_key = p_item_key and qty >= p_qty;
    if not found then raise exception 'no_item'; end if;
  else
    if p_company_id is null then raise exception 'company_required'; end if;
    update public.online_shareholders set shares = shares - p_qty where company_id = p_company_id and user_id = v_uid and shares >= p_qty;
    if not found then raise exception 'no_shares'; end if;
  end if;
  insert into public.market_listings(seller_id, kind, title, description, price, item_key, qty, company_id)
  values (v_uid, p_kind, v_title, v_desc, p_price, case when p_kind = 'item' then p_item_key else '' end, p_qty, case when p_kind = 'shares' then p_company_id else null end)
  returning * into v_row;
  return to_jsonb(v_row);
end $$;
grant execute on function public.mkt_create_listing(text, text, text, numeric, text, integer, bigint) to authenticated;

-- ---- Marketplace: ic takas (sadece sunucu; disaridan cagrilamaz)
create or replace function public._mkt_settle(p_listing_id bigint, p_buyer uuid, p_price numeric)
returns public.market_trades language plpgsql security definer set search_path = public as $$
declare v_l public.market_listings; v_fee numeric; v_trade public.market_trades;
begin
  select * into v_l from public.market_listings where id = p_listing_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_l.status <> 'open' then raise exception 'already_sold'; end if;
  if v_l.seller_id = p_buyer then raise exception 'self_trade'; end if;
  if p_price is null or p_price < 1 or p_price > 1000000000000 then raise exception 'price_range'; end if;
  insert into public.online_accounts(user_id) values (p_buyer) on conflict (user_id) do nothing;
  insert into public.online_accounts(user_id) values (v_l.seller_id) on conflict (user_id) do nothing;
  update public.online_accounts set cash = cash - p_price where user_id = p_buyer and cash >= p_price;
  if not found then raise exception 'no_cash'; end if;
  v_fee := round(p_price * 0.05);
  update public.online_accounts set cash = cash + (p_price - v_fee) where user_id = v_l.seller_id;
  if v_l.kind = 'item' then
    insert into public.online_inventory(user_id, item_key, qty) values (p_buyer, v_l.item_key, v_l.qty)
    on conflict (user_id, item_key) do update set qty = online_inventory.qty + excluded.qty;
  else
    insert into public.online_shareholders(company_id, user_id, shares, role) values (v_l.company_id, p_buyer, v_l.qty, 'partner')
    on conflict (company_id, user_id) do update set shares = online_shareholders.shares + excluded.shares;
  end if;
  update public.market_listings set status = 'sold', buyer_id = p_buyer, sold_price = p_price, sold_at = now() where id = p_listing_id;
  update public.market_offers set status = 'rejected', responded_at = now() where listing_id = p_listing_id and status = 'pending';
  insert into public.market_trades(listing_id, seller_id, buyer_id, kind, title, qty, price, fee)
  values (v_l.id, v_l.seller_id, p_buyer, v_l.kind, v_l.title, v_l.qty, p_price, v_fee) returning * into v_trade;
  return v_trade;
end $$;
revoke all on function public._mkt_settle(bigint, uuid, numeric) from public, anon, authenticated;

create or replace function public.mkt_buy(p_listing_id bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_price numeric; v_t public.market_trades;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select price into v_price from public.market_listings where id = p_listing_id and status = 'open';
  if not found then raise exception 'already_sold'; end if;
  v_t := public._mkt_settle(p_listing_id, v_uid, v_price);
  return jsonb_build_object('trade', to_jsonb(v_t), 'cash', (select cash from public.online_accounts where user_id = v_uid));
end $$;
grant execute on function public.mkt_buy(bigint) to authenticated;

create or replace function public.mkt_cancel_listing(p_id bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_l public.market_listings;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_l from public.market_listings where id = p_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_l.seller_id <> v_uid then raise exception 'forbidden'; end if;
  if v_l.status <> 'open' then raise exception 'already_sold'; end if;
  if v_l.kind = 'item' then
    insert into public.online_inventory(user_id, item_key, qty) values (v_uid, v_l.item_key, v_l.qty)
    on conflict (user_id, item_key) do update set qty = online_inventory.qty + excluded.qty;
  else
    insert into public.online_shareholders(company_id, user_id, shares, role) values (v_l.company_id, v_uid, v_l.qty, 'ceo')
    on conflict (company_id, user_id) do update set shares = online_shareholders.shares + excluded.shares;
  end if;
  update public.market_listings set status = 'cancelled' where id = p_id;
  update public.market_offers set status = 'withdrawn', responded_at = now() where listing_id = p_id and status = 'pending';
  return jsonb_build_object('status', 'cancelled');
end $$;
grant execute on function public.mkt_cancel_listing(bigint) to authenticated;

create or replace function public.mkt_offer(p_listing_id bigint, p_amount numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_l public.market_listings; v_o public.market_offers;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_amount is null or p_amount < 1 or p_amount > 1000000000000 then raise exception 'price_range'; end if;
  select * into v_l from public.market_listings where id = p_listing_id;
  if not found or v_l.status <> 'open' then raise exception 'already_sold'; end if;
  if v_l.seller_id = v_uid then raise exception 'self_trade'; end if;
  if (select count(*) from public.market_offers where listing_id = p_listing_id and buyer_id = v_uid and status = 'pending') >= 4 then raise exception 'offer_limit'; end if;
  insert into public.market_offers(listing_id, buyer_id, amount) values (p_listing_id, v_uid, p_amount) returning * into v_o;
  return to_jsonb(v_o);
end $$;
grant execute on function public.mkt_offer(bigint, numeric) to authenticated;

create or replace function public.mkt_offer_respond(p_offer_id bigint, p_accept boolean)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_o public.market_offers; v_l public.market_listings; v_t public.market_trades;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_o from public.market_offers where id = p_offer_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_o.status <> 'pending' then raise exception 'already_responded'; end if;
  select * into v_l from public.market_listings where id = v_o.listing_id for update;
  if v_l.seller_id <> v_uid then raise exception 'forbidden'; end if;
  if not coalesce(p_accept, false) then
    update public.market_offers set status = 'rejected', responded_at = now() where id = p_offer_id;
    return jsonb_build_object('status', 'rejected');
  end if;
  if v_l.status <> 'open' then raise exception 'already_sold'; end if;
  v_t := public._mkt_settle(v_l.id, v_o.buyer_id, v_o.amount);
  update public.market_offers set status = 'accepted', responded_at = now() where id = p_offer_id;
  return jsonb_build_object('status', 'accepted', 'trade', to_jsonb(v_t));
end $$;
grant execute on function public.mkt_offer_respond(bigint, boolean) to authenticated;

create or replace function public.mkt_rate(p_trade_id bigint, p_stars integer)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_t public.market_trades;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_stars is null or p_stars < 1 or p_stars > 5 then raise exception 'stars_range'; end if;
  select * into v_t from public.market_trades where id = p_trade_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_t.buyer_id = v_uid then
    update public.market_trades set seller_stars = p_stars where id = p_trade_id;
  elsif v_t.seller_id = v_uid then
    update public.market_trades set buyer_stars = p_stars where id = p_trade_id;
  else
    raise exception 'forbidden';
  end if;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.mkt_rate(bigint, integer) to authenticated;

-- ---- Ortak sirketler
create or replace function public.co_create(p_name text, p_sector text, p_invest numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_co public.online_companies; v_name text := left(trim(coalesce(p_name, '')), 30); v_sector text := coalesce(p_sector, 'tech');
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if char_length(v_name) < 3 then raise exception 'name_short'; end if;
  if v_sector not in ('tech','finance','energy','retail','food','auto','media','health','luxury','logistics','telecom','realestate','entertainment') then raise exception 'sector_invalid'; end if;
  if p_invest is null or p_invest < 10000 or p_invest > 5000000 then raise exception 'invest_range'; end if;
  if (select count(*) from public.online_companies where ceo_id = v_uid) >= 5 then raise exception 'company_limit'; end if;
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  update public.online_accounts set cash = cash - p_invest where user_id = v_uid and cash >= p_invest;
  if not found then raise exception 'no_cash'; end if;
  insert into public.online_companies(name, sector, ceo_id, total_shares, share_price, treasury, revenue)
  values (v_name, v_sector, v_uid, 1000000, round(p_invest / 1000000.0, 4), p_invest, round(p_invest * 0.25, 2)) returning * into v_co;
  insert into public.online_shareholders(company_id, user_id, shares, role) values (v_co.id, v_uid, 1000000, 'ceo');
  insert into public.company_ledger(company_id, user_id, kind, amount, note) values (v_co.id, v_uid, 'seed', p_invest, 'Kurulus sermayesi');
  insert into public.world_channels(id, kind, name, owner_id, ref_id, is_public) values ('company:' || v_co.id, 'company', v_name, v_uid, v_co.id::text, false) on conflict (id) do nothing;
  insert into public.world_channel_members(channel_id, user_id) values ('company:' || v_co.id, v_uid) on conflict do nothing;
  return to_jsonb(v_co);
end $$;
grant execute on function public.co_create(text, text, numeric) to authenticated;

create or replace function public.co_transfer_shares(p_company_id bigint, p_to_handle text, p_shares bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_co public.online_companies; v_to uuid; v_my bigint;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_co from public.online_companies where id = p_company_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_co.ceo_id <> v_uid then raise exception 'ceo_only'; end if;
  if p_shares is null or p_shares < 1 then raise exception 'shares_range'; end if;
  select user_id into v_to from public.online_profiles where handle = upper(trim(coalesce(p_to_handle, '')));
  if v_to is null then raise exception 'user_not_found'; end if;
  if v_to = v_uid then raise exception 'self'; end if;
  select shares into v_my from public.online_shareholders where company_id = p_company_id and user_id = v_uid for update;
  if v_my is null or v_my < p_shares then raise exception 'no_shares'; end if;
  update public.online_shareholders set shares = shares - p_shares where company_id = p_company_id and user_id = v_uid;
  insert into public.online_shareholders(company_id, user_id, shares, role) values (p_company_id, v_to, p_shares, 'partner')
  on conflict (company_id, user_id) do update set shares = online_shareholders.shares + excluded.shares;
  insert into public.world_channel_members(channel_id, user_id) values ('company:' || p_company_id, v_to) on conflict do nothing;
  insert into public.company_ledger(company_id, user_id, kind, amount, note) values (p_company_id, v_uid, 'transfer', p_shares, 'Ortaklik payi devri');
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.co_transfer_shares(bigint, text, bigint) to authenticated;

create or replace function public.co_set_role(p_company_id bigint, p_user_id uuid, p_role text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_co public.online_companies;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_co from public.online_companies where id = p_company_id;
  if not found then raise exception 'not_found'; end if;
  if v_co.ceo_id <> v_uid then raise exception 'ceo_only'; end if;
  if p_role not in ('cfo','coo','board','partner','manager') then raise exception 'role_invalid'; end if;
  update public.online_shareholders set role = p_role where company_id = p_company_id and user_id = p_user_id and role <> 'ceo';
  if not found then raise exception 'not_shareholder'; end if;
  insert into public.company_ledger(company_id, user_id, kind, amount, note) values (p_company_id, v_uid, 'role', 0, p_role);
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.co_set_role(bigint, uuid, text) to authenticated;

create or replace function public._co_finalize(p_prop_id bigint)
returns void language plpgsql security definer set search_path = public as $$
declare v_p public.company_proposals; v_co public.online_companies; v_total bigint; v_share record; v_cash numeric; v_amt numeric;
begin
  select * into v_p from public.company_proposals where id = p_prop_id for update;
  if not found or v_p.status <> 'open' then return; end if;
  select * into v_co from public.online_companies where id = v_p.company_id for update;
  v_total := v_co.total_shares;
  if v_p.yes_shares * 2 > v_total then
    update public.company_proposals set status = 'passed' where id = v_p.id;
  elsif v_p.no_shares * 2 >= v_total then
    update public.company_proposals set status = 'rejected' where id = v_p.id;
    insert into public.company_ledger(company_id, user_id, kind, amount, note) values (v_co.id, v_p.proposer_id, v_p.kind, 0, 'rejected');
    return;
  elsif v_p.closes_at <= now() then
    if v_p.yes_shares > v_p.no_shares then
      update public.company_proposals set status = 'passed' where id = v_p.id;
    else
      update public.company_proposals set status = 'rejected' where id = v_p.id;
      insert into public.company_ledger(company_id, user_id, kind, amount, note) values (v_co.id, v_p.proposer_id, v_p.kind, 0, 'rejected');
      return;
    end if;
  else
    return;
  end if;
  v_amt := least(v_p.amount, v_co.treasury);
  if v_p.kind = 'expand' and v_amt > 0 then
    update public.online_companies set treasury = treasury - v_amt, revenue = revenue + round(v_amt * 0.30, 2), share_price = round((treasury - v_amt) / total_shares, 4) where id = v_co.id;
  elsif v_p.kind = 'hire' and v_amt > 0 then
    update public.online_companies set treasury = treasury - v_amt, revenue = revenue + round(v_amt * 0.15, 2), share_price = round((treasury - v_amt) / total_shares, 4) where id = v_co.id;
  elsif v_p.kind = 'dividend' and v_amt > 0 then
    update public.online_companies set treasury = treasury - v_amt where id = v_co.id;
    for v_share in select user_id, shares from public.online_shareholders where company_id = v_co.id and shares > 0 loop
      insert into public.online_accounts(user_id) values (v_share.user_id) on conflict (user_id) do nothing;
      update public.online_accounts set cash = cash + round(v_amt * v_share.shares / v_total) where user_id = v_share.user_id;
    end loop;
  elsif v_p.kind = 'buyback' and v_amt > 0 then
    update public.online_companies set treasury = treasury - v_amt, share_price = greatest(0.0001, round(share_price * 1.08, 4)) where id = v_co.id;
  elsif v_p.kind = 'bonus' and v_amt > 0 then
    update public.online_companies set treasury = treasury - v_amt where id = v_co.id;
    insert into public.online_accounts(user_id) values (v_co.ceo_id) on conflict (user_id) do nothing;
    update public.online_accounts set cash = cash + v_amt where user_id = v_co.ceo_id;
  end if;
  insert into public.company_ledger(company_id, user_id, kind, amount, note) values (v_co.id, v_p.proposer_id, v_p.kind, v_amt, 'passed');
end $$;
revoke all on function public._co_finalize(bigint) from public, anon, authenticated;

create or replace function public.co_propose(p_company_id bigint, p_kind text, p_amount numeric, p_title text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_co public.online_companies; v_sh bigint; v_p public.company_proposals;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_co from public.online_companies where id = p_company_id for update;
  if not found then raise exception 'not_found'; end if;
  select shares into v_sh from public.online_shareholders where company_id = p_company_id and user_id = v_uid;
  if v_sh is null or v_sh <= 0 then raise exception 'not_shareholder'; end if;
  if p_kind not in ('expand','hire','dividend','buyback','bonus') then raise exception 'kind_invalid'; end if;
  if p_amount is null or p_amount < 100 then raise exception 'amount_range'; end if;
  if p_amount > v_co.treasury then raise exception 'over_treasury'; end if;
  if p_kind = 'bonus' and (v_uid = v_co.ceo_id or p_amount > v_co.treasury * 0.1) then raise exception 'bonus_forbidden'; end if;
  if (select count(*) from public.company_proposals where company_id = p_company_id and status = 'open') >= 4 then raise exception 'proposal_limit'; end if;
  insert into public.company_proposals(company_id, proposer_id, kind, amount, title) values (p_company_id, v_uid, p_kind, p_amount, left(coalesce(p_title, ''), 60)) returning * into v_p;
  insert into public.company_votes(proposal_id, user_id, choice, shares) values (v_p.id, v_uid, true, v_sh);
  update public.company_proposals set yes_shares = v_sh where id = v_p.id;
  return (select to_jsonb(company_proposals.*) from public.company_proposals where id = v_p.id);
end $$;
grant execute on function public.co_propose(bigint, text, numeric, text) to authenticated;

create or replace function public.co_vote(p_proposal_id bigint, p_yes boolean)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_p public.company_proposals; v_sh bigint; v_yes bigint; v_no bigint;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_p from public.company_proposals where id = p_proposal_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_p.status <> 'open' then raise exception 'closed'; end if;
  select shares into v_sh from public.online_shareholders where company_id = v_p.company_id and user_id = v_uid;
  if v_sh is null or v_sh <= 0 then raise exception 'not_shareholder'; end if;
  insert into public.company_votes(proposal_id, user_id, choice, shares) values (p_proposal_id, v_uid, coalesce(p_yes, false), v_sh)
  on conflict (proposal_id, user_id) do update set choice = excluded.choice, shares = excluded.shares, created_at = now();
  select coalesce(sum(shares) filter (where choice), 0), coalesce(sum(shares) filter (where not choice), 0) into v_yes, v_no from public.company_votes where proposal_id = p_proposal_id;
  update public.company_proposals set yes_shares = v_yes, no_shares = v_no where id = p_proposal_id;
  perform public._co_finalize(p_proposal_id);
  return (select to_jsonb(company_proposals.*) from public.company_proposals where id = p_proposal_id);
end $$;
grant execute on function public.co_vote(bigint, boolean) to authenticated;

-- ---- Yatirim / ortaklik
create or replace function public._co_do_invest(p_offer_id bigint, p_investor uuid, p_amount numeric, p_equity numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_o public.company_invest_offers; v_co public.online_companies; v_new bigint;
begin
  select * into v_o from public.company_invest_offers where id = p_offer_id for update;
  if not found then raise exception 'not_found'; end if;
  if p_investor = v_o.owner_id then raise exception 'owner_cannot_invest'; end if;
  if p_amount < 5000 or p_amount > 50000000 then raise exception 'amount_range'; end if;
  if p_equity < 1 or p_equity >= 50 then raise exception 'equity_range'; end if;
  insert into public.online_accounts(user_id) values (p_investor) on conflict (user_id) do nothing;
  update public.online_accounts set cash = cash - p_amount where user_id = p_investor and cash >= p_amount;
  if not found then raise exception 'no_cash'; end if;
  select * into v_co from public.online_companies where id = v_o.company_id for update;
  v_new := greatest(1, round(v_co.total_shares * p_equity / (100 - p_equity)));
  update public.online_companies set total_shares = total_shares + v_new, treasury = treasury + p_amount,
    share_price = round((treasury + p_amount) / (total_shares + v_new), 4) where id = v_co.id;
  insert into public.online_shareholders(company_id, user_id, shares, role) values (v_co.id, p_investor, v_new, 'board')
  on conflict (company_id, user_id) do update set shares = online_shareholders.shares + excluded.shares;
  insert into public.world_channel_members(channel_id, user_id) values ('company:' || v_co.id, p_investor) on conflict do nothing;
  insert into public.company_ledger(company_id, user_id, kind, amount, note) values (v_co.id, p_investor, 'invest', p_amount, 'Yatirim');
  update public.company_invest_offers set status = 'accepted', investor_id = p_investor, updated_at = now() where id = p_offer_id;
  return jsonb_build_object('shares', v_new, 'equity_pct', p_equity, 'amount', p_amount, 'company_id', v_co.id);
end $$;
revoke all on function public._co_do_invest(bigint, uuid, numeric, numeric) from public, anon, authenticated;

create or replace function public.co_invest_offer_create(p_company_id bigint, p_amount numeric, p_equity numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_co public.online_companies; v_o public.company_invest_offers;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_co from public.online_companies where id = p_company_id;
  if not found then raise exception 'not_found'; end if;
  if v_co.ceo_id <> v_uid then raise exception 'ceo_only'; end if;
  if p_amount is null or p_amount < 5000 or p_amount > 50000000 then raise exception 'amount_range'; end if;
  if p_equity is null or p_equity < 1 or p_equity >= 50 then raise exception 'equity_range'; end if;
  if (select count(*) from public.company_invest_offers where company_id = p_company_id and status in ('open','counter')) >= 3 then raise exception 'offer_limit'; end if;
  insert into public.company_invest_offers(company_id, owner_id, amount, equity_pct) values (p_company_id, v_uid, p_amount, p_equity) returning * into v_o;
  return to_jsonb(v_o);
end $$;
grant execute on function public.co_invest_offer_create(bigint, numeric, numeric) to authenticated;

create or replace function public.co_invest_accept(p_offer_id bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_o public.company_invest_offers;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_o from public.company_invest_offers where id = p_offer_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_o.status <> 'open' then raise exception 'not_available'; end if;
  return public._co_do_invest(p_offer_id, v_uid, v_o.amount, v_o.equity_pct);
end $$;
grant execute on function public.co_invest_accept(bigint) to authenticated;

create or replace function public.co_invest_counter(p_offer_id bigint, p_amount numeric, p_equity numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_o public.company_invest_offers;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_o from public.company_invest_offers where id = p_offer_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_o.status <> 'open' then raise exception 'not_available'; end if;
  if v_o.owner_id = v_uid then raise exception 'owner_cannot_counter'; end if;
  if p_amount is null or p_amount < 5000 or p_amount > 50000000 then raise exception 'amount_range'; end if;
  if p_equity is null or p_equity < 1 or p_equity >= 50 then raise exception 'equity_range'; end if;
  update public.company_invest_offers set status = 'counter', investor_id = v_uid, counter_amount = p_amount, counter_equity = p_equity, updated_at = now() where id = p_offer_id;
  return jsonb_build_object('status', 'counter');
end $$;
grant execute on function public.co_invest_counter(bigint, numeric, numeric) to authenticated;

create or replace function public.co_invest_counter_respond(p_offer_id bigint, p_accept boolean)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_o public.company_invest_offers;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_o from public.company_invest_offers where id = p_offer_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_o.owner_id <> v_uid then raise exception 'forbidden'; end if;
  if v_o.status <> 'counter' then raise exception 'not_available'; end if;
  if not coalesce(p_accept, false) then
    update public.company_invest_offers set status = 'rejected', updated_at = now() where id = p_offer_id;
    return jsonb_build_object('status', 'rejected');
  end if;
  return public._co_do_invest(p_offer_id, v_o.investor_id, v_o.counter_amount, v_o.counter_equity);
end $$;
grant execute on function public.co_invest_counter_respond(bigint, boolean) to authenticated;

create or replace function public.co_invest_respond(p_offer_id bigint, p_accept boolean)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_o public.company_invest_offers;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_o from public.company_invest_offers where id = p_offer_id for update;
  if not found then raise exception 'not_found'; end if;
  if v_o.owner_id <> v_uid then raise exception 'forbidden'; end if;
  if v_o.status not in ('open', 'counter') then raise exception 'not_available'; end if;
  update public.company_invest_offers set status = case when coalesce(p_accept, false) then 'cancelled' else 'rejected' end, updated_at = now() where id = p_offer_id;
  return jsonb_build_object('status', 'ok');
end $$;
grant execute on function public.co_invest_respond(bigint, boolean) to authenticated;

-- ---- Online klanlar
create or replace function public.clan_create(p_name text, p_tag text, p_color text, p_desc text, p_emblem text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_c public.online_clans; v_name text := left(trim(coalesce(p_name, '')), 24); v_tag text := upper(left(trim(coalesce(p_tag, '')), 4));
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if char_length(v_name) < 3 then raise exception 'name_short'; end if;
  if v_tag !~ '^[A-Z0-9]{2,4}$' then raise exception 'tag_invalid'; end if;
  if exists (select 1 from public.online_clan_members where user_id = v_uid) then raise exception 'already_in_clan'; end if;
  insert into public.online_clans(name, tag, owner_id, description, color, emblem) values (v_name, v_tag, v_uid, left(coalesce(p_desc, ''), 100),
    case when coalesce(p_color, '') ~ '^#[0-9a-fA-F]{6}$' then p_color else '#3b82f6' end, left(coalesce(p_emblem, 'shield'), 12)) returning * into v_c;
  insert into public.online_clan_members(clan_id, user_id, role) values (v_c.id, v_uid, 'leader');
  insert into public.world_channels(id, kind, name, owner_id, ref_id, is_public) values ('clan:' || v_c.id, 'clan', v_name, v_uid, v_c.id::text, false) on conflict (id) do nothing;
  insert into public.world_channel_members(channel_id, user_id) values ('clan:' || v_c.id, v_uid) on conflict do nothing;
  insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (v_c.id, v_uid, 'founded', 0, '');
  return to_jsonb(v_c);
end $$;
grant execute on function public.clan_create(text, text, text, text, text) to authenticated;

create or replace function public.clan_join(p_clan_id bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_c public.online_clans;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_c from public.online_clans where id = p_clan_id;
  if not found then raise exception 'not_found'; end if;
  if exists (select 1 from public.online_clan_members where user_id = v_uid) then raise exception 'already_in_clan'; end if;
  if (select count(*) from public.online_clan_members where clan_id = p_clan_id) >= 50 then raise exception 'clan_full'; end if;
  insert into public.online_clan_members(clan_id, user_id, role) values (p_clan_id, v_uid, 'member');
  insert into public.world_channel_members(channel_id, user_id) values ('clan:' || p_clan_id, v_uid) on conflict do nothing;
  insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (p_clan_id, v_uid, 'joined', 0, '');
  return to_jsonb(v_c);
end $$;
grant execute on function public.clan_join(bigint) to authenticated;

create or replace function public.clan_leave()
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members; v_cnt integer;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid;
  if not found then raise exception 'not_in_clan'; end if;
  select count(*) into v_cnt from public.online_clan_members where clan_id = v_m.clan_id;
  if v_m.role = 'leader' and v_cnt > 1 then raise exception 'leader_cannot_leave'; end if;
  delete from public.world_channel_members where channel_id = 'clan:' || v_m.clan_id and user_id = v_uid;
  delete from public.online_clan_members where clan_id = v_m.clan_id and user_id = v_uid;
  if v_cnt <= 1 then
    delete from public.online_clans where id = v_m.clan_id;
    delete from public.world_channels where id = 'clan:' || v_m.clan_id;
  else
    insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (v_m.clan_id, v_uid, 'left', 0, '');
  end if;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.clan_leave() to authenticated;

create or replace function public.clan_transfer_leader(p_new_leader uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid;
  if not found or v_m.role <> 'leader' then raise exception 'leader_only'; end if;
  if not exists (select 1 from public.online_clan_members where clan_id = v_m.clan_id and user_id = p_new_leader) then raise exception 'not_member'; end if;
  update public.online_clan_members set role = 'member' where clan_id = v_m.clan_id and user_id = v_uid;
  update public.online_clan_members set role = 'leader' where clan_id = v_m.clan_id and user_id = p_new_leader;
  update public.online_clans set owner_id = p_new_leader where id = v_m.clan_id;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.clan_transfer_leader(uuid) to authenticated;

create or replace function public.clan_deposit(p_amount numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members; v_co public.online_clans; v_xp numeric;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_amount is null or p_amount < 100 or p_amount > 10000000 then raise exception 'amount_range'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid;
  if not found then raise exception 'not_in_clan'; end if;
  update public.online_accounts set cash = cash - p_amount where user_id = v_uid and cash >= p_amount;
  if not found then raise exception 'no_cash'; end if;
  select * into v_co from public.online_clans where id = v_m.clan_id for update;
  v_xp := v_co.xp + round(p_amount * 0.001, 2);
  update public.online_clans set treasury = treasury + p_amount, xp = v_xp, level = least(10, 1 + floor(v_xp / 5000)::integer) where id = v_m.clan_id;
  update public.online_clan_members set contribution = contribution + p_amount where clan_id = v_m.clan_id and user_id = v_uid;
  insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (v_m.clan_id, v_uid, 'deposit', p_amount, '');
  return jsonb_build_object('cash', (select cash from public.online_accounts where user_id = v_uid), 'treasury', v_co.treasury + p_amount);
end $$;
grant execute on function public.clan_deposit(numeric) to authenticated;

create or replace function public.clan_withdraw(p_amount numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members; v_co public.online_clans;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_amount is null or p_amount < 100 or p_amount > 10000000 then raise exception 'amount_range'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid;
  if not found or v_m.role <> 'leader' then raise exception 'leader_only'; end if;
  select * into v_co from public.online_clans where id = v_m.clan_id for update;
  if v_co.treasury < p_amount then raise exception 'no_treasury'; end if;
  update public.online_clans set treasury = treasury - p_amount where id = v_m.clan_id;
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  update public.online_accounts set cash = cash + p_amount where user_id = v_uid;
  insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (v_m.clan_id, v_uid, 'withdraw', p_amount, '');
  return jsonb_build_object('cash', (select cash from public.online_accounts where user_id = v_uid), 'treasury', v_co.treasury - p_amount);
end $$;
grant execute on function public.clan_withdraw(numeric) to authenticated;

create or replace function public.clan_goal_create(p_kind text, p_target numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members; v_g public.online_clan_goals;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid;
  if not found or v_m.role not in ('leader', 'officer') then raise exception 'officer_only'; end if;
  if p_kind not in ('wealth','invest','social','trade') then raise exception 'kind_invalid'; end if;
  if p_target is null or p_target < 1000 or p_target > 10000000 then raise exception 'target_range'; end if;
  if (select count(*) from public.online_clan_goals where clan_id = v_m.clan_id and status = 'active') >= 3 then raise exception 'goal_limit'; end if;
  insert into public.online_clan_goals(clan_id, kind, target, reward) values (v_m.clan_id, p_kind, p_target, round(p_target * 0.15, 2)) returning * into v_g;
  return to_jsonb(v_g);
end $$;
grant execute on function public.clan_goal_create(text, numeric) to authenticated;

create or replace function public.clan_goal_contribute(p_goal_id bigint, p_amount numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members; v_g public.online_clan_goals; v_co public.online_clans; v_inc numeric;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_amount is null or p_amount < 100 or p_amount > 1000000 then raise exception 'amount_range'; end if;
  select * into v_g from public.online_clan_goals where id = p_goal_id for update;
  if not found or v_g.status <> 'active' then raise exception 'goal_inactive'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid and clan_id = v_g.clan_id;
  if not found then raise exception 'not_in_clan'; end if;
  update public.online_accounts set cash = cash - p_amount where user_id = v_uid and cash >= p_amount;
  if not found then raise exception 'no_cash'; end if;
  v_inc := least(p_amount, v_g.target - v_g.progress);
  update public.online_clan_goals set progress = progress + v_inc, status = case when progress + v_inc >= target then 'done' else 'active' end where id = p_goal_id;
  update public.online_clan_members set contribution = contribution + v_inc where clan_id = v_g.clan_id and user_id = v_uid;
  if v_g.progress + v_inc >= v_g.target then
    update public.online_clans set treasury = treasury + v_g.reward, xp = xp + round(v_g.target * 0.002, 2), level = least(10, 1 + floor((xp + round(v_g.target * 0.002, 2)) / 5000)::integer) where id = v_g.clan_id;
    insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (v_g.clan_id, v_uid, 'goal', v_g.target, v_g.kind);
  end if;
  return (select to_jsonb(online_clan_goals.*) from public.online_clan_goals where id = p_goal_id);
end $$;
grant execute on function public.clan_goal_contribute(bigint, numeric) to authenticated;

-- ---- Online etkinlikler
create or replace function public.ev_join(p_event_id bigint)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_e public.online_events; v_en public.online_event_entries;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_e from public.online_events where id = p_event_id;
  if not found then raise exception 'not_found'; end if;
  if now() < v_e.starts_at - interval '1 hour' or now() > v_e.ends_at then raise exception 'event_closed'; end if;
  insert into public.online_event_entries(event_id, user_id) values (p_event_id, v_uid)
  on conflict (event_id, user_id) do update set user_id = excluded.user_id returning * into v_en;
  return to_jsonb(v_en);
end $$;
grant execute on function public.ev_join(bigint) to authenticated;

create or replace function public.ev_claim(p_event_id bigint, p_score numeric)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_e public.online_events; v_en public.online_event_entries; v_score numeric; v_reward numeric;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  select * into v_e from public.online_events where id = p_event_id;
  if not found then raise exception 'not_found'; end if;
  if now() < v_e.starts_at or now() > v_e.ends_at + interval '24 hours' then raise exception 'event_closed'; end if;
  select * into v_en from public.online_event_entries where event_id = p_event_id and user_id = v_uid for update;
  if not found then raise exception 'not_joined'; end if;
  if v_en.claimed then raise exception 'already_claimed'; end if;
  v_score := greatest(0, least(coalesce(p_score, 0), 100));
  v_reward := round(least(v_e.reward, 5000) * (0.5 + v_score / 200.0), 2);
  insert into public.online_accounts(user_id) values (v_uid) on conflict (user_id) do nothing;
  update public.online_accounts set cash = cash + v_reward where user_id = v_uid;
  update public.online_event_entries set score = v_score, reward = v_reward, claimed = true where event_id = p_event_id and user_id = v_uid;
  return jsonb_build_object('score', v_score, 'reward', v_reward, 'cash', (select cash from public.online_accounts where user_id = v_uid));
end $$;
grant execute on function public.ev_claim(bigint, numeric) to authenticated;

-- ---- Kanallar: grup olusturma / davet / katilim
create or replace function public.chan_create_group(p_name text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_id text; v_c public.world_channels; v_n text := left(trim(coalesce(p_name, '')), 30);
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if char_length(v_n) < 2 then raise exception 'name_short'; end if;
  if (select count(*) from public.world_channels where owner_id = v_uid and kind = 'group') >= 5 then raise exception 'group_limit'; end if;
  v_id := 'group:' || substr(replace(v_uid::text, '-', ''), 1, 6) || '_' || floor(extract(epoch from now()))::bigint::text;
  insert into public.world_channels(id, kind, name, owner_id, ref_id, is_public) values (v_id, 'group', v_n, v_uid, '', false) returning * into v_c;
  insert into public.world_channel_members(channel_id, user_id) values (v_id, v_uid);
  return to_jsonb(v_c);
end $$;
grant execute on function public.chan_create_group(text) to authenticated;

create or replace function public.chan_join_group(p_channel_id text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if not exists (select 1 from public.world_channels where id = p_channel_id and (is_public or kind in ('region', 'group'))) then
    raise exception 'forbidden';
  end if;
  if (select count(*) from public.world_channel_members where user_id = v_uid) >= 30 then raise exception 'channel_limit'; end if;
  insert into public.world_channel_members(channel_id, user_id) values (p_channel_id, v_uid) on conflict do nothing;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.chan_join_group(text) to authenticated;

create or replace function public.chan_leave(p_channel_id text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  delete from public.world_channel_members where channel_id = p_channel_id and user_id = v_uid;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.chan_leave(text) to authenticated;

-- ---- Moderasyon
create or replace function public.onl_block(p_user uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_user is null or p_user = v_uid then raise exception 'invalid'; end if;
  insert into public.user_blocks(blocker, blocked) values (v_uid, p_user) on conflict do nothing;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.onl_block(uuid) to authenticated;

create or replace function public.onl_unblock(p_user uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  delete from public.user_blocks where blocker = v_uid and blocked = p_user;
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.onl_unblock(uuid) to authenticated;

create or replace function public.onl_report(p_kind text, p_target_id text, p_reason text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_kind not in ('message','profile','post','listing','company') then raise exception 'kind_invalid'; end if;
  if char_length(coalesce(p_target_id, '')) < 1 or char_length(p_target_id) > 80 then raise exception 'target_invalid'; end if;
  if (select count(*) from public.content_reports where reporter = v_uid and created_at > now() - interval '1 hour') >= 20 then raise exception 'report_limit'; end if;
  insert into public.content_reports(reporter, kind, target_id, reason) values (v_uid, p_kind, p_target_id, left(coalesce(p_reason, ''), 200));
  return jsonb_build_object('ok', true);
end $$;
grant execute on function public.onl_report(text, text, text) to authenticated;

-- ---- Liderlik tablolari (kategori x donem)
create or replace function public.onl_leaderboard(p_category text default 'wealth', p_period text default 'all')
returns table(rank integer, user_id uuid, handle text, display_name text, country text, company_name text, value numeric, secondary numeric, clan_tag text, delta numeric)
language sql stable security definer set search_path = public as $$
  with win as (
    select case p_period when 'daily' then 1 when 'weekly' then 7 when 'monthly' then 30 else 3650 end as days
  ), base as (
    select p.user_id, p.handle, p.display_name, p.country, p.company_name, p.clan_tag, p.show_company,
      case p_category when 'wealth' then p.total_wealth when 'company' then p.company_value when 'revenue' then p.revenue
        when 'fame' then p.fame when 'followers' then p.followers when 'media' then p.media_power::numeric
        when 'investor' then coalesce(a.cash, 0) else p.total_wealth end as val,
      case p_category when 'fame' then p.followers when 'wealth' then p.company_value else p.total_wealth end as sec,
      coalesce((select s.total_wealth from public.online_stats s, win w where s.user_id = p.user_id and s.day >= current_date - w.days and s.day < current_date order by s.day asc limit 1), null) as start_wealth_prev,
      p.total_wealth as cur_wealth
    from public.online_profiles p left join public.online_accounts a on a.user_id = p.user_id
  ), calc as (
    select b.*,
      case p_period
        when 'all' then b.val
        when 'daily' then b.val - coalesce((select s.total_wealth from public.online_stats s where s.user_id = b.user_id and s.day = current_date limit 1), b.cur_wealth)
        else b.val - coalesce(b.start_wealth_prev, b.cur_wealth)
      end as metric,
      case p_period
        when 'all' then 0
        when 'daily' then b.val - coalesce((select s.total_wealth from public.online_stats s where s.user_id = b.user_id and s.day = current_date limit 1), b.cur_wealth)
        else b.val - coalesce(b.start_wealth_prev, b.cur_wealth)
      end as dlt
    from base b
  )
  select (row_number() over (order by c.metric desc nulls last, c.val desc))::integer as rank,
    c.user_id, c.handle, c.display_name, c.country,
    case when c.show_company then c.company_name else '' end as company_name,
    c.val, c.sec, c.clan_tag, c.dlt as delta
  from calc c
  order by c.metric desc nulls last, c.val desc
  limit 100;
$$;
grant execute on function public.onl_leaderboard(text, text) to authenticated;

create or replace function public.clan_leaderboard()
returns table(rank integer, id bigint, name text, tag text, level integer, treasury numeric, members integer, total_wealth numeric)
language sql stable security definer set search_path = public as $$
  select (row_number() over (order by c.treasury + c.level * 10000 + coalesce(m.w, 0) * 0.05 desc))::integer as rank,
    c.id, c.name, c.tag, c.level, c.treasury, coalesce(m.n, 0)::integer as members, coalesce(m.w, 0) as total_wealth
  from public.online_clans c
  left join (select cm.clan_id, count(*) as n, coalesce(sum(p.total_wealth), 0) as w from public.online_clan_members cm left join public.online_profiles p on p.user_id = cm.user_id group by cm.clan_id) m on m.clan_id = c.id
  order by 8 desc
  limit 50;
$$;
grant execute on function public.clan_leaderboard() to authenticated;

-- ============================================================================
-- BASLANGIC VERILERI: bolgesel kanallar + 10 gunluk online etkinlik takvimi
-- ============================================================================
insert into public.world_channels(id, kind, name, owner_id, ref_id, is_public) values
  ('region:tr', 'region', 'Türkiye', null, 'tr', true),
  ('region:eu', 'region', 'Avrupa', null, 'eu', true),
  ('region:na', 'region', 'Kuzey Amerika', null, 'na', true),
  ('region:as', 'region', 'Asya-Pasifik', null, 'as', true),
  ('region:me', 'region', 'Orta Doğu & Afrika', null, 'me', true),
  ('region:sa', 'region', 'Güney Amerika', null, 'sa', true)
on conflict (id) do nothing;

do $$
declare
  g integer; k text; kinds text[] := array['summit','techfair','ma_week','trade_fair','media_fest','fan_meet','clan_cup','econ_race'];
  t text; d text; s timestamptz; e timestamptz; rw numeric;
begin
  for g in 0..9 loop
    for k in 0..3 loop
      t := kinds[1 + ((g * 4 + k) % array_length(kinds, 1))];
      s := (current_date + g)::timestamptz + (k * 6) * interval '1 hour';
      e := s + interval '5 hours';
      rw := case t when 'summit' then 2500 when 'ma_week' then 3000 when 'trade_fair' then 2000 when 'media_fest' then 2200 when 'fan_meet' then 1800 when 'clan_cup' then 2600 when 'econ_race' then 2400 else 2000 end;
      d := 'online_event_desc_' || t;
      if not exists (select 1 from public.online_events ev where ev.kind = t and ev.starts_at = s) then
        insert into public.online_events(kind, title, description, starts_at, ends_at, reward) values (t, 'online_event_title_' || t, d, s, e, rw);
      end if;
    end loop;
  end loop;
end $$;

-- ============================================================================
-- Eski kalan test/gelistirme verilerini temizleme (opsiyonel; zararsiz)
-- ============================================================================
select 'online_ecosystem_ok' as result;
