# CEO Company v1.4.0 — Windows + Linux (64-bit) · "Topluluk & Düzeltmeler"

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.4.0**, oyuncu bildirimlerine dayanan kapsamlı bir düzeltme + topluluk sürümü: ses önizlemesi artık sonsuza kadar çalmıyor, borsa grafiğinde **6 saat / 24 saat / 1 gün** ve çalışan **3/6/12 ay** seçenekleri var, menüde bir şeye basınca sayfa **en yukarı fırlamıyor**, misafir oyuncu **Online Liderlik'te** görünüyor, **hapishanede zaman akıyor** ve ceza oyun günü işliyor, hapishanede **geri bildirim** açılıyor, yöneticinin **borsa ve kumarhane** değişiklikleri **tüm oyunculara** yayılıyor, **sesli arama** (arkadaşını ara) geldi, **online klan üyeleri** Klan ekranında görünüp destek gönderilebiliyor ve Yönetici Paneli'nde oynayan herkes (kayıtlı + misafir) listeleniyor. Windows + Linux birlikte.

## Bu sürümdeki düzeltmeler ve yenilikler

### 🔊 Ses: "Sesi Dene" artık sonsuza kadar çalmıyor
- Ayarlar → Ses Ayarları → **Sesi Dene** (ve sessize alma düğmesini açma) artık **tek seferlik önizleme** çalıyor: döngü yok, en fazla ~2,2 saniye sonra kendiliğinden susuyor. (Eskiden döngülü karakter sesi başlatılıyor ve elle durdurulana kadar devam ediyordu.) Karakterlerin normal konuşma sesleri (TV, danışman, lobi, bot) aynen çalışmaya devam ediyor.

### 📈 Borsa grafiği: 6 Saat / 24 Saat / 1 Gün + çalışan 3 / 6 / 12 Ay
- Grafik başlığına **6 Saat, 24 Saat, 1 Gün** düğmeleri eklendi: saatlik pencereler günlük kapanışlardan türetilen **deterministik** bir intraday eğriyle çizilir (her oyuncuda aynı eğri; 1 Gün = 00:00 → 24:00, fiyat güncel fiyatla biter; 24 Saat = dünden bugüne kayan son 24 saat; 6 Saat = son 6 saat).
- **3 Ay / 6 Ay / 12 Ay** düğmeleri artık grafiği gerçekten değiştiriyor. Daha önce düğmeye basınca sayfa başa fırladığı için "hiçbir şey değişmiyor" gibi görünüyordu; kaydırma hatası da düzeltildi (aşağıda). "Dönem Değişimi" kartı seçilen pencereye göre etiketlenir (6 saatlik / 24 saatlik / bugünün / 3 aylık …).
- Yeni hisseler gibi kısa geçmişli hisselerde de kısa vadeli grafik boş kalmaz.

### 📜 Kaydırma: menüde/düğmede sayfa artık başa fırlamıyor
- Herhangi bir düğmeye bastığında (sekme içi filtre, sekmeler, satın alma, grafik dönemi, ayar anahtarları…) ekran yeniden çizilse bile kaydırma konumu korunur. Konum, içerik yerleşene kadar birkaç kare boyunca geri yüklenir; aynı karede art arda gelen çizimler konumu sıfırlamaz; arka plandaki sinyaller (güncelleme denetimi, otomatik kayıt) ve sekme geçişleri de konumu hatırlar.

### 🏆 Misafir oyuncu Online Liderlik'te görünüyor
- Misafirin oturumu açılmadan önce skor **yerel tabloya** yazılıp "online tablo yüklendi" sayılmıyor; internet varsa misafir oturumu açılır açılmaz skor **ilk fırsatta online tabloya** gider ve tüm oyuncuların tablosu çekilir.
- Online Liderlik ekranında internet açıkken oturum henüz kurulamadıysa yerel tablo gösterilmez: "Online dünyaya bağlanılıyor…" ya da "Online tablo bekleniyor + Misafir oturumuyla bağlan" kartı çıkar.
- Misafir oyuncu kayıtlı oyuncularla **aynı** tabloda `sb_<uuid>` satırıyla yer alır, kendi satırı vurgulanır; kimliği benzersizdir (tüm misafirler aynı "guest" satırını ezmez). Misafir oturumu açıldığında satır kimliği `sb_<uuid>` olarak yazılır.

### 🏛️ Hapishane: zaman akıyor, ceza oyun günü, geri bildirim açık, ihtimal şeffaf
- **Zaman hapishanede de akıyor:** her oyun günü cezadan 1 gün düşer, süre bitince otomatik tahliye olursun; şirketin gelir/giderleri işlemeye devam eder (eskiden süre donuyordu, "20 gün" hiç geçmiyordu).
- Hapishane ekranında "Kalan X oyun günü → tahliye: gün Y" bilgi kutusu ve soruşturma sürüyorsa güncel mahkûmiyet ihtimali.
- **Geri Bildirim** (ve Sohbet, Telefon, Ayarlar, Online Dünya) hapishanedeyken de açılabilir; diğer sekmeler kilitli kalır. Hapishane ekranına geri dönülebilir.
- **Mahkûmiyet ihtimali dökümü** (Karanlık İşler): taban %50 + risk − tanıdıklar (her biri −12 puan) − medya gücü + ek ceza = toplam; yanında "yargılamada zar atılır" açıklaması (ör. %25 → dört seferden biri). Yüzde sadece bir olasılıktır; mahkûmiyet bu zarın sonucudur. Soruşturma günlerinde risk azaldıkça ihtimal de düşer.

### 🌍 Yönetici değişiklikleri tüm oyunculara yayılıyor (borsa + kumarhane)
- **Kumarhane oranları** ve **borsa müdahaleleri** (tüm piyasa / tek hisse) artık sunucuya yazılır (`game_config`, `market_shocks`; RPC `admin_set_config`, `admin_market_shock`) ve interneti olan **her oyuncuya** (kayıtlı + misafir) 15 saniye içinde uygulanır; yöneticinin kendi oyununda hemen geçerli olur. Oyuncular "Kumarhane oranları yönetici tarafından güncellendi" / "Genel piyasa müdahalesi" bildirimi alır.
- Yalnızca yönetici hesabı yazabilir (sunucu e-postayı doğrular; diğer hesaplar `admin_only` hatası alır, tablolara doğrudan yazma kapalı). Çevrimdışıyken değişiklikler yalnızca bu cihazda kalır; yönetici panelindeki rozet "GLOBAL · tüm oyunculara yayınlanıyor" / "Yalnızca bu cihaz" durumunu gösterir.
- Eski müdahaleler yeni oyunculara tekrar oynatılmaz; yalnızca oyuna başladıktan sonraki müdahaleler uygulanır.

### 📞 Sesli Arama (arkadaşını ara)
- Sohbet → arkadaş listesindeki ya da DM başlığındaki **📞 Ara** düğmesiyle arkadaşın aranır (arkadaş çevrimiçiyse). Karşı taraf Sohbet ekranında **📞 seni arıyor** çubuğunu görür: **Kabul et / Reddet**. Kabul edilince bağlantı kurulur ve **canlı sesli konuşma** başlar (mikrofonu kapat/aç, Kapat; süre sayacı).
- Ses, Supabase **Realtime Broadcast** (WebSocket) üzerinden iki taraf arasında doğrudan akar: mikrofon ~0,65 sn'lik 16-bit mono parçalara bölünüp ~11 kHz'e indirilir, sessiz parçalar gönderilmez; sunucuda ses kaydı saklanmaz. Ek sunucu şeması gerekmez (yalnız `chat_messages.kind` genişletmesi: `call`, `call_accept`, `call_decline`, `call_end`).
- Arama sinyalleri DM kanalına küçük kayıtlar olarak düşer (RLS + arkadaşlık doğrulaması aynen; yalnız arkadaşlar aranır). 40 saniye cevap yoksa arama kapanır; karşı taraf kapatırsa/reddederse bildirim gelir. Sohbet akışında "📞 Sesli arama başlattı / kabul etti / reddetti / kapattı" satırları görünür.
- **Sınırlar:** aynı anda tek arama, iki kişi arası, en fazla 30 dakika; **mikrofonu olmayan/izin vermeyen** oyuncu aramaya katılabilir ama yalnız dinler (sesi gitmez). Bağlantı kurulamazsa "Sesli arama bağlantısı kurulamadı ya da koptu" bildirilir; sesli mesaj göndermeye devam edebilirsin. Grup araması / kamera yoktur.

### 🛡️ Online klan üyeleri Klan ekranında + günlük destek
- Klan (tek oyunculu) ekranının altında **Online Klan üyeleri** listelenir: rol, katkı, oyuncu etiketi; her üyeye **Destek gönder** (günde bir kez: hedefe +500 katkı, sana +100 katkı, klana +5 XP; RPC `clan_support`). Online Klanlar ekranındaki üye listesinde de **Destek** düğmesi vardır. Çevrimdışıyken ya da online klanda değilken bilgi notu ve "Online Klanlar →" kısayolu görünür.

### 🧑‍💼 Yönetici Paneli: oynayan herkes (kayıtlı + misafir) görünür
- **Oyuncular** sekmesine **"Online Dünyası Oyuncuları"** listesi eklendi: kayıtlı oyuncular ve misafirler tek listede; şirket, servet, şöhret, takipçi, klan, tür (Kayıtlı / Misafir) ve son görülme. Veriler `online_profiles`'tan çekilir.
- Oyuncu kayıtları (`players`) artık girişte bir kez değil, oyun sırasında **45 saniyede bir** güncellenir (skor, gün, son görülme); **misafirler de** kendi `sb_<uuid>` satırına yazılır (eskiden tüm misafirler "guest" satırını paylaşıyordu). Kullanıcı adı/e-postası olmayan satırlar boş görünür.
- **Olay kayıtları** artık daha çok eylemi içerir ve en yeniden eskiye sıralanır: yeni oyun, kayıt yükleme, işletme açma/yükseltme, kredi, hisse alım/satımı, suç, mahkûmiyet/beraat (ihtimal ve gün ile), tanıdık kurma, hapishane hamleleri, geri bildirim, yönetici müdahaleleri… Yönetici paneli olayları son görülmeye göre çeker ve tüm türlerin TR/EN etiketleri vardır.

### 🔧 Diğer
- Sunucu şeması: **`docs/COMMUNITY_v1.4.sql`** (idempotent; canlıya uygulandı) — `game_config`, `market_shocks`, `online_clan_supports`, RPC'ler `admin_set_config`, `admin_market_shock`, `clan_support`, `chat_messages` kind/check genişletmesi. Supabase Realtime Broadcast için ek ayar gerekmez (public kanal, publishable anahtar).
- Mevcut tüm v1.0.0–v1.3.0 özellikleri, sohbet, kayıtlar, Supabase katmanı ve otomatik güncelleme korundu; eski kayıtlar uyumlu kalır (yeni alanlar yüklenirken eklenir).
- TR + EN (yeni ~95 anahtar + güncellenen metinler), üç tema, Windows + Linux.

### ✅ Testler
- **V14 testi (ağsız):** 163/163 OK — metinler (TR/EN), ses önizlemenin kendiliğinden susması, intraday grafik verisi (6h/24h/1d, deterministik, 3/6/12 ay düğmeleri, bilinmeyen dönem), misafir liderlik akışı (yerel tablo online'ı ezmez, `sb_<uuid>` satırı, oturum açılınca tablo istenir, bekleme kartı), genel ayarlar (kumarhane oranları, borsa müdahaleleri, eski müdahalelerin atlanması, RPC gövdesi), klan destek modeli, sesli arama modeli (arama/kabul/aktif/kapat, ret, zaman aşımı, eski/yabancı sinyal yoksayma, PCM dönüştürme), arayüz (kaydırma hafızası, hapishane + geri bildirim, mahkûmiyet dökümü, klan online üyeler + destek düğmesi, yönetici online oyuncular listesi, sohbet ekranında Ara düğmesi ve gelen arama çubuğu), telemetri (`sb_<uuid>`, yeni olay türleri), kayıt uyumu, sürüm senkronu.
- **Canlı duman testi (gerçek Supabase, anonim misafirlerle):** 18/18 OK — yönetici RPC'lerinin misafirlere kapalı olması (`admin_only`), `game_config`/`market_shocks` okuma (RLS), doğrudan yazmanın reddi, `clan_support` (katkı +500, XP, günde bir, kendine/üye olmayana red). Ayrıca **gerçek WebSocket arama testi**: arama kanalına katılma ve karşı tarafın yayınladığı ses parçasının alınıp çalma kuyruğuna eklenmesi doğrulandı. Test verileri temizlendi.
- **V13:** 149/149 · **V12:** 182/182 · **V11:** 85/85 · **V1:** 101/101 · **Duman:** 357/357 · **Casino Pro:** 122/122 · **Sohbet:** 71/71. Tüm testler gerçek oyuncu verisini yedekleyip geri koyar.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.4.0.zip`: `cd90a34a221eed20cb83e0f233cccb5d8cd0c410123d7f01c9d4f235dbdce4c3`
**SHA-256** — `CEOCompany_Linux_v1.4.0.zip`: `6eda455bd94137feec43037af6d1d1d21a58a79dbc449421a098d7223db3e1bc`
**SHA-256** — `CEOCompany.exe`: `dc21307c951462160c6d632a211e75811f99ee1c4d4566bd59bac0a50d0e35c3`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `87710c75b99b5522ebc9afba406efd45ddf8898547efa5ca895ec56b10ddd3a2`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- **Bilinçli sınırlar:** (1) yönetici müdahaleleri internet + yönetici hesabı gerektirir; çevrimdışıyken yalnız yerel kalır. (2) Sesli arama iki kişi arası, tek seferde bir arama, 30 dk sınırlıdır; grup araması/kamera yoktur; mikrofon yoksa yalnız dinlenir. (3) Borsa intraday (6 saat / 24 saat / 1 gün) eğrisi günlük kapanışlardan türetilen deterministik bir modeldir (gerçek borsa tick verisi değil). (4) Mahkûmiyet ihtimali bir olasılıktır; yargılamada zar atılır. (5) Linux ikilisi bu ortamda çalıştırılarak test edilemedi. (6) Yönetici RPC'lerinin olumlu yolu (yönetici hesabıyla yazma) bu ortamda yönetici oturumu açılamadığı için canlıda yalnızca "yetkisiz → admin_only" yönünden doğrulandı; SQL ve istemci gövdesi testlerle denetlendi.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.4.0 — “Community & Fixes”**

**Fixes and new features**

- **Sound: "Test Sound" no longer plays forever.** Settings → Sound → Test Sound (and unmuting) now plays a single-shot preview that stops by itself after ~2.2 s (previously it started the looping character voice). Regular character voices (TV, advisor, lobby, bot) are unchanged.
- **Stock chart: 6 Hours / 24 Hours / 1 Day + working 3 / 6 / 12 Months.** Hourly windows are drawn from a deterministic intraday curve derived from daily closes (same curve for every player; 1 Day runs 00:00 → 24:00 and ends at the current price; 24 Hours is the rolling last 24 h; 6 Hours the last 6 h). The 3 / 6 / 12-month buttons now really change the chart (the page used to jump to the top, making them look dead); the period-change stat card is labelled for the selected window.
- **Scrolling no longer jumps to the top.** Pressing any in-page button (filters, tabs, buy, chart period, setting toggles…) keeps your scroll position; the position is restored over a few frames until the content settles, survives two rebuilds in the same frame, background signals (update check, auto-save) and tab switches.
- **Guest players appear in the Online Leaderboard.** The local board no longer replaces the online table; scores are sent to the online table as soon as the guest session opens and the full table of all players is fetched immediately; while connecting you see a "connecting / waiting + reconnect" card instead of the local board. Guests have a unique `sb_<uuid>` row (no more shared "guest" row) and their own row is highlighted.
- **Prison: time flows, sentences are in game days, feedback stays open, odds are transparent.** Every game day removes 1 day from the sentence and you are released automatically; the prison screen shows the release day and the live conviction chance; Feedback (plus Chat, Phone, Settings, Online World) can be opened in prison and you can return to the prison screen. The Crime screen now shows the conviction breakdown (base 50% + risk − connections ×12 − media + extra = total) and explains that the trial rolls a dice (e.g. 25% = one in four).
- **Admin changes reach every player (market + casino).** Casino odds and market interventions (whole market / single ticker) are written to the server (`game_config`, `market_shocks`; RPCs `admin_set_config`, `admin_market_shock`) and applied to every online player (registered + guest) within 15 seconds; players get a notification. Only the admin account can write (server verifies the e-mail; others get `admin_only`; direct table writes are closed). Offline admin changes stay local. Old shocks are not replayed for new players.
- **Voice Call.** Call a friend from the chat friends list or DM header (📞 Call); the other side sees an incoming-call bar with Accept / Decline; once accepted, live audio flows over Supabase Realtime Broadcast (WebSocket): microphone audio is cut into ~0.65 s 16-bit mono chunks downsampled to ~11 kHz, silent chunks are skipped, nothing is recorded on the server. Mute/Unmute, Hang up, call timer. Call signals are small DM messages (`call`, `call_accept`, `call_decline`, `call_end`; RLS and friendship validation unchanged). 40 s ring timeout, notifications for declined / missed / ended / connection lost. Limits: one call at a time, two people, max 30 minutes; without a microphone you can still join and listen; no group calls or video.
- **Online clan members on the Clan screen + daily support.** The Clan screen lists your online clan members (role, contribution, tag) with a daily **Send support** button (+500 to them, +100 to you, +5 XP to the clan; RPC `clan_support`), also available in the Online Clans screen.
- **Admin Panel: everyone playing (registered + guests) is visible.** Players tab gains an "Online World Players" list (registered players and guests: company, wealth, fame, followers, clan, type, last seen; from `online_profiles`). `players` rows are updated every 45 s during play and guests get their own `sb_<uuid>` row. Event log records more actions (new game, load, open/upgrade business, loan, stock buy/sell, crime, convicted/acquitted with chance and days, connection, prison actions, feedback, admin interventions) and is fetched newest first with TR/EN labels.
- **Schema:** `docs/COMMUNITY_v1.4.sql` (idempotent, applied live) — `game_config`, `market_shocks`, `online_clan_supports`, RPCs `admin_set_config`, `admin_market_shock`, `clan_support`, `chat_messages` kind/check extension. No extra Supabase setting is needed for Realtime Broadcast.
- **Tests:** V14 163/163 (offline), live smoke 18/18 (anonymous guests: admin RPCs rejected with `admin_only`, RLS reads, direct writes rejected, `clan_support` daily support), real WebSocket call probe (joined the call channel and received an audio chunk from the peer). V13 149/149, V12 182/182, V11 85/85, V1 101/101, smoke 357/357, Casino Pro 122/122, Chat 71/71. Old saves stay compatible.

**Intentional limits:** (1) admin interventions need internet + an admin account (offline = local only); (2) voice calls are 1:1, one at a time, max 30 min, no group call/video, listen-only without a microphone; (3) the intraday chart is a deterministic model derived from daily closes, not real tick data; (4) conviction chance is a probability — the trial rolls a dice; (5) the Linux binary is cross-compiled and was not run-tested in this environment; (6) the positive path of the admin RPCs (writing as the admin) could not be exercised live in this environment (no admin session available) — only the "unauthorised → admin_only" direction was verified live; SQL and client bodies are covered by tests.

**License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
