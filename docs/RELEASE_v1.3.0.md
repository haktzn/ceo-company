# CEO Company v1.3.0 — Windows + Linux (64-bit) · "Misafir Hesap ve Tam Online Erişim"

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.3.0**, misafir oyuncuları online dünyanın **tam üyesi** yapar: internete bağlı bir misafir, kayıtlı oyuncularla **aynı** toplulukta yer alır — global liderlik tablolarında herkesi görür ve kendi sıralamasını karşılaştırır; kayıtlı oyuncuların profillerini ve şirketlerini görür; global sohbete, grup/klan/şirket kanallarına katılır, arkadaşlık isteği gönderir, direkt mesaj atar; klanlara, etkinliklere ve pazar yerine katılır. Misafirler `Misafir ETİKET` benzersiz geçici kimliğiyle diğer oyunculara görünür. **Online/offline ayrımını kayıt değil yalnızca internet bağlantısı belirler.** Misafir hesabı tek adımda e-posta + şifreli **kalıcı hesaba** dönüştürülebilir: online cüzdan, şirketler, klan, ilanlar, arkadaşlar ve bu cihazdaki şirket kayıtları aynı hesapla korunur. Windows + Linux birlikte.

## Bu sürümde neler var?

### 👤 Misafir oyuncu = online dünyanın tam üyesi
- **Otomatik anonim oturum:** Misafir olarak oynarken (oyun içi veya lobi) internet varsa oyun kendiliğinden bir Supabase anonim oturumu açar; ek işlem, hesap veya şifre gerekmez. Giriş ekranında "Misafir olarak devam et"e bastığında da oturum anında açılır. İnternet yoksa oyun çevrimdışı misafir olarak çalışmaya devam eder; bağlantı gelince **kendiliğinden** online dünyaya katılır (15 → 30 → 60 → 120 sn artan bekleme; anonim giriş kapalıysa sessizce bekler).
- **Benzersiz geçici kimlik:** Her misafire rastgele bir anonim kullanıcı kimliği (uuid) ve ondan türeyen bir etiket verilir: görünen ad **`Misafir ETİKET`** (EN: `Guest TAG`; etiket sohbetteki `#XXXXXX`, online `handle` ile aynıdır). Misafir diğer oyuncular tarafından bu adla görülür, kendisi de diğerlerini görür. Görünen ad Profilim'den değiştirilebilir.
- **Aynı online dünya — yapay ayrım yok:** Misafir oturumu kayıtlı oyuncularla aynı sunucu rolüyle çalışır; aynı tablolar, aynı güvenlik kuralları (RLS), aynı sunucu doğrulamaları. Misafir kendi verileriyle sınırlı değildir:
  - **Global liderlik tabloları:** 7 kategori × 4 dönemde tüm oyuncuları görür; kendi satırı vurgulanır, dönemsel değişimi (▲/▼) karşılaştırır.
  - **Profiller & şirketler:** kayıtlı oyuncuların ve diğer misafirlerin profillerini, ortak şirketlerini, klanlarını, liderlik konumlarını görür; kendi online şirketini kurar, ortak ekler, oylamalara ve yatırımlara katılır.
  - **Sohbet & arkadaşlık:** genel sohbet, etiketle arkadaş ekleme/arama, arkadaşlık istekleri, direkt mesajlar ve sesli mesajlar (Sohbet sekmesindeki yapı aynen kullanılır).
  - **Kanallar:** 6 bölgesel kanal, grup kanalları (kurma/katılma), klan ve şirket kanalları; engelleme ve şikâyet.
  - **Klanlar, etkinlikler, pazar yeri, online sosyal:** klan kurar/katılır, hedef ve kasaya katkı verir; etkinliklere katılıp ödül alır; mağazadan ürün alır, pazar yerinde ilan açar, teklif verir, satın alır, puanlar; gönderi paylaşır, beğenir, yorum yazar, takip eder.
- **Çevrimdışı/çevrimiçi kapıları:** Online Dünya ve Sohbet ekranları artık "giriş yap" duvarı göstermez: internet varsa misafir otomatik bağlanırken **"bağlanılıyor"** ekranı görünür; yalnızca bağlanma başarısız olursa "tekrar bağlan" düğmesi çıkar. İnternet yoksa "çevrimdışı" açıklaması gösterilir (tek oyunculu her şey çalışır).

### 💾 Misafir ilerlemesi ve hesabı kaydetme
- **Cihazda güvenli ilerleme:** Misafirin şirket kayıtları cihazda `saves/guest/` altında, cihaza ve kimliğe bağlı HMAC imzasıyla şifreli/signed olarak saklanır (önceki davranış aynen korunur). Online ilerleme (cüzdan, online şirket, klan, ilanlar, sohbet profili, arkadaşlar, gönderiler) anonim kimliğe bağlıdır.
- **"Hesabı kaydet" (misafir → kalıcı hesap):** Profilim sekmesindeki kart, lobi menüsündeki **Hesabı kaydet** düğmesi veya giriş ekranındaki Kayıt sekmesi. E-posta + şifre (+ isteğe bağlı görünen ad) belirlenir; misafir hesabı **aynı kullanıcı kimliğiyle** kalıcı hesaba dönüştürülür:
  - online cüzdan, online şirketler, klan üyeliği, ilanlar, arkadaşlar, sohbet profili ve gönderiler **korunur**,
  - bu cihazdaki tüm misafir şirket kayıtları yeni hesap için **yeniden imzalanarak** taşınır (hedef hesapta kayıt varsa dokunulmaz),
  - sonrasında aynı e-posta + şifre ile her cihazdan giriş yapılır; "Profilim" ekranı ve lobi katmanı hataları (e-posta zaten kayıtlı, kısa şifre, geçersiz e-posta, ağ) anlaşılır mesajlarla gösterir.
- **Misafirken kayıtlı hesapla giriş:** oturum kayıtlı hesaba geçer; misafir kayıtları `saves/guest/` altında korunur.
- **Hesap gerektiren işler:** Yalnızca ilerlemeyi başka cihaza taşıma, hesap kurtarma ve e-posta/şifre (veya Google/Discord) ile giriş kayıtlı hesap ister; bunun dışındaki her şey misafirlere açıktır.

### 🛡️ Güvenlik ve kurallar
- Hile, spam, kötüye kullanım ve sunucu güvenliği kuralları misafirler için de aynen geçerlidir: aynı RLS politikaları (başkası adına mesaj/gönderi yazma reddedilir), aynı sunucu doğrulamaları (çift harcama kilidi, günlük 50.000 $ yatırım sınırı, açık ilan ve şikâyet sınırları), aynı moderasyon (engelleme, şikâyet).
- Anonim girişler Supabase'in kendi oran sınırına tabidir (varsayılan saatte 30/IP — Authentication → Rate Limits → Anonymous sign-ins).

### 🔧 Diğer
- Mevcut tüm v1.0.0 / v1.1.0 / v1.2.0 özellikleri, sohbet, kayıtlar, Supabase katmanı ve otomatik güncelleme korundu; eski kayıtlar uyumlu kalır.
- TR + EN (yeni **27** `gst_*` anahtarı + güncellenen sohbet/online metinleri), üç tema, Windows + Linux. Sunucu şeması değişmedi (`ONLINE_ECOSYSTEM_v1.2.sql` aynen geçerli).

### ✅ Testler
- **V13 testi (ağsız):** 149/149 OK — metinler (TR/EN parite), misafir kimliği (`Misafir ETİKET`), misafirin Sohbet/Online erişimi, otomatik anonim oturum (istek gövdesi, başarı, ağ hatası + artan bekleme, 4xx uzun bekleme, elle bağlanma, kayıtlı oturumu ezmeme), misafir → kalıcı hesap dönüşümü (`PUT /auth/v1/user`, aynı uuid, token korunumu, hata mesajları, kayıtların yeniden imzalanıp taşınması, hedefte kayıt varsa dokunmama), anonim token yenileme, misafirken kayıtlı giriş, kapı durumları (internet belirler; kayıtlı ve misafir aynı sonucu alır), Online Dünya "Misafir Hesabını Kaydet" kartı, kapı ekranları, lobi katmanı, sürüm senkronu, kayıt uyumu.
- **Canlı misafir duman testi (gerçek Supabase; 2 anonim misafir + 1 kayıtlı oyuncu):** 49/49 OK — iki misafirin birbirini ve kayıtlı oyuncuyu profillerde/liderlikte görmesi, sohbet profili, arkadaşlık isteği + kabul + DM, global mesajın kayıtlı oyuncu tarafından okunması, başkası adına mesajın RLS ile reddi, grup kanalı + üye olmayanın okuyamaması, klan kurma/katılma + klan liderlik tablosu, canlı etkinlik katılım/ödül, mağaza + pazar yeri (ilan/teklif/kabul), misafir → kalıcı dönüşüm (cüzdan/envanter/grup korunur; e-posta+şifre ile giriş aynı uuid). Test verileri temizlendi.
- **V12:** 182/182 · **V11:** 85/85 · **V1:** 101/101 · **Duman:** 357/357 · **Casino Pro:** 122/122 · **Sohbet:** 71/71. Tüm testler gerçek oyuncu verisini yedekleyip geri koyar.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.3.0.zip`: `10f4a8ff3ac873ff1a048e16efc0db9cc2dfe2af7d2078debb8a7340a68060b6`
**SHA-256** — `CEOCompany_Linux_v1.3.0.zip`: `1a5d04a71ef9f63a4ee0587dd79df083f05f85d588259094faa2ba63f43a69c6`
**SHA-256** — `CEOCompany.exe`: `cbc15cfef9114061abaf9863645c1bacf149e686ce6afc22eb7b6942b9d57139`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `d1fa05a37527389e5b0245c6c135cc1d7f9c92909d7e8093cfc762307b79f8d3`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves/` — misafir kayıtları `saves/guest/`, kayıtlı hesaplar `saves/sb_<kimlik>/`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- **Bilinçli sınırlar:** (1) Misafir → kalıcı hesap dönüşümü **e-posta + şifre** ile yapılır; Google/Discord girişi mevcut misafir hesabını bağlamaz (yeni hesap açar). (2) Anonim oturumun başka cihaza taşınması/hesap kurtarma kayıtlı hesap gerektirir. (3) Canlı sesli odalar/WebRTC ve Supabase Realtime yoktur (değişmedi). (4) Çevrimdışı kayıt sunucuya yüklenmez; online ekonominin köprüsü günlük 50.000 $ yatırımdır. (5) Linux ikilisi Windows'ta çapraz derlenir; bu ortamda Linux'ta çalıştırma testi yapılamadı. (6) Sunucuda otomatik moderasyon/panel yoktur; şikâyetler `content_reports` tablosuna düşer.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.3.0 — “Guest Accounts & Full Online Access”**

**What's new**

- **Guests are full members of the online world.** While playing as a guest with an internet connection, the game automatically opens a Supabase anonymous session — no account, no password, no extra steps (in-game, in the lobby, or via "Continue as guest" on the sign-in screen). Without internet everything keeps working offline and the game joins the online world by itself once a connection is available (15 → 30 → 60 → 120 s backoff; silent if anonymous sign-ins are disabled). Online vs offline is decided by the internet connection, not by registration.
- **Unique temporary identity:** every guest gets a random anonymous user id and a tag derived from it — shown to other players as `Misafir TAG` (EN: `Guest TAG`), the same tag used in chat (`#XXXXXX`) and as the online handle. Guests are visible to others and see everyone; the display name can be changed in My Profile.
- **Same world, no artificial separation:** the guest session uses the same server role as registered players — the same tables, the same Row Level Security and the same server-side validation. Guests see the whole global leaderboard (7 categories × 4 periods) and their own highlighted row with period change; view registered players' profiles, co-owned companies and clans; use global chat, friend requests, direct messages and voice messages; join and create group channels plus regional, clan and company channels; found or join clans, join events and claim rewards; buy items, create marketplace listings, make offers, buy and rate; post, like, comment and follow in Online Social; block and report.
- **Gates follow the internet:** the Online World and Chat screens no longer show a "sign in" wall to guests. While the guest session is connecting you see a "connecting" screen; only if connecting fails do you get a "reconnect" button. Without internet an "offline" notice is shown and every single-player feature keeps working.
- **Secure local progress + "Save account":** guest company saves stay encrypted/HMAC-signed on the device under `saves/guest/`; online progress (wallet, online companies, clan, listings, chat profile, friends, posts) belongs to the anonymous id. From My Profile, the lobby menu or the Register tab you can set an e-mail and password: the guest account is converted in place to a permanent account — **same user id**, so wallet, companies, clan, listings, friends and posts are kept, and the guest company saves on this device are re-signed and moved to the new account (untouched if the account already has saves there). Afterwards you can sign in with that e-mail and password on any device. Error messages (e-mail already registered, short password, invalid e-mail, network) are shown in the card.
- **Guest → permanent conversion is e-mail + password only:** Google/Discord sign-in does not link to an existing guest account (it opens a new account); moving an anonymous session to another device or account recovery requires a registered account.
- **Security rules apply to guests too:** the same RLS (you cannot write as someone else), the same server-side money/item locks, the same daily $50,000 deposit cap, listing and report limits, the same block/report moderation, and Supabase's anonymous sign-in rate limit (default 30/hour/IP).
- **Tests:** V13 149/149 (offline), live guest smoke 49/49 (real Supabase: two anonymous guests + one registered player — profiles, leaderboard, chat profile, friend request + accept + DM, global message read by the registered player, RLS spoof rejection, group channel RLS, clan + clan leaderboard, live event join/claim, store + marketplace listing/offer/accept, guest → permanent conversion keeping wallet/inventory/group and the same uuid on e-mail+password login; test data cleaned up), V12 182/182, V11 85/85, V1 101/101, smoke 357/357, Casino Pro 122/122, Chat 71/71. All tests back up and restore real player data. Old saves stay compatible. No server schema change.

**Still intentional limits:** (1) live voice rooms / WebRTC and Supabase Realtime are not included (unchanged); (2) the offline save is never uploaded — the only bridge is the capped daily deposit; (3) the Linux binary is cross-compiled and was not run-tested in this environment; (4) no server-side admin panel/auto-moderation — reports land in `content_reports`.

**License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
