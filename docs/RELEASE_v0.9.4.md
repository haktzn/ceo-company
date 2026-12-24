# CEO Company v0.9.4 — Windows (64-bit)

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, `CEOCompany.exe` dosyasına çift tıkla.

> Bu sürüm bir **güven ve şeffaflık** güncellemesidir: oyunun kaynak kodu artık herkese açık değil, buna karşılık gizlilik, güvenlik ve sürüm notları burada açıkça yayımlanıyor.

## Bu sürümde neler var?

### 🛡️ Güven ve şeffaflık
- **Kaynak kodu artık özel (private) depoda.** Oyunun motor kodu, veri dosyaları ve sunucu tarafı yapılandırması herkese açık değildir; dışarıdan yalnızca bu depo (belgeler, sürüm notları, indirme paketleri) görünür.
- **Lisans ve telif hakkı** oyunun içinde de görünür: Ayarlar → sürüm satırının altında "© 2026 haktzn · Tüm hakları saklıdır · CEO Company" ve belge bağlantısı.
- **İndirilen dosyalar doğrulanabilir:** her sürüm için SHA-256 özetleri (aşağıda ve `SHA256SUMS` içinde) yayımlanır. İndirdiğin zip'in özetini karşılaştırarak dosyanın değiştirilmediğinden emin olabilirsin.
- **Gizlilik & Güvenlik belgesi:** oyunun hangi verileri topladığı, nereye sakladığı ve neyi asla yapmadığı açıkça yazılı (aşağıda).
- **Oyun içi bağış düğmesi** yalnızca tarayıcıda `buymeacoffee.com/ceocompany` sayfasını açar; başka bir bağlantı açmaz.

### 🐛 Düzeltmeler
- Ayarlar → "Kayıt İşlemleri" açıklaması güncellendi: oyun artık her oyun günü sonunda, pencere kapanırken ve güncelleme öncesinde otomatik kaydeder (eski "15 günde bir" metni kaldırıldı).
- Kaynak kodun yayımlanması sırasında oluşan ekran görüntüsü/derleme artıkları indirme paketine dahil edilmez.

### Önceki sürümlerden gelenler (özet)
- **v0.9.3:** Geri bildirim ekranı tamamen Türkçe (renkli konu çipleri, koyu temaya uyan mesaj kutusu, Türkçe tarihli geçmiş listesi); menü ikonları yazıyla tam hizalı; sol altta bağış kutusu.
- **v0.9.2:** **Şirketlerim** (çoklu şirket kaydı, tek tıkla dönüş, iki adımlı silme, `_deleted` klasörüne kurtarılabilir çöp); oturum açıkken otomatik devam; her gün otomatik kayıt; güncellemeler kayıtlara dokunmaz.
- **v0.9.1:** Yönetim Kurulu işe alım / görevden alma.
- **v0.9.0:** Hile paneli kaldırıldı, otomatik güncelleme eklendi.

## Gizlilik ve Güvenlik (özet)

| Konu | CEO Company ne yapar? |
|---|---|
| Hesap | Misafir olarak oynayabilirsin. Giriş yaparsan (e-posta, Google, Discord) kimlik doğrulama Supabase üzerinden yapılır; şifren bize hiçbir zaman ulaşmaz. |
| Kayıt dosyaları | Yalnızca bu bilgisayarda `%APPDATA%\Godot\app_userdata\CEO Company\saves\` altında tutulur. Cihaza ve hesaba bağlı HMAC imzasıyla şifrelenir; başka cihaza kopyalanan veya değiştirilen kayıt açılmaz. |
| Bulut | Yalnızca sen giriş yaptıysan: liderlik tablosu skoru, geri bildirimler ve güvenlik olay kayıtları (giriş/çıkış, hile denemesi, kayıt kurcalama). Kayıt dosyanın tamamı buluta yüklenmez. |
| Geri bildirim | Yazdığın mesaj ve istediğin iletişim bilgisi geliştiriciye iletilir; başka kimseye satılmaz, reklam için kullanılmaz. |
| Telefon / kamera / kişiler | Oyun bunlara erişmez. |
| Üçüncü taraf reklam | Yoktur. Analitik izleme yoktur; yalnızca yukarıdaki güvenlik kayıtları tutulur. |
| İnternet | İnternet yokken de misafir olarak tamamen çevrimdışı oynanır. |
| Güncellemeler | Yalnızca resmi kaynaktan (bu sayfa / oyun içi güncelleyici) indirilir ve SHA-256 ile doğrulanır. |

**Sorumlu:** haktzn · İletişim: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) üzerinden veya oyun içi **Geri Bildirim** ekranından.

## Telif ve kullanım
- CEO Company © 2026 haktzn. Tüm hakları saklıdır.
- İndirme paketlerini yalnızca kişisel kullanım için indirebilirsin. Oyunun veya kaynak kodunun izinsiz kopyalanması, değiştirilmesi, yeniden dağıtılması veya ticari amaçla kullanılması yasaktır.
- Oyun kaynak kodu açık kaynak değildir; bu depo yalnızca belge ve paket dağıtımı içindir.
- Tüm şirket, marka ve kişi isimleri parodi/kurgusaldır; gerçek kişi ve kurumlarla ilgisi yoktur.

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `CEOCompany.exe` | Oyun (Windows 64-bit) |
| `CEOCompany.pck` | Oyun verisi — exe ile aynı klasörde olmalı |
| `README.txt` | Kısa kullanım notları |
| `ONLINE_SETUP.md` | Online altyapı (Supabase) kurulum kılavuzu |

**SHA-256** — `CEOCompany_Windows_v0.9.4.zip`: `e0ed9759e2d5245c0cbd9176f3bf471651ccb2d7a7589454a438e5a4b797afd5`
**SHA-256** — `CEOCompany.exe`: `cc1b6e1d5be8f6eb9f05f9beb7f4eb28d9750f4bd444521cce0aca5119e61514`
**SHA-256** — `CEOCompany.pck`: `32d2283fbc787c465a65ebdcb915d65c7f2c4023cd99a850c0cab2616a4ff7d8`

Windows'ta doğrulamak için (PowerShell):
```powershell
Get-FileHash .\CEOCompany_Windows_v0.9.4.zip -Algorithm SHA256
```

## İçerik

- 7 işletme türü, 10 seviye; 12 alt şirket; 6 bölge, 40+ ülke
- 300+ hisse, 1.600 dünya şirketi, 6.000 milyarder (her gün değişen servetler)
- Banka 2.0: kredi notu, kredi ürünleri, vadeli mevduat, faiz tablosu, işlem geçmişi
- Medya Merkezi: 4 TV kanalı formatı (Haber, Borsa, Magazin, Spor), dönen spikerler, röportajlar, "gibberish" sesler
- Yönetim Odası: toplantı, yönetim kurulu, CEO gelen kutusu, rakipler
- Karanlık işler & hapis: vergi kaçırma, rüşvet, içeriden bilgi, dolandırıcılık
- Hedefler, rastgele olaylar, kilometre taşları, danışman "Atlas"
- Türkçe + English (US), 3 tema (Koyu / Açık / Yüksek Kontrast), 10 şirket logosu, genel merkez seçimi
- Giriş: misafir, e-posta + şifre, Google, Discord; online liderlik tablosu, geri bildirim, yönetici paneli

## Kontroller

- `Boşluk`: duraklat / devam
- Üst bardaki `1x` / `2x`: oyun hızı (1 gün = 60 sn; 2x'te 30 sn)
- Tüm işlemler fare ile

## Notlar

- Windows 10/11 (64-bit) gerekir. Kurulum gerekmez. İlk açılışta Windows SmartScreen "bilinmeyen yayıncı" uyarısı gösterebilir (exe henüz dijital imzalı değil): **More info → Run anyway**.
- Kayıtlar: `%APPDATA%\Godot\app_userdata\CEO Company\saves\`
- Otomatik güncelleme altyapısı ayrıca yayında; GitHub Releases yedek indirme kanalıdır. Bu sürümden itibaren oyuncular güncellemeyi oyun içinden alabilir.
- Destek olmak istersen: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company** is a deep, panel-driven business empire simulation. Start with $35,000, grow your company, fight rivals and break into the world's richest. Godot 4.8 · Windows 64-bit · Turkish + English (US) · 3 themes.

**What's new in v0.9.4**

- **Trust & transparency release:** the game's source code is now kept in a private repository (no longer publicly accessible); this repository only hosts documentation, release notes and download packages.
- The in-game Settings screen shows the copyright line and this documentation link.
- Published SHA-256 checksums for every downloadable file and `SHA256SUMS`.
- Privacy & Security summary (above): what the game stores, where, and what it never does.
- Fixed the outdated "auto-saves every 15 days" text — the game has auto-saved every in-game day, on window close and before updates since v0.9.2.

**Earlier releases:** v0.9.3 (fully localized/restyled feedback screen, perfectly centered menu icons, Buy Me a Coffee button), v0.9.2 (My Companies, multi-save slots, resume last company on launch, auto-save), v0.9.1 (board hiring/firing), v0.9.0 (auto-update).

**License:** © 2026 haktzn. All rights reserved. Download packages are for personal use only; copying, modifying, redistributing or commercially using the game or its source code without permission is prohibited. The game is not open source. All company, brand and person names are parody/fictional.

**Run:** unzip and double-click `CEOCompany.exe` (keep `CEOCompany.pck` in the same folder). No installer. Windows 10/11 64-bit. On first launch SmartScreen may warn about an unknown publisher: **More info → Run anyway**.

**Controls:** `Space` pause/resume, `1x / 2x` speed (1 in-game day = 60 s), mouse for everything.
