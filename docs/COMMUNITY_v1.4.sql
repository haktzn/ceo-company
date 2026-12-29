-- ============================================================================================
-- CEO Company v1.4.0 — "Topluluk & Düzeltmeler" sunucu şeması (BÖLÜM 21)
-- Idempotent: SQL Editor'de bir kez çalıştırılır (tekrar çalıştırmak zararsızdır).
--   1) game_config        : yönetici genel ayarları (kumarhane oranları) — herkes okur, yalnız yönetici yazar (RPC)
--   2) market_shocks      : yönetici borsa müdahaleleri (tüm piyasa / tek hisse) — herkes okur, yalnız yönetici yazar (RPC)
--   3) online_clan_supports + clan_support(p_to uuid): online klan üyelerine günlük destek (üye katkısı + XP)
-- Yönetici kontrolü: oturumdaki JWT e-postası yönetici hesabının e-postası olmalıdır. Bu herkese açık kopyada adres
-- 'yonetici-epostan@ornek.com' ile gizlenmiştir; kendi projenizde çalıştırmadan önce bu adresi kendi yönetici e-postanızla değiştirin.
-- ============================================================================================

-- ---------------------------------------------------------------- 1) Genel ayarlar
create table if not exists public.game_config (
  key text primary key,
  value jsonb not null default '{}'::jsonb,
  updated_by text not null default '',
  updated_at timestamptz not null default now()
);
alter table public.game_config enable row level security;
drop policy if exists game_config_read on public.game_config;
create policy game_config_read on public.game_config for select to authenticated using (true);
grant select on public.game_config to authenticated;

-- ---------------------------------------------------------------- 2) Borsa müdahaleleri
create table if not exists public.market_shocks (
  id bigserial primary key,
  ticker text not null default '',
  pct numeric not null check (pct >= -0.9 and pct <= 4.0),
  note text not null default '',
  created_by text not null default '',
  created_at timestamptz not null default now()
);
alter table public.market_shocks enable row level security;
drop policy if exists market_shocks_read on public.market_shocks;
create policy market_shocks_read on public.market_shocks for select to authenticated using (true);
grant select on public.market_shocks to authenticated;
create index if not exists market_shocks_created_idx on public.market_shocks (created_at desc);

-- Yönetici RPC: genel ayar yaz (allowed keys: casino_odds)
create or replace function public.admin_set_config(p_key text, p_value jsonb)
returns jsonb language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then raise exception 'auth_required'; end if;
  if coalesce(auth.jwt() ->> 'email', '') <> 'yonetici-epostan@ornek.com' then raise exception 'admin_only'; end if;
  if p_key is null or p_key not in ('casino_odds') then raise exception 'kind_invalid'; end if;
  insert into public.game_config(key, value, updated_by, updated_at)
  values (p_key, coalesce(p_value, '{}'::jsonb), coalesce(auth.jwt() ->> 'email', ''), now())
  on conflict (key) do update set value = excluded.value, updated_by = excluded.updated_by, updated_at = now();
  return jsonb_build_object('ok', true, 'key', p_key, 'updated_at', now());
end $$;
revoke all on function public.admin_set_config(text, jsonb) from public, anon;
grant execute on function public.admin_set_config(text, jsonb) to authenticated;

-- Yönetici RPC: borsa müdahalesi yayınla (p_ticker = '' → tüm piyasa)
create or replace function public.admin_market_shock(p_ticker text, p_pct numeric, p_note text default '')
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_row public.market_shocks;
begin
  if auth.uid() is null then raise exception 'auth_required'; end if;
  if coalesce(auth.jwt() ->> 'email', '') <> 'yonetici-epostan@ornek.com' then raise exception 'admin_only'; end if;
  if p_pct is null or p_pct < -0.9 or p_pct > 4.0 then raise exception 'amount_range'; end if;
  insert into public.market_shocks(ticker, pct, note, created_by)
  values (upper(trim(coalesce(p_ticker, ''))), p_pct, left(coalesce(p_note, ''), 120), coalesce(auth.jwt() ->> 'email', ''))
  returning * into v_row;
  return jsonb_build_object('id', v_row.id, 'ticker', v_row.ticker, 'pct', v_row.pct, 'created_at', v_row.created_at);
end $$;
revoke all on function public.admin_market_shock(text, numeric, text) from public, anon;
grant execute on function public.admin_market_shock(text, numeric, text) to authenticated;

-- ---------------------------------------------------------------- 3) Online klan üye desteği
create table if not exists public.online_clan_supports (
  clan_id bigint not null references public.online_clans(id) on delete cascade,
  from_user uuid not null,
  to_user uuid not null,
  day date not null default current_date,
  created_at timestamptz not null default now(),
  primary key (clan_id, from_user, to_user, day)
);
alter table public.online_clan_supports enable row level security;
drop policy if exists online_clan_supports_read on public.online_clan_supports;
create policy online_clan_supports_read on public.online_clan_supports for select to authenticated using (true);
grant select on public.online_clan_supports to authenticated;

create or replace function public.clan_support(p_to uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_m public.online_clan_members; v_t public.online_clan_members;
begin
  if v_uid is null then raise exception 'auth_required'; end if;
  if p_to is null or p_to = v_uid then raise exception 'self'; end if;
  select * into v_m from public.online_clan_members where user_id = v_uid;
  if not found then raise exception 'not_in_clan'; end if;
  select * into v_t from public.online_clan_members where clan_id = v_m.clan_id and user_id = p_to for update;
  if not found then raise exception 'not_member'; end if;
  if exists (select 1 from public.online_clan_supports where clan_id = v_m.clan_id and from_user = v_uid and to_user = p_to and day = current_date) then
    raise exception 'already_supported';
  end if;
  insert into public.online_clan_supports(clan_id, from_user, to_user) values (v_m.clan_id, v_uid, p_to);
  update public.online_clan_members set contribution = contribution + 500 where clan_id = v_m.clan_id and user_id = p_to;
  update public.online_clan_members set contribution = contribution + 100 where clan_id = v_m.clan_id and user_id = v_uid;
  insert into public.online_clan_ledger(clan_id, user_id, kind, amount, note) values (v_m.clan_id, v_uid, 'support', 500, 'member_support');
  update public.online_clans set xp = xp + 5 where id = v_m.clan_id;
  return jsonb_build_object('ok', true, 'to', p_to, 'clan_id', v_m.clan_id, 'to_contribution', v_t.contribution + 500);
end $$;
revoke all on function public.clan_support(uuid) from public, anon;
grant execute on function public.clan_support(uuid) to authenticated;

-- ---------------------------------------------------------------- 4) Sesli arama sinyalleri (chat_messages.kind)
-- v1.4.0: arkadaşlar arası sesli arama sinyalleri (call / call_accept / call_decline / call_end) DM kanalına küçük bir
-- mesaj satırı olarak yazılır; gövde arama kimliğidir (4–40 karakter). Mevcut CHECK kısıtları genişletilir.
alter table public.chat_messages drop constraint if exists chat_messages_kind_check;
alter table public.chat_messages add constraint chat_messages_kind_check
  check (kind in ('text','voice','call','call_accept','call_decline','call_end'));
alter table public.chat_messages drop constraint if exists chat_messages_check1;
alter table public.chat_messages add constraint chat_messages_check1
  check (
    (kind = 'text' and char_length(body) between 1 and 500)
    or (kind = 'voice' and audio_path <> '' and char_length(audio_path) < 300)
    or (kind in ('call','call_accept','call_decline','call_end') and char_length(body) between 4 and 40 and audio_path = '' and duration_ms = 0)
  );

select 'community_v14_ok' as result;
