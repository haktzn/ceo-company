# CEO Company v1.5.3 — Windows + Linux (64-bit) · Performans: tıklama gecikmesi, ekran titremesi ve kayıt donmaları giderildi

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.5.3**, oynanışta hissedilen üç sorunu düzeltir: **(1)** menü/sekme tıklamalarında oluşan gereksiz donma ve geç ekran gelmeleri, **(2)** ekranın sürekli "gidip gelmesi" / titremesi, **(3)** her 15 saniyede bir oluşan otomatik kayıt takılması. Oyun mekanikleri, kayıt formatı ve online sistem değişmedi; sunucu değişikliği yoktur.

## Sorun neydi? (v1.5.0'da eklenen arayüz katmanının yan etkileri)

- **Her sinyalde tam yeniden çizim:** Online Dünya'dan gelen her veri yanıtı (açılışta ~27 istek, 60 sn'lik profil senkronu, 3 sn'lik kanal taraması…) veya oyun durumundaki her değişiklik, üst bar + 52 satırlık menü + sayfanın tamamını baştan kuruyordu (~60-120 ms). Tıklama sırasında da sinyal gelince çizim üst üste biniyordu.
- **Her çizimde "belirme" karartması:** İçerik her yeniden çizimde saydamlık 0'dan başlayıp 0,18 sn'de beliriyordu → saniyede birkaç kez tekrarlanınca ekran **titriyormuş / gidip geliyormuş** gibi görünüyordu.
- **Sekme tıklaması:** Her tıklamada kenar çubuğu (350+ düğüm) + üst bar (harita, online göstergesi, düğmeler) + sayfa baştan kuruluyordu. "Şirketlerim" ve "Ayarlar" sayfaları ayrıca kayıt dosyalarını (2-3 MB, şifreli) her açılışta yeniden okuyup çözüyordu (~250 ms).
- **Otomatik kayıt:** 15 saniyede bir ve her oyun günü sonunda tüm kayıt ana iş parçacığında hazırlanıyordu: JSON ~100 ms + şifreleme (XOR/base64/HMAC) ~150 ms + yazma ~10 ms ≈ **270-300 ms donma**.

## Bu sürümdeki düzeltmeler

- **Sinyal birleştirme:** Sinyal kaynaklı (kullanıcı tıklaması olmayan) tazelemeler artık aynı karenin sonunda **tek** çizime iner (aynı karede 10 sinyal → 1 çizim). Online/Sohbet sinyalleri en fazla 350 ms'de bir tazeler; ilgisiz sayfaları hiç etkilemez; Online oturumu "bağlanılıyor" aşamasındayken gelen ara veri sinyalleri yok sayılır (kapı ekranı sabit kalır).
- **Titremesiz tazeleme:** "Belirme" animasyonu yalnızca sayfa gerçekten değişince (sekme, dil, tema) oynar. Aynı sayfanın sinyalle yerinde tazelenmesi içeriği 1 opaklıkta kurar → **titreme yok**. Sekme geçişindeki yumuşak belirme korunur.
- **Sekme tıklamasında kabuk sabit:** Üst bar ve kenar çubuğu artık sekme değişiminde yeniden kurulmaz; yalnız sayfa içeriği kurulur, menüde yalnız aktif durumu/rozeti değişen satırlar (genelde 1-3 satır) yerinde tazelenir. Üst bardaki nakit / şirket değeri / günlük kâr, gün-altbilgisi, bildirim zili sayacı ve menüdeki sıralama/sayaç rozetleri **tam çizim olmadan** yerinde güncellenir. Sayfa içi alt sekmeler/filtreler (Online sekmeleri, finans sekmeleri vb.) de yalnız içeriği tazeler.
- **Kayıt listesi önbelleği:** Kayıt özetleri (şirket, gün, nakit…) dosya başına önbelleğe alınır; dosya değişmediyse yeniden çözülmez, oyunun kendi kaydından sonra girdi doğrudan güncellenir. "Şirketlerim" / "Ayarlar" açılışı ~250 ms'den ~5-10 ms'ye iner.
- **Dondurmayan otomatik kayıt:** Otomatik kayıt (15 sn + gün sonu) artık JSON'u her karede ~3 ms'lik dilimlerle üretir, şifrelemeyi (XOR/base64/HMAC) arka plan iş parçacığında yapar, dosyaya yazmayı ana iş parçacığında atomik olarak (~5-10 ms) tamamlar. Üretilen JSON `JSON.stringify(state)` ile **birebir aynıdır**; dosya biçimi değişmedi. Elle kayıt ve çıkışta kayıt senkron kalır (bekleyen otomatik kayıt iptal edilir, yeni kayıt kazanır).
- **Hafif arka plan katmanları:** Hareketli arka plan ve (Yılbaşı temasındaki) kar/ışık katmanı 60 Hz yerine ~30 Hz yeniden çizilir; görünüm aynı, kare maliyeti yarıya iner.
- v1.5.2 metin düzeltmeleri, v1.5.1 online bağlantı kurtarma ve v1.5.0 arayüz yenilemesi değişmeden geçerli.

## Ölçüm sonuçları (gerçek pencere, 1440×900, kullanıcının gerçek kaydının kopyası, Yılbaşı teması)

| Ölçüm | v1.5.2 (öncesi) | v1.5.3 |
|---|---|---|
| Ortalama sekme kurulumu (headless, 25 sekme) | ~91-103 ms | **~25 ms** |
| "Şirketlerim" sekmesi | ~276 ms | **~7 ms** |
| "Ayarlar" sekmesi | ~330-430 ms | **~60 ms** |
| Online alt sekme geçişi (Rütbeler/Pazar/Klanlar…) | 60-90 ms + titreme | **5-15 ms** |
| Online veri sinyali ×30 (market açık) | 30 tam çizim (titreme) | **≤1 tazleme** |
| Aynı sayfa sinyalle tazelenince içerik opaklığı | 0.00 → 1.00 (titreme) | **1.00 sabit** |
| Otomatik kayıt sırasında en uzun kare (pencere) | ~280-300 ms | **~23 ms** |
| Boşta kare süresi (ortalama) | ~7 ms | ~7 ms |
| Gerçek pencerede tıklama → ekran (çeşitli sekmeler) | — | 27-143 ms (ağır "Ekip" sekmesi ~230 ms) |
| Gerçek pencerede Online alt sekmeler | — | en uzun kare 35 ms |

## Bilinen sınırlar / dürüst notlar

- "Ekip" (personel) sayfası çok sayıda çalışan kartı (deneyim/sadakat/performans çubukları, düğmeler) çizdiği için hâlâ en ağır sayfadır (~230 ms / tıklama). Liste sanallaştırması (yalnız görünen satırları çizme) bu sürümde yapılmadı.
- Pencere duraklatıldığında / boyutu değiştirildiğinde normal yeniden yerleşim maliyeti vardır.
- Editörde (düzenlenmemiş proje) veya eski kayıtlarda ilk açılış bir kereye mahsus yavaş olabilir (kayıt listesi ilk çözümü ~250 ms).
- Ölçümler bu makinede (Windows, 1440×900) alınmıştır; farklı donanımda mutlak süreler değişir, oranlar korunur.

### ✅ Testler
- **V153 testi (ağsız, yeni):** 55/55 OK — sinyal birleştirme (3 sinyal → 1 çizim), aynı sayfa tazelemesinde opaklık 1.00 kalması (titreme yok), sekme değişiminde belirmenin sürmesi, kabuğun (üst bar + menü) sekme geçişinde yeniden kurulmaması, menü satırlarının/favorilerin yerinde tazelenmesi, üst bar metriklerinin (nakit/değer/kâr) yerinde güncellenmesi, Online sinyallerinin ilgisiz sayfayı çizdirmemesi + 30 sinyalin ≤1 tazelemeye inmesi + hazır değilken kapı ekranının sabit kalması, kanal sinyalinin diğer sayfaları etkilememesi, `_set_ui` alt sekmelerinin kabuğu koruması, tema/dil değişiminde tam çizim, kayıt listesi önbelleği (soğuk/sıcak/ kayıttan sonra güncel), async otomatik kayıt (parçalı JSON == `JSON.stringify(state)`, imzalı dosya, .bak, meşgulken atlama, senkron kayıt önceliği, yüklemede iptal, gün sonu async), sürüm senkronu + BOM.
- **Mevcut testler:** Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71 · V1 101/101 · V11 86/86 · V12 182/182 · V13 149/149 · V14 173/173 · V142 93/93 · V151 28/28 · V152 27/27.
- **Konsol denetimi:** Duman testi stderr biçimlendirme/script hatası **0**.
- **Gerçek pencere doğrulaması:** kullanıcının gerçek kaydının kopyasıyla (OpenAI) 1440×900 pencerede tüm ölçümler alındı; çalışma sırasında hata/uyarı yok.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.5.3.zip`: `ea6d05541ee7bad646ca77b7d9c7a12046a5a9b1a51db4e9479a1d5bbebc9097`
**SHA-256** — `CEOCompany_Linux_v1.5.3.zip`: `e52e65d6b1cd21086f4fad5180e49053760354732cfcbfffc6a03d2cb8281953`
**SHA-256** — `CEOCompany.exe`: `1adefd38ebfdb0450502e80d45cf2e0e7f7df5c323d9519db43013c4ca6d9f13`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `d42cd5433bdae29c4f5b0e1200a384fbc783db107c4eb87de254b6428f20aff7`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur (1.5.0/1.5.1/1.5.2 kullanıyorsan bir sonraki açılışta 1.5.3'e otomatik geçer); Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.5.3 — Performance: click lag, screen flicker and autosave hitches fixed**

- **What was wrong (side effects of the v1.5.0 UI layer):** every Online data signal (~27 responses at launch, 60 s profile sync, 3 s channel poll…) and every game-state change rebuilt the whole shell (top bar + 52-row sidebar + page, 60-120 ms); every rebuild replayed the content fade-in (opacity 0 → 1 in 0.18 s), so the screen visibly flickered several times a second; every tab click rebuilt the sidebar (350+ nodes) + top bar + page, and "My Companies"/"Settings" re-read and decoded all save files (2-3 MB, signed) on each open (~250 ms); the 15-second and day-end autosaves serialised (~100 ms), encoded (~150 ms) and wrote (~10 ms) the whole save on the main thread (~270-300 ms freeze).
- **Fixes:** (1) signal-driven refreshes are coalesced to a single deferred rebuild per frame (10 signals → 1 build); Online/Chat signals refresh at most every 350 ms and never touch unrelated pages; data signals while the Online gate is loading are ignored. (2) The fade-in only plays when the page actually changes (tab/language/theme); same-page refreshes build at opacity 1 → no flicker, while tab changes keep the smooth fade. (3) Tab switches keep the shell: only the page content is built and only the 1-3 sidebar rows whose active state/badge changed are replaced in place; top-bar metrics (cash/value/daily profit, day subline, notification bell, sidebar rank/badges) update in place. Sub-tabs/filters (`_set_ui`) also refresh content only. (4) Per-file save-summary cache: `list_saves()` is ~1-2 ms when files are unchanged and is updated in place after our own save. (5) Non-blocking autosave: JSON is produced in ~3 ms slices per frame, XOR/base64/HMAC runs on a background thread, and the file is written atomically on the main thread (~5-10 ms). The produced JSON is byte-identical to `JSON.stringify(state)`; manual/quit saves stay synchronous and cancel a pending autosave. (6) Animated backdrop and the Christmas snow layer redraw at ~30 Hz instead of 60 Hz.
- **Measured (real 1440×900 window, copy of the user's real save, Christmas theme):** average tab build ~91-103 ms → ~25 ms (headless, 25 tabs); My Companies ~276 → ~7 ms; Settings ~330-430 → ~60 ms; Online sub-tabs 60-90 ms + flicker → 5-15 ms; 30 Online data signals → ≤1 refresh; content opacity during same-page refresh 0→1 (flicker) → constant 1.00; longest frame during autosave ~280-300 ms → ~23 ms; idle frame ~7 ms; click→screen in the real window 27-143 ms (heaviest: Team ~230 ms).
- **Known limit:** the Team (staff) page still draws many employee cards and remains the heaviest page (~230 ms per click); list virtualisation was not done in this release.
- **Tests:** new offline V153 55/55; Smoke 357, Casino Pro 122, Chat 71, V1 101, V11 86, V12 182, V13 149, V14 173, V142 93, V151 28, V152 27 — all green; smoke stderr script/formatting errors: 0. No server/schema changes; save format unchanged.
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
