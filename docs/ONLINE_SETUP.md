# CEO Company — Online Kurulum Kılavuzu (Supabase)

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
