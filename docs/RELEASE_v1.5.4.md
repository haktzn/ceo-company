# CEO Company v1.5.4 — Windows + Linux (64-bit) · Hata düzeltmeleri, FPS ve optimizasyon

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.5.4**, oyunun tamamında yapılan bir hata avı + performans/FPS çalışmasının sürümüdür: bulunan hatalar düzeltildi, Yılbaşı temasının çizim yükü masaüstü teması seviyesine indirildi, Ekip sayfası ve menü işlemleri hızlandırıldı, sayfa içi tıklamalar hızlı tazelemeye geçirildi. Oyun mekanikleri, kayıt formatı ve online sistem değişmedi; sunucu değişikliği yoktur.

## Düzeltilen hatalar

- **Katlanmış kategorideki gizli menü satırı kendiliğinden görünüyordu:** "Şirket Yönetimi" gibi kapalı bir kategoride bir satırın rozeti değişince (ör. aday sayısı artınca "Ekip" satırı) satır yeniden yaratılıp görünür hale geliyor, kapalı kategori bir anda açılıyordu. Artık gizli satırlara dokunulmaz; kategori açılınca güncel rozetle gelir.
- **Sohbet sekmesi her oyun günü/olay sinyalinde baştan kuruluyordu:** Oyun durumu değişince (gün geçişi, arka plan olayları) ChatView yeniden yaratılıyor, yazışma alanı tazeleniyordu. Artık Sohbet açıkken durum sinyalleri ChatView'a dokunmaz (ChatView zaten sohbet sinyalleriyle kendini yerinde tazeler); yalnız menü rozetleri ve üst bar güncellenir.
- **Kayıt listesi özeti ile dosya uyuşmazlığı:** arka plandaki otomatik kayıt sürerken oyun durumu değişirse (ör. harcama), "Şirketlerim"/lobi özeti dosyadaki değeri değil daha yeni değeri gösterebiliyordu. Artık özet, kaydın başladığı andaki anlık görüntüden yazılır (liste = dosya).
- **Canlı saat her karede yeniden yazılıyordu:** üst bardaki geri sayım metni ve ilerleme çubuğu yalnız değiştiğinde güncellenir (gereksiz yerleşim tazeliği yok).

## FPS ve optimizasyon

- **Yılbaşı teması artık masaüstü teması kadar hafif:** sabit dekor (çam ağaçları, hediyeler, ışık teli) ayrı katmanda yalnız pencere boyutu değişince çizilir; hareketli katman yalnız kar tanelerini, parıltıları ve ampul ışıklarını çizer. Çizim çağrıları **825 → 656** (koyu temada 647); kar tanesi 72 → 60 (büyük taneler 2 çapraz kolla 6 kollu görünüm, her kare 2 çizgi). Çalışan oyunda Yılbaşı teması FPS'i koyu temayla aynı: **165 fps / 6,06 ms** (kare başına en uzun 6–8 ms).
- **Ekip (personel) sayfası:** çok çalışanı olan şirketlerde (ör. 60 çalışan) sayfa her açılışta ~1400 düğüm kuruyordu. Artık ilk 12 çalışan gösterilir; **"Daha fazla göster (+24)"** ile 24'er artırılır (kartlar ve liste için ayrı), **"Daha az göster"** ile başa dönülür. Tüm çalışanlara erişim korunur. 40 çalışanlı şirkette tıklama → ekran **~230 ms → ~90 ms**; düğüm sayısı ~%45 azaldı.
- **Menü işlemleri:** favori ekleme/çıkarma (☆/★), kategori açma/kapama ve menüyü daraltma/geliştirme artık yalnız kenar çubuğunu yeniden kurar; açık sayfa ve üst bar korunur (100+ ms → ~20 ms, sayfa kaydırması bozulmaz).
- **Sayfa içi tıklamalar hızlı tazelemeye geçti:** ses/müzik ayarı, Borsa filtreleri/arama/hisse seçimi, Online alt sekmeleri, personel kartı seçimi, Ayarlar'daki seçimler gibi 130+ tıklama artık kabuğu (üst bar + 52 satırlık menü) yeniden kurmadan yalnız sayfa içeriğini + üst bar metriklerini tazeler (`_refresh_ui`). Tema, dil, logo, genel merkez, hapishane gibi yapısal değişiklikler otomatik olarak tam çizime düşer.
- **Ayarlar:** 42 ülke düğmesi yerine daha derli toplu bir **açılır liste** (Genel Merkez).
- **Haber şeridi (ticker)** 60 Hz yerine ~30 Hz çizilir (62 px/sn → akıcı, yarı yük).

## Yapılan hata avı (nasıl doğrulandı)

| Denetim | Sonuç |
|---|---|
| Rastgele düğme tıklama (50 sekmede 305 tıklama; sil/çıkış gibi yıkıcı olanlar hariç) | **0 hata** |
| 420 günlük rastgele oyun simülasyonu (işletme, hisse, kredi, suç, ihale, medya, klan, sosyal, kaydet/yükle, arayüz) | **0 script hatası** (oyun iflasla bitti) |
| Aynı simülasyon gerçek kaydın kopyasıyla 134 gün | **0 hata** |
| Giriş / kayıt / online ayar / lobi / yeni şirket / oyun sonu ekranları × 2 dil × 4 tema | **0 hata** |
| Gerçek kayıtla 51 sekme × TR/EN × 4 tema + favori, menü daraltma, kategori, Ctrl+K arama, bildirim merkezi, sayfalama, merkez seçici | **0 hata** |
| 13 otomatik test hattı | hepsi yeşil |

## Ölçümler (kullanıcının kaydının kopyası, gerçek 1440×900 pencere)

| Ölçüm | Öncesi (v1.5.3) | v1.5.4 |
|---|---|---|
| Yılbaşı tema çizim çağrısı | 825 | **656** (koyu tema 647) |
| Yılbaşı tema çalışan oyun FPS | 145–156 | **165** (koyu temayla aynı) |
| Ekip sayfası tıklama → ekran (60 çalışan) | 233 ms | **~90 ms** |
| Ekip sayfası düğüm sayısı (40 çalışan) | ~1400 | **~800** |
| Favori / kategori / menü daraltma | tam çizim (~100 ms) | **~20 ms** (yalnız kenar çubuğu) |
| Ayarlar'da ses düğmesi, Borsa filtresi, Online alt sekmesi vb. | tam çizim 30–90 ms | **içerik-only ~10–30 ms** |
| Diğer sekmeler (tıklama → ekran) | 24–115 ms | 23–115 ms (değişmedi) |

## Bilinen sınırlar / dürüst notlar

- Ayarlar ve Borsa sayfaları ilk açılışta hâlâ ~100 ms civarındadır (çok sayıda kontrol + ilk yerleşim/çizim); bunlar tek seferlik açılış maliyetidir.
- Ekip sayfasında "Daha fazla göster"e basmak o sayfayı o an için büyütür (60 çalışanın tamamı bir seferde istenirse ~160 ms). Varsayılan görünüm hızlıdır.
- Fuzz/simülasyon testleri oyun mantığındaki çalışma zamanı hatalarını arar; denge/ekonomi dengesizliklerini değil.
- Ölçümler bu makinede (Windows, 1440×900) alınmıştır; farklı donanımda mutlak süreler değişir, oranlar korunur.

### ✅ Testler
- **V154 testi (ağsız, yeni):** 48/48 OK — katlanmış kategoride gizli satırın görünür olmaması + görünür satırın yerinde tazelenmesi, Sohbet'te durum sinyalinin ChatView'ı koruması, favori/kategori/menü daraltmanın yalnız kenar çubuğunu kurması, `_refresh_ui` hızlı tazeleme + logo değişince tam çizime düşmesi, Ekip sayfası sayfalama (12 → 36 → tümü), Ayarlar Genel Merkez açılır listesi (42 ülke, seçim), async kayıt özetinin kayıt anındaki değeri göstermesi, Yılbaşı'nın iki katmanı (sabit + hareketli, fare geçirmez, statik katman işlem yapmaz), sürüm senkronu + BOM.
- **Mevcut testler:** Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71 · V1 101/101 · V11 86/86 · V12 182/182 · V13 149/149 · V14 173/173 · V142 93/93 · V151 28/28 · V152 27/27 · V153 55/55.
- **Konsol denetimi:** Duman testi stderr biçimlendirme/script hatası **0**.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.5.4.zip`: `9fb422651a7fb6f6736a3070d8194b997c7dfcc8d12d76c3c45584ae2b787b52`
**SHA-256** — `CEOCompany_Linux_v1.5.4.zip`: `d525f6b7aa842a21d12769c990e64596c3c88c9a938336fe5834aafbc4674d3c`
**SHA-256** — `CEOCompany.exe`: `ecf277fb26287e694ca335751520fcbca408771fda89b59ba58e0fde0462e386`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `ead127e7aacb17dfe744f4ce4325579f50bc207ac56fb6031b2019b46490f806`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur (1.5.0–1.5.3 kullanıyorsan bir sonraki açılışta 1.5.4'e otomatik geçer); Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.5.4 — Bug fixes, FPS and optimization**

- **Fixed bugs:** (1) a hidden sidebar row inside a collapsed category (e.g. "Team" when its badge changed) was recreated visible and popped out of the closed category — hidden rows are now left untouched; (2) the Chat tab was rebuilt on every game-state signal (day tick, background events) — ChatView now stays intact on state signals (only sidebar badges and the top bar update); (3) the save-list summary could show a newer state value than the file while a background autosave was in flight — the summary is now taken from the snapshot that was actually saved; (4) the live clock label and progress bar are only written when their value changes.
- **FPS & optimization:** (1) Christmas theme is now as light as the desktop themes: static decor (pine trees, gifts, garland wire) lives in its own layer drawn once per resize and the animated layer only draws snowflakes, sparkles and bulb lights — draw calls 825 → 656 (dark = 647), flakes 72 → 60; running FPS in the Christmas theme equals the dark theme (165 fps / 6.06 ms). (2) Team page paginates: first 12 employees, "Show more (+24)" (cards and list separately), "Show less"; all employees stay reachable; click→screen ~230 ms → ~90 ms with 40 employees. (3) Favorites, category collapse and sidebar collapse rebuild only the sidebar (page and top bar untouched; ~100 ms → ~20 ms). (4) 130+ in-page clicks (sound/music settings, stock filters/search/selection, Online sub-tabs, staff selection, Settings choices…) now use fast content-only refresh (`_refresh_ui`) that keeps the shell and falls back to a full rebuild for structural changes (theme, language, logo, HQ, prison…). (5) Settings uses a dropdown for the 42-country HQ picker; the news ticker draws at ~30 Hz.
- **Bug hunt performed:** 305 random button presses across 50 tabs → 0 errors; 420-day randomized gameplay simulation → 0 script errors (plus 134 days on a copy of the real save); auth/register/online-config/lobby/new-company/game-over screens × 2 languages × 4 themes → 0 errors; real save scanned across 51 tabs × TR/EN × 4 themes + interactions → 0 errors; all 13 automated test suites green.
- **Known limits:** Settings and Stocks pages still take ~100 ms on first open (many controls + first layout/draw); pressing "Show more" on Team builds the requested employees at once; fuzz tests target runtime errors, not game balance; timings are from this machine (Windows, 1440×900).
- **Tests:** new offline V154 48/48; Smoke 357, Casino Pro 122, Chat 71, V1 101, V11 86, V12 182, V13 149, V14 173, V142 93, V151 28, V152 27, V153 55 — all green; smoke stderr formatting/script errors: 0. No server/schema changes; save format unchanged.
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
