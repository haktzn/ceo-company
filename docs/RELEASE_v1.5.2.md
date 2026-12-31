# CEO Company v1.5.2 — Windows + Linux (64-bit) · Düzeltme: bozuk metinler ve biçimlendirme hataları

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.5.2**, v1.5.1'in ardından **kullanıcının kendi hesabıyla canlı doğrulama** sırasında yakalanan metin hatalarını düzeltir: Sohbet'te "son görülme" metinleri, Sözleşmeler başlığı, İhale kuralı ve Gündem fenomen haberi. Artık `Loc.t` biçimlendirmesi güvenli: eksik/fazla argüman veya sayı yerine metin geçilse bile konsol hatası oluşmaz, ekranda ham anahtar (`chat_min_ago` gibi) görünmez. Sunucu/şema değişikliği yoktur; yalnız istemci düzeltmesidir.

## Bu sürümde düzeltilenler

- **Sohbet — "son görülme" metinleri:** çevrimdışı bir arkadaşın altında "5 dk önce / 3 sa önce / 2 gün önce" yerine ham `chat_min_ago` / `chat_hour_ago` / `chat_day_ago` anahtarı görünüyor ve konsola "String formatting error: a number is required" düşüyordu (`chat.gd` `ago_text` sayı yerine metin geçiyordu). Artık doğru metin gösteriliyor ("Çevrimdışı · 5 dk önce", EN "2 h ago" gibi).
- **Sözleşmeler başlığı:** "Aktif Sözleşmeler (%d / 3)" metnine iki argüman geçildiği için "not all arguments converted" hatası oluşuyor ve başlık düzgün biçimlenmiyordu; metin artık "Aktif Sözleşmeler (%d / %d)" → "Aktif Sözleşmeler (2 / 3)" (EN "Active Contracts (2 / 3)").
- **İhale kuralı (%20):** "kazanan, teklif tutarının %20'si kadar kâr eder" ve EN "earns 20% of the bid" metinlerindeki kaçırılmamış `%` biçimlendirme hatasına ("unsupported format character") yol açıyordu; artık "…%20'si…" / "…20% of…" doğru görünüyor.
- **Gündem — fenomen haberi:** "X adlı fenomen viral bir video paylaştı" metni platform adı da geçirildiği için biçimlenemiyordu; artık "X adlı fenomen Instory platformunda viral bir video paylaştı; takipçileri patladı!" (EN "Creator X posted a viral video on ViewTube; followers exploded!").
- **Güvenli metin biçimlendirme (`Loc.t`):** yer tutucu sayısına göre argümanlar hizalanır (fazlası yok sayılır, eksiği güvenle doldurulur), `%d`/`%x`/`%f` için metin olarak gelen sayılar dönüştürülür, kaçırılmamış `%` içeren metinler bozulmadan döner. Böylece ileride benzer bir çağrı olsa bile ekranda ham anahtar/bozuk metin ya da konsol hatası oluşmaz. Mevcut tüm metinler (8.371 dize, TR+EN) tarandı; kalan `%` kullanımları argümansız çağrılan düz metinlerdir (ör. "%45", "+%25") ve etkilenmez.
- v1.5.1 online bağlantı kurtarma düzeltmesi (401 sonrası otomatik yeniden bağlanma), v1.5.0 arayüz yenilemesi ve tüm özellikler değişmeden geçerli.

## Canlı doğrulama (kullanıcının kendi hesabı ve bilgisayarı)

- Gerçek oturum (Google ile girişli hesap) ile açılışta erişim belirteci geçersizleştirildi → Online Dünya **6,5 sn içinde** açıldı (token yenilendi, Sohbet hazır).
- Oturum açıkken 401 simülasyonu → **4,8 sn içinde** yeniden bağlandı.
- Arayüz: Online Dünya, Pazar Yeri ve Liderlik sekmeleri içerik gösterdi ("bağlanılıyor" kapısı yok); Sohbet sekmesi Genel Sohbet ile açıldı.
- Sohbet'in sol panelini çizerken oluşan "String formatting error: a number is required" hatası bu sürümle giderildi; doğrulama sonrası konsolda biçimlendirme hatası kalmadı.

### ✅ Testler
- **V152 testi (ağsız, yeni):** 27/27 OK — güvenli biçimlendirme (fazla/eksik argüman, metin→sayı, kaçırılmamış %, `%%`), düzeltilen dört metin (TR+EN), Sohbet "önce" ve son görülme metinleri, sürüm senkronu + BOM.
- **Mevcut testler:** Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71 · V1 101/101 · V11 86/86 · V12 182/182 · V13 149/149 · V14 173/173 · V142 93/93 · V151 28/28.
- **Kullanıcının gerçek kaydıyla tam tarama:** gerçek şirket kaydı (OpenAI) yüklendi; 51 sekme × 2 dil (TR/EN) × 4 tema (dark/light/christmas/contrast) = 408 sayfa açılışı yapıldı; konsolda **0 hata / 0 uyarı** (çıkıştaki ObjectDB uyarısı harness kaynaklı). Kayıt dosyasına zarar verilmedi.
- **Konsol denetimi:** Duman testi stderr'inde biçimlendirme hatası **0** (önceden 19).`n- **Kararsız test düzeltildi (V11):** kurul oylaması testi tek denemede "hayır" çıkacağını varsayıyordu; kurul üyesi rastgele "evet" deyince eşitlikte (1 no / 1 yes) oyun kuralı gereği öneri kabul ediliyor ve test seyrek olarak başarısız oluyordu. Test artık oyun kuralıyla tutarlı (ret yalnız `no > yes` iken) ve reddedilen bir oy görülene kadar (en fazla 40 deneme) kontrollü; 4 ardışık koşuda 86/86.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.5.2.zip`: `73138de94c232a9fb48d9c78e4e1813d83ce6c7b3e4dbf5c00a90326b34441ff`
**SHA-256** — `CEOCompany_Linux_v1.5.2.zip`: `c0cd96caeefa644afe64cf08d04704bba2e02c8cb59cdd98d912ef2f0689842a`
**SHA-256** — `CEOCompany.exe`: `2dd7250cb9771911b40931e17b67cd3b2305b59c8005ba0e73bda19f199d8b98`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `e0091d39503af6b7487dd95b6daec44e0b917c63c3dc85d2cc07ce0abd1d7dcf`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur (1.5.0/1.5.1 kullanıyorsan bir sonraki açılışta 1.5.2'ye otomatik geçer); Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.5.2 — Fix: broken texts and formatting errors**

- **Chat "last seen" texts:** an offline friend's label showed the raw `chat_min_ago` / `chat_hour_ago` / `chat_day_ago` key instead of "5 min ago / 3 h ago / 2 d ago" and logged "String formatting error: a number is required" (`ago_text` passed strings to `%d` placeholders). Now shows "Offline · 5 min ago" etc.
- **Active Contracts header:** two arguments were passed to a single `%d` placeholder ("not all arguments converted"); the string is now "Active Contracts (%d / %d)" → "Active Contracts (2 / 3)".
- **Tender rule (20%):** unescaped `%` in "earns 20% of the bid" caused "unsupported format character"; escaped properly so it renders "…20% of…" (TR "…%20'si…").
- **Trending agenda viral news:** now includes the platform ("Creator X posted a viral video on ViewTube; followers exploded!").
- **Safe `Loc.t` formatting:** arguments are aligned to the placeholder count (extras ignored, missing filled safely), numeric strings passed to `%d`/`%x`/`%f` are coerced, and strings with unescaped `%` come back intact. All 8,371 strings (TR+EN) were audited; remaining literal `%` uses are no-arg strings (e.g. "45%", "+25%") and are unaffected.
- **Live verification on the user's own account and machine:** invalid access token at launch → Online World ready in 6.5 s (token refreshed, Chat ready); mid-session 401 → reconnected in 4.8 s; Online World / Marketplace / Leaderboard rendered content (no "connecting" gate); Chat opened General Chat. The formatting error seen while drawing Chat's left panel is gone and the console shows no formatting errors after the fix.
- **Tests:** new offline V152 27/27; Smoke 357, Casino Pro 122, Chat 71, V1 101, V11 86, V12 182, V13 149, V14 173, V142 93, V151 28 — all green; smoke stderr formatting errors: 0 (was 19). No server/schema changes. v1.5.1 online recovery and all v1.5.0 UI features are unchanged.
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
