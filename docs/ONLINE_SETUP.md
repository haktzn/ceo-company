# CEO Company — Online Kurulum Kılavuzu (Supabase)

> **DURUM (v0.9.6) — HER ŞEY KURULU VE ÇALIŞIYOR:**
> - **Supabase:** `https://mijkpyqczhnfwcmzyyhq.supabase.co` (publishable key oyunun içinde gömülü).
>   `leaderboard`, `players`, `events`, `feedback` tabloları + RLS kuruldu. E-posta + şifre girişi açık (e-posta onayı kapalı).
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

`leaderboard`, `players`, `events`, `feedback` tabloları ve Row Level Security politikaları:

```sql
-- Liderlik tablosu (herkes okur, herkes kendi satırını yazabilir)
create table if not exists public.leaderboard (
  id text primary key, name text not null, company text not null,
  net_worth numeric not null default 0, day integer not null default 1,
  provider text default '', daily_change numeric not null default 0,
  updated_at timestamptz not null default now()
);
-- v0.9.6: günlük kâr/zarar sütunu (eski kurulumlarda tek satır yeterli)
alter table public.leaderboard add column if not exists daily_change numeric not null default 0;
alter table public.leaderboard enable row level security;
create policy "leaderboard_read_all" on public.leaderboard for select using (true);
create policy "leaderboard_insert_all" on public.leaderboard for insert with check (true);
create policy "leaderboard_update_all" on public.leaderboard for update using (true) with check (true);

-- Klanlar (v0.9.6: oyuncuların kurduğu klanlar; herkes okur, herkes kendi klanını yazar)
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
