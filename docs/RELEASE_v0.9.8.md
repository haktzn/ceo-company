# CEO Company v0.9.8 — Windows + Linux (64-bit)

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> Bu sürüm **Sohbet'i** getirir: Discord tarzı üç sütunlu salon — **Genel Sohbet**, **arkadaş ekleme**, **direkt mesajlar** ve **sesli mesajlar**. Her sürümde olduğu gibi Windows ve Linux paketleri birlikte yayımlanır.

## Bu sürümde neler var?

### 💬 Sohbet — Discord tarzı salon
Sol menü → **Sohbet**. Ekran üç sütundan oluşur:

- **Sol — Kanallar ve Direkt Mesajlar:** profil kartın (adın, kalıcı etiketin `#XXXXXX`, "Kopyala" düğmesi, çevrimiçi durumu), **# Genel Sohbet** ve arkadaşların. Çevrimiçi arkadaşlar üstte (●), okunmamış mesaj sayısı DM satırında ve kenar çubuğundaki **Sohbet** rozetinde görünür.
- **Orta — Sohbet:** gün ayırıcıları, avatarlar, saat damgaları, kendi mesajlarında vurgu. Alttaki giriş çubuğu kalıcıdır: yazıp **Enter** ile gönder ya da **Ses Kaydet** ile sesli mesaj yolla.
- **Sağ — Arkadaşlar:** etiketle arkadaş ekleme (`#XXXXXX`), ad veya etiketle oyuncu arama, gelen istekler (**Kabul et / Reddet**), gönderilen istekler (**İptal**), arkadaş listesi (**Mesaj / Sil**) ve son aktif oyuncular (**Ekle**).

**Nasıl çalışır?**
- **Genel Sohbet:** giriş yapmış tüm oyuncuların yazdığı ortak kanal. Yeni mesajlar birkaç saniye içinde görünür.
- **Arkadaşlık:** etiketini paylaş; karşı taraf etiketle eklesin ya da adınla arasın. İstek gönderilir, kabul edilince arkadaş olursunuz.
- **Direkt mesaj (DM):** yalnızca arkadaşlarınla açılır. DM'leri ve arkadaşlık isteklerini **sadece iki taraf** okuyabilir; sunucu kuralları (Supabase Row Level Security) başka hesabın okumasını, yazmasını veya silmesini engeller. DM'e yalnızca arkadaş çiftleri mesaj ekleyebilir.
- **Sesli mesaj:** 🎤 **Ses Kaydet**'e bas, konuş (en fazla **12 saniye**), göndermek için tekrar bas. Kayıt otomatik olarak küçültülür (mono, 16-bit WAV) ve yüklenir. Karşı taraf **▶ Oynat**'a basınca mesajı dinler; çalarken **■ Durdur** ile durdurulur. Ses kaydı yalnızca sen kaydı gönderince yüklenir; mikrofon başka zamanlarda kullanılmaz.
- **Bildirimler:** Sohbet sekmesinde değilken DM gelirse veya arkadaşlık isteği kabul edilirse toast bildirimi çıkar; kenar çubuğu rozeti güncellenir.
- **Kimler kullanabilir?** Google, Discord veya e-posta hesabıyla giriş yapan oyuncular. Misafir ve yerel hesaplar "Sohbet için giriş yap" ekranını görür (tek tıkla çıkış yapıp giriş ekranına dönebilirsin; şirketin kayıtlı kalır).
- **TR + EN**, üç tema (Koyu / Açık / Yüksek Kontrast) ile tam uyumlu.

### ⚠️ Bilmen gereken sınırlar
- **Canlı sesli arama/oda yoktur.** Ses tarafında şu an **sesli mesaj** vardır (kaydet → gönder → karşı taraf dinlesin). Discord'daki gibi aynı anda konuşulan sesli kanallar bu sürümde yoktur.
- **Sohbet için internet ve giriş gerekir.** Oyunun geri kalanı misafir olarak tamamen çevrimdışı oynanmaya devam eder.
- **Genel Sohbet herkese açıktır** — oraya kişisel bilgi yazma. Uygunsuz mesajları Geri Bildirim ekranından bildirebilirsin.
- Sohbet yalnızca oyun açıkken yenilenir (2,5 saniyede bir); uygulama kapalıyken anlık push bildirimi gelmez. Yeni mesaj sesi yoktur.

### ✅ Testler
- **Sohbet testi (ağsız):** 71/71 OK — metinler, yardımcılar, ses kaydı/oynatma (mikrofon kaydı dahil), üç sütunlu arayüz, mesaj gönderme, arkadaşlık istek/kabul/silme, arama, etiketle ekleme, sesli mesaj yükleme/oynatma, giriş kapısı.
- **Sohbet canlı testi (gerçek Supabase, iki geçici hesapla):** 24/24 OK — bootstrap, genel metin + sesli mesaj, karşı tarafın sesi indirip çözmesi, adla arama, etiketle istek/kabul, iki yönlü DM, temizlik. Test sonunda tüm test verisi silinir.
- **Sunucu RLS testi (PowerShell):** 30/30 OK — anonim anahtar sohbeti okuyamaz; başkası adına yazma, başkasının profilini değiştirme, A-B DM'ini okuma/enjekte etme, arkadaş olmayana DM atma ve başkasının ses klasörüne yükleme reddedilir.
- **Duman testi:** 354/354 OK · **Casino Pro testi:** 122/122 OK. Tüm testler gerçek oyuncu verisini yedekleyip geri koyar.

## Dosyalar (Windows paketi)

| Dosya | Açıklama |
|---|---|
| `CEOCompany.exe` | Oyun (Windows 64-bit) |
| `CEOCompany.pck` | Oyun verisi — exe ile aynı klasörde olmalı |
| `README.txt` | Kısa kullanım notları |
| `ONLINE_SETUP.md` | Online altyapı (Supabase) kurulum kılavuzu — Sohbet tabloları dahil |

## Dosyalar (Linux paketi)

| Dosya | Açıklama |
|---|---|
| `CEOCompany.x86_64` | Oyun (Linux 64-bit; `chmod +x` gerekir) |
| `CEOCompany.pck` | Oyun verisi — x86_64 ile aynı klasörde olmalı (Windows paketiyle birebir aynı dosya) |
| `run.sh` | Başlatıcı: `sh run.sh` |
| `README.txt` | Kısa kullanım notları |
| `ONLINE_SETUP.md` | Online altyapı (Supabase) kurulum kılavuzu |

**SHA-256** — `CEOCompany_Windows_v0.9.8.zip`: `5b3e4ca168b57dfe24d3f96bd075b2688fd59734233a710bf93cb9e561566aa4`
**SHA-256** — `CEOCompany_Linux_v0.9.8.zip`: `e2484e03f827a8b79568d4ae71783e1b05d19c440dbd63bd25dfc0bb74a21126`
**SHA-256** — `CEOCompany.exe`: `15dcd7779c7fc18791b59436633391fb3ea56af24d9e29182abe84461035b670`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `e2bdec12e760634828224132a4550fbce44071a7ffa53f1d8abdc133c4179ee8`

Doğrulamak için (PowerShell): `Get-FileHash .\CEOCompany_Windows_v0.9.8.zip -Algorithm SHA256`
Linux'ta: `sha256sum CEOCompany_Linux_v0.9.8.zip`

## Kontroller

- `Boşluk`: duraklat / devam · `F11`: tam ekran / pencere · `← →` / `Esc`: öğreticide geri-ileri / atla
- Üst bardaki `1x` / `2x`: oyun hızı (1 gün = 60 sn; 2x'te 30 sn)
- Sohbette `Enter`: mesajı gönder · 🎤 düğmesi: kaydı başlat / bitir

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves/` — güncellemeler kayıtlara dokunmaz.
- Sohbet verileri (profil, arkadaşlıklar, mesajlar, sesli mesaj dosyaları) Supabase'de tutulur; ayrıntılar ve gizlilik: `docs/PRIVACY.md` ve `docs/ONLINE_SETUP.md`.
- Destek olmak istersen: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company** is a deep, panel-driven business empire simulation. Start with $35,000, grow your company, fight rivals and break into the world's richest. Godot 4.8 · **Windows + Linux 64-bit** · Turkish + English (US) · 3 themes.

**What's new in v0.9.8**

- **Chat — a Discord-style hall.** Left menu → **Chat**. Three columns:
  - **Left — Channels & Direct Messages:** your profile card (name, permanent `#XXXXXX` tag, Copy button, online status), **# General Chat**, and your friends. Online friends appear first (●); unread counts show on DM rows and on the **Chat** badge in the sidebar.
  - **Center — Conversation:** day dividers, avatars, timestamps and accent bubbles for your own messages. The input bar stays pinned: type and press **Enter**, or press **Record Voice** to send a voice message.
  - **Right — Friends:** add by tag (`#XXXXXX`), search players by name or tag, incoming requests (**Accept / Decline**), outgoing requests (**Cancel**), friend list (**Message / Remove**) and recently active players (**Add**).
- **How it works:**
  - **General Chat** is the shared channel every signed-in player can write in; new messages appear within a couple of seconds.
  - **Friends:** share your tag; the other player adds you by tag or finds you by name. Send a request, and once accepted you are friends.
  - **Direct messages (DMs)** are only available with friends. DMs and friend requests are readable **only by the two accounts involved**; Supabase Row Level Security blocks other accounts from reading, writing or deleting them, and only accepted friend pairs may insert into a DM channel.
  - **Voice messages:** press 🎤 **Record Voice**, speak (up to **12 seconds**), press again to send. The recording is shrunk automatically (mono, 16-bit WAV) and uploaded. The other side presses **▶ Play** to listen and **■ Stop** to stop. Audio is uploaded only when you send the recording; the microphone is not used at any other time.
  - **Notifications:** a toast appears when a DM arrives or a friend request is accepted while you are not on the Chat tab; the sidebar badge updates.
  - **Who can use it?** Players signed in with Google, Discord or email. Guest and local accounts see a "Sign in to chat" gate (one click signs out to the sign-in screen; your company save is kept).
  - Fully localized **TR + EN**, works with all three themes (Dark / Light / High Contrast).
- **Known limits:** **there are no live voice calls/rooms yet** — voice currently means asynchronous voice messages (record → send → play). Chat needs internet and a signed-in account; the rest of the game remains fully playable offline as a guest. General Chat is public — do not post personal information. Chat only refreshes while the game is open (polling every 2.5 s); there are no background push notifications and no new-message sound.
- **Tests:** Chat (offline) 71/71, Chat live against real Supabase with two disposable accounts 24/24 (including voice upload/download and 2-way DMs; all test data is removed afterwards), server RLS check 30/30, smoke 354/354, Casino Pro 122/122. All tests back up and restore real player data.
- **Packages:** `CEOCompany_Windows_v0.9.8.zip` and `CEOCompany_Linux_v0.9.8.zip` ship together; both share the exact same `CEOCompany.pck`. Linux: `chmod +x CEOCompany.x86_64 && ./CEOCompany.x86_64` (or `sh run.sh`). Chat data lives in Supabase (`chat_profiles`, `chat_friends`, `chat_messages`, public `chat_voice` bucket); see `docs/PRIVACY.md` and `docs/ONLINE_SETUP.md`.

**License:** © 2026 haktzn. All rights reserved. Download packages are for personal use only. All company, brand and person names are parody/fictional. Casino money is in-game currency only; all outcomes are random and win rates are long-run tendencies, not per-round guarantees. Chat messages and voice messages are user-generated content; report abusive content via the in-game Feedback screen.
