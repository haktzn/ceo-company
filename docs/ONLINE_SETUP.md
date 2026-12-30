# CEO Company — Online Kurulum Kılavuzu (Supabase)

> **v1.5.0 "Arayüz Yenileme" notu:** Bu sürüm yalnızca arayüz/menü/tema katmanını yeniler; **Supabase şeması, RLS politikaları, RPC'ler ve istemci kimlik doğrulama akışı değişmedi.** Yeni SQL çalıştırmanız gerekmez. Giriş ekranındaki Göster/Gizle düğmesi, durum rozeti ve temalar mevcut `Auth` akışını (e-posta+şifre, Google, Discord, misafir, hesap bağlama) kullanır. Online Dünya menüde "Online & Topluluk" kategorisindedir (10 girişli grup korunur).

> **DURUM (v1.0.0) — HER ŞEY KURULU VE ÇALIŞIYOR:**
> - **Supabase:** `https://mijkpyqczhnfwcmzyyhq.supabase.co` (publishable key oyunun içinde gömülü).
>   `leaderboard`, `players`, `events`, `feedback`, `clans` tabloları + RLS kuruldu. E-posta + şifre girişi açık (e-posta onayı kapalı).
> - **Anonim misafir oturumu (v1.0.0):** Authentication → Sign In / Providers → **Allow anonymous sign-ins** açıldı. `POST /auth/v1/signup` gövdesi `{}` ile anonim oturum döner (uuid + `is_anonymous: true`); oyun bunu `Auth.continue_as_guest()` ile açar. RLS politikaları `authenticated` rolüne yazıldığı için anonim kullanıcılar da (rol `authenticated`dır) sohbet, arkadaşlık, liderlik tablosu ve oyuncu haberlerini kullanabilir. İstersen SQL Editor'de `chat_messages`'a anonim kullanıcı için farklı kural yazabilirsin; varsayılan yeterlidir.
> - **Sohbet (v0.9.8):** `chat_profiles`, `chat_friends`, `chat_messages` tabloları + RLS ve herkese açık `chat_voice` Storage bucket'ı kuruldu (aşağıdaki "Sohbet" bölümü). Canlı test: 30/30 RLS + 24/24 uçtan uca (arkadaşlık, DM, sesli mesaj yükleme/indirme).
> - **Google ile giriş:** Google Cloud projesi `ceo-company`, OAuth client `CEO Company Web`
>   (redirect: `https://mijkpyqczhnfwcmzyyhq.supabase.co/auth/v1/callback`), yayın durumu **In production**.
>   Supabase → Providers → Google **ENABLED**. Uçtan uca test edildi (token döndü).
> - **Discord ile giriş:** Discord uygulaması `CEO Company` (Client ID `1585614714614972458`),
>   redirect: `https://mijkpyqczhnfwcmzyyhq.supabase.co/auth/v1/callback`. Supabase → Providers → Discord **ENABLED**.
>   Uçtan uca test edildi (token döndü, provider=discord).
> - **Supabase URL Configuration:** Site URL `http://127.0.0.1:53682`, Redirect URL `http://127.0.0.1:53682/callback`.
> - Google OAuth uygulaması doğrulanmamış (unverified) durumdadır; ilk girişte Google "bu uygulama doğrulanmadı"
>   uyarısı gösterebilir → "Gelişmiş → CEO Company (güvenli olmayan) sayfasına git" ile devam edilir.
>   Temel kapsamlar (email, profile, openid) kullanıldığı için ek doğrulama gerekmez.

Bu kılavuz; Google ile giriş, Discord ile giriş, e-posta + şifre ile online hesap ve
dünya çapında **Online Liderlik Tablosu**'nu açmak içindir. Hepsi **ücretsizdir**.

---

## 0) Bu projede kurulu olan tablolar (SQL Editor'de çalıştırıldı)

`leaderboard`, `players`, `events`, `feedback`, `clans` tabloları ve Row Level Security politikaları (sohbet tabloları için "Sohbet (v0.9.8)" bölümüne bak):

```sql
-- Liderlik tablosu (herkes okur, herkes kendi satırını yazabilir)
create table if not exists public.leaderboard (
  id text primary key, name text not null, company text not null,
  net_worth numeric not null default 0, day integer not null default 1,
  provider text default '', daily_change numeric not null default 0,
  updated_at timestamptz not null default now()
);
-- v0.9.7: günlük kâr/zarar sütunu (eski kurulumlarda tek satır yeterli)
alter table public.leaderboard add column if not exists daily_change numeric not null default 0;
alter table public.leaderboard enable row level security;
create policy "leaderboard_read_all" on public.leaderboard for select using (true);
create policy "leaderboard_insert_all" on public.leaderboard for insert with check (true);
create policy "leaderboard_update_all" on public.leaderboard for update using (true) with check (true);

-- Klanlar (v0.9.7: oyuncuların kurduğu klanlar; herkes okur, herkes kendi klanını yazar)
create table if not exists public.clans (
  id text primary key,
  name text not null,
  tag text not null,
  owner_id text not null default '',
  owner_name text not null default '',
  description text not null default '',
  color text not null default '#3b82f6',
  level integer not null default 1,
  xp numeric not null default 0,
  treasury numeric not null default 0,
  member_count integer not null default 1,
  updated_at timestamptz not null default now()
);
alter table public.clans enable row level security;
create policy "clans_read_all" on public.clans for select using (true);
create policy "clans_insert_all" on public.clans for insert with check (true);
create policy "clans_update_all" on public.clans for update using (true) with check (true);

-- Oyuncular (telemetri; yalnızca yönetici e-postası okuyabilir)
create table if not exists public.players (
  id text primary key, name text, email text, provider text, device text,
  suspicion integer default 0, status text default 'temiz', net_worth numeric default 0,
  day integer default 1, last_seen timestamptz default now(), flags jsonb default '[]'::jsonb
);
alter table public.players enable row level security;
create policy players_insert on public.players for insert with check (true);
create policy players_update on public.players for update using (true) with check (true);
create policy players_admin_read on public.players for select
  using ((auth.jwt() ->> 'email') = 'yonetici-epostan@ornek.com');

-- Olay kayıtları (giriş/çıkış, hile kullanımı, kurcalama...)
create table if not exists public.events (
  id bigserial primary key, player_id text, name text, kind text, detail text,
  severity integer default 0, device text, created_at timestamptz default now()
);
alter table public.events enable row level security;
create policy events_insert on public.events for insert with check (true);
create policy events_admin_read on public.events for select
  using ((auth.jwt() ->> 'email') = 'yonetici-epostan@ornek.com');

-- Geri bildirimler (herkes gönderir, yalnızca yönetici okur)
create table if not exists public.feedback (
  id bigserial primary key, player_id text, name text, email text, provider text,
  category text, message text, contact text, device text, created_at timestamptz default now()
);
alter table public.feedback enable row level security;
create policy feedback_insert on public.feedback for insert with check (true);
create policy feedback_admin_read on public.feedback for select
  using ((auth.jwt() ->> 'email') = 'yonetici-epostan@ornek.com');

grant select, insert, update on public.players to anon, authenticated;
grant select, insert on public.events to anon, authenticated;
grant select, insert on public.feedback to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
```

---

## Online Ekosistem (v1.2.0) — çok oyunculu ekonomi, pazar yeri, ortak şirketler, klanlar, etkinlikler, kanallar

Tam şema tek dosyadır: [`docs/ONLINE_ECOSYSTEM_v1.2.sql`](ONLINE_ECOSYSTEM_v1.2.sql). Bu projede **SQL Editor'de çalıştırıldı** ve `online_ecosystem_ok` döndü. Başka bir Supabase projesine taşırken dosyayı olduğu gibi çalıştır (idempotent: `create table if not exists`, `create or replace function`, `drop policy if exists`).

**Tasarım kararları**

- **Sunucu tarafı otorite:** Para, hisse, ürün, kasa ve ödül hareketlerinin tamamı `SECURITY DEFINER` RPC'lerde `FOR UPDATE` kilidiyle yapılır; istemci (`scripts/core/online.gd`, autoload **`Online`**) yalnızca istek yollar. Tablolara doğrudan yazma yoktur (RLS: yalnızca `select`; güvenli doğrudan yazmalar: kanal mesajı, online gönderi, beğeni, yorum, takip — hepsi `auth.uid()` sahiplik denetimli).
- **Çevrimdışı kayıt sunucuya yüklenmez.** Online ekonominin kendi cüzdanı vardır (`online_accounts.cash`, başlangıç 50.000 $). Tek köprü **`onl_deposit`**: günlük en fazla **50.000 $**, tek seferde 100–50.000 $, yatırım geri çekilemez. Ürün envanteri (`online_inventory`) yalnızca online mağazadan (`onl_buy_item`) ve pazar yerinden gelir; `onl_grant_item` 1–5 adet ve toplam 50 ürün sınırıyla test/ödül amaçlıdır.
- **RPC'ler:** `onl_sync_profile`, `onl_deposit`, `onl_grant_item`, `onl_buy_item`, `mkt_create_listing`, `mkt_buy`, `mkt_cancel_listing`, `mkt_offer`, `mkt_offer_respond`, `mkt_rate`, `co_create`, `co_transfer_shares`, `co_set_role`, `co_propose`, `co_vote`, `co_invest_offer_create`, `co_invest_accept`, `co_invest_counter`, `co_invest_counter_respond`, `co_invest_respond`, `clan_create`, `clan_join`, `clan_leave`, `clan_transfer_leader`, `clan_deposit`, `clan_withdraw`, `clan_goal_create`, `clan_goal_contribute`, `ev_join`, `ev_claim`, `chan_create_group`, `chan_join_group`, `chan_leave`, `onl_block`, `onl_unblock`, `onl_report`, `onl_leaderboard`, `clan_leaderboard` (+ iç yardımcılar `_mkt_settle`, `_co_finalize`, `_co_do_invest`, `world_can_read` — istemciye kapalı).
- **Marketplace:** ürün (`item`) ve hisse (`shares`) ilanları; satışta varlık emanete (escrow) alınır, alıcı `mkt_buy` ile öder, satıcıya **%5 komisyon** kesilerek ödenir. Teklif (ilan başına 4 bekleyen), kabul/red, işlem sonrası 1–5 yıldız (`seller_stars` / `buyer_stars`). Açık ilan sınırı 12.
- **Ortak şirketler:** 1.000.000 hisse, kuruluş 10.000–5.000.000 $ (kişi başı en fazla 5 şirket). Roller: `ceo/cfo/coo/board/partner/manager`. Oylamalar **hisse ağırlıklı**: > %50 evet → geçer; ≥ %50 hayır → red; süre (48 sa) dolunca evet > hayır ise geçer. Öneriler: `expand` (+%30 gelir), `hire` (+%15 gelir), `dividend` (ortaklara pay), `buyback` (fiyat +%8), `bonus` (kasanın ≤ %10'u, CEO kendi primine oy veremez). Yatırım: hisse karşılığı teklif (%1–49) → yatırımcı kabul eder ya da karşı teklif verir → sahip kabul/red eder; kabulde yeni hisse ihraç edilir (seyreltme).
- **Online klanlar:** benzersiz ad + 2–4 harfli etiket, seviye 1–10, kasa, 50 üye sınırı, roller `leader/officer/member`. Hedefler (`wealth/invest/social/trade`, 1.000–10.000.000 $, en fazla 3 aktif): üyeler katkı verir, hedef tamamlanınca kasa + %15 ödül kazanır. Kasa bağışı online cüzdandan; çekim yalnızca lider (klandan ayrılırken tek üye kaldıysa klan silinir).
- **Online etkinlikler:** 8 tür (`summit`, `techfair`, `ma_week`, `trade_fair`, `media_fest`, `fan_meet`, `clan_cup`, `econ_race`). Katılım penceresi: başlangıçtan **1 saat önce** ile bitiş arası (`ev_join`). Ödül: bitişten sonra **24 saate kadar**, etkinlik başına bir kez: `ödül = min(reward, 5000) × (0.5 + puan/200)`, puan 0–100 (istemci son 24 saatteki online hareketlilikten hesaplar: ticaret, şirket defteri, paylaşım, klan katkısı, şöhret).
- **Kanallar:** `world_channels` (`region` herkese açık; `clan`, `company`, `group` üyelikle okunur — `world_can_read`), `world_messages` RLS ile okunur/yazılır (gönderen `auth.uid()`). 6 bölgesel kanal: `region:tr/eu/na/as/me/sa`. Grup: en fazla 5 grup kurabilirsin, en fazla 30 kanala üye olabilirsin. İstemci **3 saniyede bir** yalnızca son mesaj id'sinden yenisini çeker (polling); Realtime yoktur. **Canlı sesli odalar bu sürümde yoktur** — sesli iletişim Sohbet sekmesindeki sesli mesajlardır (WebRTC + TURN altyapısı gerekir).
- **Moderasyon:** `user_blocks` (engelle / kaldır; engellenen oyuncunun kanal mesajları istemcide gizlenir), `content_reports` (mesaj/profil/gönderi/ilan/şirket; saatte en fazla 20). Şikâyetler yalnızca yönetici tarafından okunur.
- **Online sosyal:** `online_posts` (Instory/ViewTube/TikWave başlığı), `online_post_likes`, `online_post_comments`, `online_follows` — doğrudan tabloya yazılır, RLS `auth.uid()` dışına yazmayı reddeder.
- **Liderlik:** `onl_leaderboard(kategori, dönem)` → 7 kategori (`wealth`, `company`, `revenue`, `fame`, `followers`, `media`, `investor`) × 4 dönem (`daily`, `weekly`, `monthly`, `all`). Günlük/haftalık/aylık sıralama `online_stats` günlük anlık görüntüsüne göre değişimi (`delta`) sıralar (`investor` = online nakit). Ayrıca `clan_leaderboard()`.
- **Profil:** `online_profiles` — `handle` = uuid'nin ilk 6 hex'i (büyük harf; sohbet etiketiyle aynı). Gizlilik: `show_company`, `show_wealth`, `show_online`. `onl_sync_profile` oyunda 60 saniyede bir + her açılışta çağrılır, `online_stats` günlük satırını yazar.

**Etkinlik tohumu (40 etkinlik / 10 gün):** şema dosyası 10 gün boyunca her gün 4 etkinlik (00:00, 06:00, 12:00, 18:00 UTC; 5 saat) oluşturur. Tohum tarihten 10 gün sonra biter; yeni etkinlik üretmek için SQL Editor'de (idempotent):

```sql
insert into public.online_events(kind, title, description, starts_at, ends_at, reward)
select (array['summit','techfair','ma_week','trade_fair','media_fest','fan_meet','clan_cup','econ_race'])[1 + ((g * 4 + k) % 8)],
       (array['summit','techfair','ma_week','trade_fair','media_fest','fan_meet','clan_cup','econ_race'])[1 + ((g * 4 + k) % 8)],
       '', (current_date + g)::timestamptz + (k * 6) * interval '1 hour',
       (current_date + g)::timestamptz + (k * 6 + 5) * interval '1 hour', 1000
from generate_series(0, 9) g, generate_series(0, 3) k
where not exists (select 1 from public.online_events e where e.starts_at = (current_date + g)::timestamptz + (k * 6) * interval '1 hour');
```

**Canlı duman testi (geliştirici):** `docs/ONLINE_ECOSYSTEM_v1.2.sql` uygulandıktan sonra iki geçici `eco.test.*@example.com` hesabıyla RPC/RLS akışı (61 kontrol: yatırım sınırı, online mağaza, escrow + komisyon, teklif, şirket/oylama/yatırım, klan kasası/hedef, etkinlik, kanal RLS, engelleme/şikâyet, sosyal RLS, liderlik) çalıştırıldı — **61/61 OK**. Ağsız birim testi: `tests/v12_test.tscn` (182 kontrol; `Online._test_bypass = true` + `_handle` ile sunucu yanıtları simüle edilir).

**Test verisi temizliği:** canlı testlerden sonra geçici hesaplar (`eco.test.*@example.com`) ve onlara ait satırlar silinmelidir:

```sql
do $$
declare v_uids uuid[];
begin
  select coalesce(array_agg(id), '{}') into v_uids from auth.users where email like 'eco.%@example.com';
  delete from public.world_messages where sender_id = any(v_uids);
  delete from public.world_channel_members where user_id = any(v_uids);
  delete from public.market_offers where buyer_id = any(v_uids);
  delete from public.market_listings where seller_id = any(v_uids);
  delete from public.market_trades where seller_id = any(v_uids) or buyer_id = any(v_uids);
  delete from public.company_votes where user_id = any(v_uids);
  delete from public.company_proposals where proposer_id = any(v_uids);
  delete from public.company_invest_offers where owner_id = any(v_uids) or investor_id = any(v_uids);
  delete from public.company_ledger where user_id = any(v_uids);
  delete from public.online_companies where ceo_id = any(v_uids);
  delete from public.online_shareholders where user_id = any(v_uids);
  delete from public.online_clans where owner_id = any(v_uids);
  delete from public.online_clan_members where user_id = any(v_uids);
  delete from public.online_clan_ledger where user_id = any(v_uids);
  delete from public.online_event_entries where user_id = any(v_uids);
  delete from public.online_posts where author_id = any(v_uids);
  delete from public.online_follows where follower = any(v_uids) or followee = any(v_uids);
  delete from public.online_post_likes where user_id = any(v_uids);
  delete from public.online_post_comments where author_id = any(v_uids);
  delete from public.user_blocks where blocker = any(v_uids) or blocked = any(v_uids);
  delete from public.content_reports where reporter = any(v_uids);
  delete from public.world_channels where owner_id = any(v_uids) and kind = 'group';
  delete from public.online_inventory where user_id = any(v_uids);
  delete from public.online_stats where user_id = any(v_uids);
  delete from public.online_accounts where user_id = any(v_uids);
  delete from public.online_profiles where user_id = any(v_uids);
  delete from auth.users where id = any(v_uids);
  delete from public.world_channels c
   where (c.kind = 'company' and not exists (select 1 from public.online_companies co where 'company:' || co.id = c.id))
      or (c.kind = 'clan' and not exists (select 1 from public.online_clans cl where 'clan:' || cl.id = c.id));
end $$;
```

---

## Misafir hesapları (v1.3.0) — internete bağlı misafir = online dünyanın tam üyesi

**Kural:** Online/offline ayrımını **internet bağlantısı** belirler; kayıt olup olmamak değil. Misafir oyuncu internete bağlıysa oyun kendiliğinden bir **anonim Supabase oturumu** açar ve misafir, kayıtlı oyuncularla **aynı** online dünyada yer alır. Yalnızca hesap gerektiren işler (ilerlemeyi başka cihaza taşıma, hesap kurtarma, e-posta/şifre ile giriş) kayıtlı hesap ister.

**Sunucu tarafı (şema değişikliği YOK):** Supabase'de anonim kullanıcılar `authenticated` rolündedir ve `auth.uid()` alır; `ONLINE_ECOSYSTEM_v1.2.sql` ve sohbet şemasındaki tüm `to authenticated` politikaları ile `grant execute ... to authenticated` izinleri onlar için de geçerlidir. Misafir bu yüzden:

- global liderlik tablolarını görür (tüm oyuncular + kendi satırı), profilleri/şirketleri okur,
- sohbette genel kanal, arkadaşlık isteği, DM ve sesli mesaj kullanır (RLS: `sender_id = auth.uid()`),
- bölgesel/grup/klan/şirket kanallarına katılır ve yazar (`world_can_read`),
- online klan kurar/katılır, etkinliklere katılıp ödül alır,
- pazar yerinde ilan açar, teklif verir, satın alır; mağazadan ürün alır, günlük 50.000 $ yatırım yapar,
- online sosyal gönderi/beğeni/yorum/takip ve engelleme/şikâyet kullanır.

**Supabase ayarları (kontrol listesi):**

1. Authentication → Sign In / Providers → **Allow anonymous sign-ins** açık olmalı (bu projede açık; v1.0.0'dan beri).
2. Authentication → Rate Limits → *Anonymous sign-ins* (varsayılan saatte 30/IP) — kötüye kullanımı buradan kısabilirsin. İstemci anonim oturum açılamazsa (ağ yok / kapalı / limit) artan bekleme (15→30→60→120 sn) ve 4xx'te 15 dk bekleme ile **sessizce** tekrar dener; oyun çevrimdışı misafir olarak çalışmaya devam eder.
3. Misafir → kalıcı hesap dönüşümü `PUT /auth/v1/user` (anonim token ile `{email, password, data:{display_name}}`) kullanır. Bu projede ek ayar gerekmedi (e-posta doğrulaması kapalı olduğu için dönüşüm anında tamamlanır). E-posta doğrulaması açıksa dönüşüm sonrası kullanıcı girişte doğrulama isteyebilir.
4. Google/Discord girişi mevcut anonim hesabı **bağlamaz** (GoTrue v1.13'te `/auth/v1/user/identities/authorize` bu projede 404 döndü; manuel bağlama açılmadı). Bu yüzden dönüşüm yalnızca **e-posta + şifre** ile sunulur; Google/Discord ile giriş yeni bir hesap açar.

**İstemci davranışı (`scripts/core/auth.gd`):**

- Misafir + internet + oturum yok → `_guest_tick()` arka planda `POST /auth/v1/signup {}` gönderir. Giriş ekranı açıkken (`main.gd`: `Auth.guest_auto_connect = false`) otomatik hesap açılmaz; oyuncu "Misafir olarak devam et"e basınca açılır. Oyun içinde/lobide internet gelince otomatik bağlanır.
- **Benzersiz geçici kimlik:** anonim uuid (Supabase `user.id`) ve ondan türeyen etiket (`#XXXXXX` = uuid ilk 6 hex büyük harf). Görünen ad: **`Misafir <ETİKET>`** (EN: `Guest <TAG>`); sohbet etiketi, online `handle` ve `chat_profiles.tag` aynıdır. Misafir, Profilim → Görünen ad'dan adını değiştirebilir. Misafir kayıt olunca görünen ad e-posta/şifre kaydında verdiği adla değişir.
- **Cihazdaki ilerleme:** şirket kayıtları `user://saves/guest/` altında CEC1 + cihaz HMAC imzasıyla şifreli saklanır (önceki davranış). `session.json` oturum/token bilgisini kullanıcı profil klasöründe tutar.
- **Hesabı kaydet (misafir → kalıcı):** Profilim kartı, lobi menüsü ("Hesabı kaydet") veya giriş ekranındaki Kayıt sekmesi. `PUT /auth/v1/user` anonim kullanıcıyı **aynı uuid** ile kalıcı hesaba dönüştürür → online cüzdan, online şirketler, klan, ilanlar, sohbet profili, arkadaşlar, gönderiler aynı hesapla kalır. Ardından `saves/guest/` kayıtları `saves/sb_<uuid>/` klasörüne **yeniden imzalanarak** taşınır (hedef klasörde kayıt varsa dokunulmaz). Bundan sonra aynı e-posta+şifre ile her cihazdan giriş yapılabilir.
- **Misafirken kayıtlı hesapla giriş:** oturum kayıtlı hesaba geçer; misafir kayıtları `saves/guest/` altında kalır (silinmez).

**Canlı doğrulama (geliştirici):** 2 anonim misafir + 1 kayıtlı hesapla 49 kontrollük PowerShell duman testi çalıştırıldı — **49/49 OK**: iki misafirin birbirini ve kayıtlı oyuncuyu sohbet profillerinde/liderlikte görmesi, arkadaşlık isteği + kabul + DM, global mesajın kayıtlı oyuncu tarafından okunması, başkası adına mesaj yazmanın RLS ile reddi, grup kanalı (üye olmayan okuyamaz), klan kurma/katılma + klan liderlik tablosu, canlı etkinlik katılım/ödül, mağaza + pazar yeri (ilan/teklif/kabul), misafir → kalıcı dönüşüm (cüzdan/envanter/grup korunur; e-posta+şifre ile giriş aynı uuid). Test verileri temizlendi. Ağsız birim testi: `tests/v13_test.tscn` (149 kontrol).

---

## Topluluk & Düzeltmeler (v1.4.0) — genel ayarlar, klan desteği, sesli arama

Şema tek dosyadır: [`docs/COMMUNITY_v1.4.sql`](COMMUNITY_v1.4.sql) (idempotent; bu projede **SQL Editor'de çalıştırıldı** → `community_v14_ok`). İçerik:

1. **`game_config`** (key, value jsonb, updated_by, updated_at) — yönetici genel ayarları (şu an yalnız `casino_odds` = kumarhane kazanma oranları). RLS: `select to authenticated`; yazma yalnız **`admin_set_config(p_key, p_value)`** RPC'siyle (yönetici e-postası JWT'den doğrulanır; diğerleri `admin_only`).
2. **`market_shocks`** (id, ticker, pct, note, created_by, created_at) — yöneticinin borsa müdahaleleri (`ticker=''` → tüm piyasa; `pct` −0.9…+4.0). Yazma yalnız **`admin_market_shock(p_ticker, p_pct, p_note)`** ile. İstemci (`Online.fetch_global_config`, 15 sn'de bir + açılışta) yeni id'leri **oyun başladıktan sonraki** (`cfg_shock_since` → `cfg_last_shock`) sırayla uygular; oyundan önceki müdahaleler tekrar oynatılmaz.
   - Yönetici panelindeki "GLOBAL · tüm oyunculara yayınlanıyor" rozeti, yönetici hesabıyla **çevrimiçi** olunduğunu gösterir; çevrimdışıyken değişiklikler yalnız bu cihazda kalır.
   - Yönetici RPC'lerinin olumlu yolu bu ortamda canlı denenemedi (yönetici oturumu açılamadı); yetkisiz erişim `admin_only` ile reddedilir (canlı doğrulandı). Kendi projenizde test: yönetici e-postasıyla giriş yapıp Yönetici Paneli → Borsa → "+10%" → birkaç saniye içinde ikinci bir oyuncuda hisselerin +%10 hareket ettiğini görün.
3. **`online_clan_supports`** + **`clan_support(p_to uuid)`** — online klan üyelerine günlük destek: hedefe **+500** katkı, destekleyene **+100** katkı, klana **+5 XP** (günde bir kez, aynı klan, kendine destek yok → `self`, `not_in_clan`, `not_member`, `already_supported`). Klan ekranının altındaki "Online Klan" bölümü ve Online Klanlar ekranındaki üye listesi bu RPC'yi kullanır.
4. **`chat_messages.kind`** kısıtı `call`, `call_accept`, `call_decline`, `call_end` değerleriyle genişletilir (gövde = arama kimliği, 4–40 karakter, `audio_path=''`, `duration_ms=0`). Sesli arama sinyalleri DM kanalına bu küçük satırlar olarak yazılır; RLS ve arkadaşlık doğrulaması değişmez.

**Sesli arama (Realtime Broadcast):** Ses, Supabase **Realtime** WebSocket kanalı `realtime:call_<id>` üzerinden `broadcast` (public kanal, publishable anahtar) ile akar: istemci `wss://<proje>/realtime/v1/websocket?apikey=<publishable>&vsn=1.0.0` adresine bağlanır, `phx_join` → `{config:{broadcast:{ack:false, self:false}, presence:{key:""}, private:false}}`, ardından `{topic, event:"broadcast", payload:{type:"broadcast", event:"audio", payload:{from, seq, rate, data(base64 PCM16 mono)}}}` gönderir. **Ek Supabase ayarı gerekmez** (Realtime varsayılan açıktır; tablo replikasyonu kullanılmaz). Ses sunucuda saklanmaz; iki taraf arasında doğrudan akar. Kanal adı her aramada rastgele kimliktir (`c` + 12 hex); yalnız arama sinyalini alan karşı taraf aynı kanala katılır. Sınırlar: 1:1, tek arama, 40 sn zil, 30 dk üst sınır, mikrofon yoksa dinleme.

**Doğrulama:** `%TEMP%\ceo_v14_live.ps1` (anonim misafirler; 18/18): yönetici RPC'leri `admin_only`, `game_config`/`market_shocks` okuma 200, doğrudan insert reddi, `clan_support` (+500 katkı, XP, günde bir, kendine/üye olmayana ret). Ayrıca geçici Godot WebSocket sondası: `realtime:call_<id>` kanalına katılım ve karşı tarafın gönderdiği ses parçasının istemcide alınması (**PASS**). Ağsız birim testi: `tests/v14_test.tscn` (163 kontrol).

**Temizlik:** testlerden sonra `is_anonymous = true` kullanıcılar ve `eco.%@example.com` e-postalı hesaplar ile onlara ait satırlar (`online_clan_supports`, `online_clan_members/ledger`, `chat_messages`, `chat_profiles`, `world_messages`, `leaderboard`, `players`, `events`, `online_profiles/accounts/…`) silinir; bölgesel kanallar (6) ve etkinlik tohumu (40) korunur.

---

## Sohbet (v0.9.8) — Discord tarzı sohbet, arkadaşlık, DM ve sesli mesaj

Bu projede **kurulu ve test edilmiş** sohbet şeması. Başka bir Supabase projesine taşırken SQL Editor'de tek tek çalıştır (RLS politikaları `authenticated` rolüne kapıyı açar; `anon` / publishable key tek başına sohbeti okuyamaz).

```sql
-- 1) Profiller (her girişli oyuncu kendi satırını yazar; herkes okur)
create table if not exists public.chat_profiles (
  user_id uuid primary key, name text not null default 'Oyuncu',
  tag text not null unique, color text not null default '#3b82f6',
  company text not null default '', last_seen timestamptz not null default now(),
  created_at timestamptz not null default now()
);
alter table public.chat_profiles enable row level security;
create policy chat_profiles_read on public.chat_profiles for select to authenticated using (true);
create policy chat_profiles_insert on public.chat_profiles for insert to authenticated with check (user_id = auth.uid());
create policy chat_profiles_update on public.chat_profiles for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy chat_profiles_delete on public.chat_profiles for delete to authenticated using (user_id = auth.uid());
grant select, insert, update, delete on public.chat_profiles to authenticated;

-- 2) Arkadaşlıklar (user_low < user_high; yalnızca iki taraf görür/yazar)
create table if not exists public.chat_friends (
  id bigserial primary key, user_low uuid not null, user_high uuid not null,
  requested_by uuid not null, status text not null default 'pending'
    check (status in ('pending','accepted','declined')),
  created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
  unique (user_low, user_high), check (user_low < user_high),
  check (requested_by = user_low or requested_by = user_high)
);
alter table public.chat_friends enable row level security;
create policy chat_friends_read on public.chat_friends for select to authenticated
  using (auth.uid() = user_low or auth.uid() = user_high);
create policy chat_friends_insert on public.chat_friends for insert to authenticated
  with check (requested_by = auth.uid() and (auth.uid() = user_low or auth.uid() = user_high));
create policy chat_friends_update on public.chat_friends for update to authenticated
  using (auth.uid() = user_low or auth.uid() = user_high)
  with check (auth.uid() = user_low or auth.uid() = user_high);
create policy chat_friends_delete on public.chat_friends for delete to authenticated
  using (auth.uid() = user_low or auth.uid() = user_high);
grant select, insert, update, delete on public.chat_friends to authenticated;
grant usage, select on sequence public.chat_friends_id_seq to authenticated;

-- 3) Mesajlar (genel kanal + direkt mesajlar; sesli mesaj satırı Storage yolunu tutar)
create table if not exists public.chat_messages (
  id bigserial primary key, channel text not null, sender_id uuid not null,
  recipient_id uuid, sender_name text not null default '', sender_tag text not null default '',
  sender_color text not null default '#3b82f6', kind text not null default 'text'
    check (kind in ('text','voice')), body text not null default '',
  audio_path text not null default '', duration_ms integer not null default 0,
  created_at timestamptz not null default now(),
  check ((channel = 'global' and recipient_id is null) or (channel like 'dm:%' and recipient_id is not null)),
  check ((kind = 'text' and char_length(body) between 1 and 500)
      or (kind = 'voice' and audio_path <> '' and char_length(audio_path) < 300))
);
alter table public.chat_messages enable row level security;
create policy chat_messages_read on public.chat_messages for select to authenticated
  using (channel = 'global' or sender_id = auth.uid() or recipient_id = auth.uid());
-- DM: kanal adı iki tarafın kimliğiyle birebir eşleşmeli ve taraflar arkadaş olmalı
create policy chat_messages_insert on public.chat_messages for insert to authenticated
  with check (
    sender_id = auth.uid() and (
      (channel = 'global' and recipient_id is null)
      or (
        channel like 'dm:%' and recipient_id is not null and recipient_id <> sender_id
        and channel = 'dm:' || least(sender_id, recipient_id)::text || ':' || greatest(sender_id, recipient_id)::text
        and exists (
          select 1 from public.chat_friends f
          where f.status = 'accepted'
            and f.user_low = least(chat_messages.sender_id, chat_messages.recipient_id)
            and f.user_high = greatest(chat_messages.sender_id, chat_messages.recipient_id)
        )
      )
    )
  );
create policy chat_messages_delete on public.chat_messages for delete to authenticated
  using (sender_id = auth.uid() or (auth.jwt() ->> 'email') = 'yonetici-epostan@ornek.com');
grant select, insert, delete on public.chat_messages to authenticated;
grant usage, select on sequence public.chat_messages_id_seq to authenticated;
create index if not exists chat_messages_channel_id_idx on public.chat_messages (channel, id desc);
create index if not exists chat_messages_recipient_idx on public.chat_messages (recipient_id, id desc);

-- 4) Sesli mesajlar: herkese açık okuma, yazma yalnızca kendi <uid>/ klasörüne
insert into storage.buckets (id, name, public) values ('chat_voice', 'chat_voice', true)
  on conflict (id) do update set public = true;
create policy chat_voice_read on storage.objects for select to public using (bucket_id = 'chat_voice');
create policy chat_voice_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'chat_voice' and (storage.foldername(name))[1] = auth.uid()::text);
create policy chat_voice_update on storage.objects for update to authenticated
  using (bucket_id = 'chat_voice' and (storage.foldername(name))[1] = auth.uid()::text);
create policy chat_voice_delete on storage.objects for delete to authenticated
  using (bucket_id = 'chat_voice' and (storage.foldername(name))[1] = auth.uid()::text);
```

**Nasıl çalışır?**
- Sohbet yalnızca **Google / Discord / e-posta** ile giriş yapıldığında açılır (misafir ve yerel hesap kapı ekranı görür). İlk açılışta profil (`ad #XXXXXX` etiketi) oluşturulur; yaklaşık 25 saniyede bir "son görülme" tazelenir.
- **Genel Sohbet:** girişli herkesin yazdığı kanal. Yeni mesajlar ~2,5 saniyede bir çekilir (polling); mesaj gönderince hemen görünür.
- **Arkadaşlar:** etiketle ekleme (`#XXXXXX`), ad/etiketle arama, gelen isteği kabul/reddetme, arkadaştan çıkarma. Arkadaş listesi çevrimiçileri üstte gösterir.
- **Direkt mesaj:** yalnızca arkadaşlarla açılır; sunucu RLS'i DM'i yalnızca taraflara okutur ve DM'e yalnızca arkadaş çiftleri yazabilir.
- **Sesli mesaj:** "Ses Kaydet" → konuş (en fazla 12 sn) → tekrar bas → WAV (16-bit mono, 44.1 kHz ise 22.05 kHz'e indirilir) `chat_voice/<uid>/v_<zaman>_<rastgele>.wav` adresine yüklenir ve mesaj satırı eklenir. Karşı taraf "Oynat"a basınca dosya indirilir, `AudioStreamWAV.load_from_buffer` ile çalınır ve son 24 kayıt önbellekte tutulur. **Canlı sesli arama/oda yoktur.**
- **Testler:** `tests/chat_test.tscn` (71 kontrol; ağsız, sahte sunucu yanıtlarıyla) her derlemede çalışır. `tests/chat_live_test.tscn` (24 kontrol; gerçek Supabase'e iki geçici hesapla bağlanır, sonunda tüm test verisini siler) isteğe bağlıdır ve standart derleme hattına dahil değildir.
- **Sorun giderme:** "Sohbet tabloları sunucuda kurulu değil" → yukarıdaki SQL'i çalıştır. "Sesli mesaj yüklenemedi" → `chat_voice` bucket'ı ve Storage politikaları. Oturum hatası → çıkış yapıp yeniden giriş yap.

---

## 1) Supabase projesi aç (2 dakika) — (yeni bir proje için)

1. https://supabase.com adresine git → **Start your project** → GitHub veya e-posta ile ücretsiz giriş yap.
2. **New project** → proje adı: `ceo-company`, şifre: güçlü bir veritabanı şifresi, bölge: sana yakın olan (ör. `Central EU (Frankfurt)`).
3. Proje açıldıktan sonra sol menüden **Project Settings (dişli) → API** sayfasına git.
4. Şu iki değeri kopyala:
   - **Project URL** → örn. `https://abcdefghijklm.supabase.co`
   - **anon public** (API Key) → `eyJhbGciOi...` ile başlayan uzun anahtar
5. Bu iki değeri oyuna gir:
   - Giriş ekranında **⚙ Online (Supabase) Ayarları** → yapıştır → **Kaydet ve Bağlan**
   - ya da oyun içinde **Ayarlar → Online & Hesap** → yapıştır → **Kaydet**

---

## 2) Liderlik tablosunu oluştur (SQL Editor)

Supabase panelinde sol menüden **SQL Editor → New query** de, aşağıdaki kodu yapıştır ve **Run**'a bas:

```sql
-- Liderlik tablosu
create table if not exists public.leaderboard (
  id text primary key,
  name text not null,
  company text not null,
  net_worth numeric not null default 0,
  day integer not null default 1,
  provider text default '',
  updated_at timestamptz not null default now()
);

-- Herkes okuyabilsin
alter table public.leaderboard enable row level security;

create policy "leaderboard_read_all"
  on public.leaderboard for select
  using (true);

-- Giriş yapmış (veya anon) herkes kendi satırını ekleyip güncelleyebilsin
create policy "leaderboard_insert_all"
  on public.leaderboard for insert
  with check (true);

create policy "leaderboard_update_all"
  on public.leaderboard for update
  using (true)
  with check (true);
```

Skorlar `id` (hesap kimliği) bazında tekilleştirilir; aynı oyuncu tekrar gönderdiğinde
en güncel skoru yazılır.

---

## Misafir (anonim) girişi — v1.0.0

Misafir oyuncular internet varken online dünyaya katılır:

1. Supabase → **Authentication → Sign In / Providers → User Signups → Allow anonymous sign-ins** açık olmalı (bu projede açıldı).
2. Test: `curl -X POST https://<proje>.supabase.co/auth/v1/signup -H "apikey: <publishable>" -H "Content-Type: application/json" -d "{}"` → `access_token` ve `is_anonymous: true` döner.
3. Oyunda giriş ekranında **Misafir olarak devam et** → anonim oturum açılır; sohbet, liderlik tablosu, oyuncu haberleri çalışır. Misafir kayıtları `saves/guest/` altında kalır; hesap açılırsa yeni hesap klasörü kullanılır.
4. Rate limit: Authentication → Rate Limits → *Anonymous sign-ins* (varsayılan saatlik 30/IP) — kötüye kullanımda buradan düşürülebilir.

---

## 3) E-posta + şifre girişi

**Authentication → Providers → Email**: varsayılan olarak açıktır.
- Test aşamasında kolaylık için **Confirm email** seçeneğini kapatabilirsin
  (Authentication → Providers → Email → *Confirm email* kapalı). Böylece kayıt olan hemen giriş yapar.
- Açık bırakırsan kayıt sonrası e-postana gelen doğrulama bağlantısına tıklaman gerekir.

---

## 4) Google ile giriş

1. https://console.cloud.google.com → ücretsiz proje oluştur (ör. `ceo-company`).
2. **APIs & Services → OAuth consent screen** → External → uygulama adı: `CEO Company`, destek e-postan → kaydet. (Test kullanıcılarına kendi Gmail adresini ekleyebilirsin.)
3. **APIs & Services → Credentials → Create Credentials → OAuth client ID**
   - Application type: **Web application**
   - Name: `CEO Company Web`
   - **Authorized redirect URIs**: `https://<SUPABASE_PROJECT_REF>.supabase.co/auth/v1/callback`
     (Supabase panelinde **Authentication → Providers → Google** sayfasında bu adres hazır yazar; oradan kopyala.)
4. Oluşan **Client ID** ve **Client Secret**'ı Supabase'e gir:
   - Supabase → **Authentication → Providers → Google** → Enable → Client ID + Client Secret → **Save**
5. Supabase → **Authentication → URL Configuration**:
   - **Redirect URLs** listesine şunu ekle: `http://127.0.0.1:53682/callback`
   - **Site URL**: `http://127.0.0.1:53682`

---

## 5) Discord ile giriş

1. https://discord.com/developers/applications → **New Application** → ad: `CEO Company`.
2. Sol menü **OAuth2**:
   - **Client ID** ve **Client Secret**'ı kopyala (Secret için *Reset Secret* gerekebilir).
   - **Redirects** kısmına ekle: `https://<SUPABASE_PROJECT_REF>.supabase.co/auth/v1/callback`
     (yine Supabase → Authentication → Providers → Discord sayfasında yazan adres.)
3. Supabase → **Authentication → Providers → Discord** → Enable → Client ID + Client Secret → **Save**
4. Redirect URL olarak `http://127.0.0.1:53682/callback` zaten 4. adımda eklendi.

---

## 6) Nasıl çalışır?

- Giriş ekranında **Google ile devam et** / **Discord ile devam et**'e basınca tarayıcı açılır.
- Tarayıcıda giriş yapınca `http://127.0.0.1:53682/callback` adresine dönersin; sayfa
  "Giriş tamamlandı! Bu sekmeyi kapatıp oyuna dönebilirsin." der. Oyun oturumu otomatik alır.
- **Hesaba özel kayıt:** her hesabın kaydı ayrı dosyada tutulur (`saves/user_<id>.json`).
  Misafir kaydı `saves/slot1.json` olarak kalır.
- **Online Liderlik Tablosu** (sol menü → Online Liderlik):
  - **Skorumu Gönder** → mevcut şirket değerini tabloya yazar.
  - **Yenile** → dünyadaki ilk 100 skoru getirir.
- **Sohbet** (sol menü → Sohbet): genel sohbet, arkadaş ekleme, direkt mesajlar ve sesli mesajlar. Giriş yapılmış Supabase oturumu gerekir; ayrıntılar yukarıdaki "Sohbet (v0.9.8)" bölümünde.
- Supabase yapılandırılmadıysa aynı ekran yerel tabloyu gösterir.

---

## 7) Sorun giderme

| Belirti | Çözüm |
|---|---|
| "Sunucuya ulaşılamadı" | URL'nin `https://` ile başladığından ve sonunda `/` olmadığından emin ol. |
| Google girişinde `redirect_uri_mismatch` | Google Cloud Console'daki Authorized redirect URI, Supabase'in verdiği `.../auth/v1/callback` adresiyle birebir aynı olmalı. |
| "Giriş zaman aşımına uğradı" | Tarayıcıda girişi 3 dakika içinde tamamla; 53682 portunun başka uygulamada açık olmadığından emin ol. |
| Kayıt sonrası "E-postanı doğrula" | Supabase → Authentication → Providers → Email → *Confirm email*'i kapat veya gelen kutunu kontrol et. |
| Liderlik tablosu boş | `docs/ONLINE_SETUP.md` 2. adımdaki SQL'i çalıştırdığından emin ol. |

---

## 8) Notlar

- **anon key** herkese açık olacak şekilde tasarlanmıştır; gizli anahtar değildir. Yine de
  `service_role` anahtarını asla oyuna koyma.
- Bu kurulum **liderlik tablosu + hesaplar + bulut oturum** sağlar. Aynı şirketi iki kişinin
  aynı anda yönetmesi (gerçek zamanlı ortak oynama) ayrı bir geliştirmedir; altyapı hazır
  olduğunda Supabase Realtime ile eklenebilir.
