# CEO Company v0.9.5 — Windows (64-bit)

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, `CEOCompany.exe` dosyasına çift tıkla.

> Bu sürüm **oyunun temposunu ve hissini** değiştiriyor: ilk açılışta adım adım öğretici, her gün 3 görev, duruma göre konuşan danışman, kendiliğinden güncellenen online liderlik, iki kat daha fazla rastgele olay, yumuşatılmış şirket değeri, tam ekran/çözünürlük ve yönetici borsa müdahalesi.

## Bu sürümde neler var?

### 🎓 Öğretici (ilk açılışta otomatik)
- İlk oyunda **12 adımlık interaktif tur** kendiliğinden açılır: panel ve göstergeler, zaman/duraklat/hız, sol menü, ilk işletme, çalışanlar, borsa ve banka, araştırma ve sözleşmeler, yönetim odası, günlük görevler/olaylar/danışman, riskli işler ve medya, kayıt/Şirketlerim/online liderlik.
- Her adım ilgili sekmeyi arka planda açar; "İleri / Geri" (klavyede ← →), "Öğreticiyi Atla" (Esc) ve son adımda "Öğreticiyi Bitir".
- Bir kez bitirince/atlayınca bir daha açılmaz. **Ayarlar → Öğretici → "Öğreticiyi Yeniden Başlat"** ile istediğin an tekrar oynayabilirsin.

### ✅ Günlük Görevler (artık boş boş beklemek yok)
- Panel'de her gün **3 yeni görev**: işletme aç / yükselt, çalışan işe al / eğit, borsada işlem yap, araştırma başlat, sözleşme kabul et, gelen kutusunu yanıtla, kurulda hamle yap, bankada işlem yap, kredi öde…
- Görevler o an yapılabilir olanlardan seçilir; tamamlanınca **nakit ödül** (şirket değerinin %0,3'ü, 200 $ – 250.000 $) tek tıkla alınır.
- "Git →" düğmesi seni ilgili sekmeye götürür; görevler her yeni günde yenilenir.

### 🧠 Danışman Atlas: artık gerçekten akıllı
- Eski sabit sıralama ("para var ama kredi çek" gibi) kaldırıldı. Öneriler **anlık durumuna** göre üretiliyor: kasa, günlük kâr/zarar, kadro verimi, risk, soruşturma, araştırma fırsatı, en kârlı yükseltme, boşta duran nakit, bekleyen sözleşme/gelen kutusu, günün yükselen hissesi, piyasa döngüsü, halka arz, alınabilecek TV, sonraki hedef…
- Panel'de **canlı** olarak ~35 saniyede bir yeni öneriye geçer; **"Başka Öneri"** düğmesiyle hemen yenisini alırsın. Son 3 öneriyi tekrar etmez. Her önerinin yanında **"Git: …"** kısayolu var.

### 🌐 Online Liderlik: elle giriş yok
- Skorun **her oyun günü otomatik** gönderilir (20 saniyede bir sınırla); "Şimdi Güncelle" yalnızca istersen.
- Tabloya **"Günlük"** sütunu eklendi: her oyuncunun son gündeki kâr/zararı (▲ +$12.3K / ▼ -$4.1K) canlı görünür.
- Tablo açıkken 20 saniyede bir kendini yeniler; son güncelleme zamanı görünür.
- Supabase `leaderboard` tablosuna `daily_change` sütunu eklendi (mevcut kayıtlar korunur).

### 📊 Şirket değeri: ani sıçrama düzeltildi
- "Grup Toplamı"nın 100K'dan 800K'ya sıçramasının sebebi, tek günlük kârın 365×2 = 730 katıyla değere eklenmesiydi.
- Artık değer **son 30 günün ortalama günlük kârı × 1,8 yıl** (düzleştirilmiş) + marka primi (nötr 10 marka puandan sonrası) ile hesaplanıyor. Tek günlük bir kazanç artık değeri uçurmuyor; istikrarlı kâr değeri gerçekçi biçimde büyütüyor. Eski kayıtlar otomatik uyumlanır.

### 🖥️ Tam ekran ve çözünürlük
- **Ayarlar → Görüntü ve Ekran:** Pencere / Tam Ekran / Çerçevesiz Tam Ekran + 1280×720, 1440×900, 1600×900, 1920×1080, 2560×1440 çözünürlük seçenekleri. Seçimler `prefs.cfg`'ye kaydedilir.
- **F11** ile anında tam ekran ↔ pencere geçişi.

### 📈 Yönetici Paneli → Borsa Müdahalesi
- Yetkili hesapla (veya PIN ile) **Yönetici Paneli → Borsa** sekmesi: tüm piyasayı +10% / -10% / Ralli +25% / Çöküş -25% şokla ya da listeden tek bir hisseyi +25% / +10% / -10% / -25% oynat (arama kutusuyla hisse bul).
- Değişiklikler fiyatlara, şirket değerlerine ve zenginler sıralamasına anında yansır; işlem güvenlik günlüğüne yazılır.

### 🎲 Rastgele olaylar 3 katına çıktı
- 10 olay → **23 olay**: melek yatırımcı, ödül galası, siber saldırı, ünlü ortaklığı, yeşil dönüşüm hibesi, magazin skandalı, yıldız yöneticiyi çalma, halka arz söylentisi, tedarikçi fırsatı, elektrik kesintisi, personel grevi, sosyal medya akımı + öncekiler.
- Tetikleme sıklığı arttı (en fazla 5 bekleyen kart, 2 günde bir ~%34 şans); cezalar oyuncuyu bir anda batırmayacak şekilde sınırlandı (kasanın en fazla %3'ü + 150 $, yüzdesel cezalarda en fazla %6).

### 🐛 Diğer düzeltmeler
- Otomatik skor gönderimi sırasında art arda istek atılmasını önleyen koruma (ağ hatasında 2 dakika ara).
- Yönetici borsa listesindeki günlük değişim işareti düzeltildi.
- Testler gerçek hesaba/ağa çıkmaz ve oyuncunun verisini her çalıştırmada yedekleyip geri koyar.

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `CEOCompany.exe` | Oyun (Windows 64-bit) |
| `CEOCompany.pck` | Oyun verisi — exe ile aynı klasörde olmalı |
| `README.txt` | Kısa kullanım notları |
| `ONLINE_SETUP.md` | Online altyapı (Supabase) kurulum kılavuzu |

**SHA-256** — `CEOCompany_Windows_v0.9.5.zip`: `cbed4e99d21447663d51450984d53213f9e61aacf81fe13dd4d0eae4da10bcdb`
**SHA-256** — `CEOCompany.exe`: `cb3158d7a79a91e346ef2019e472ff0fc39116eadd26d40c313fcee3641ca5ce`
**SHA-256** — `CEOCompany.pck`: `1ec23a271491a5a8215ecfe4667cb03677f474e75f193af8f0204167e60f46a5`

Windows'ta doğrulamak için (PowerShell):
```powershell
Get-FileHash .\CEOCompany_Windows_v0.9.5.zip -Algorithm SHA256
```

## İçerik

- 7 işletme türü, 10 seviye; 12 alt şirket; 6 bölge, 40+ ülke
- 300+ hisse, 1.600 dünya şirketi, 6.000 milyarder (her gün değişen servetler)
- Banka 2.0: kredi notu, kredi ürünleri, vadeli mevduat, faiz tablosu, işlem geçmişi
- Medya Merkezi: 4 TV kanalı formatı (Haber, Borsa, Magazin, Spor), dönen spikerler, röportajlar, "gibberish" sesler
- Yönetim Odası: toplantı, yönetim kurulu (işe al / görevden al), CEO gelen kutusu, rakipler
- Karanlık işler & hapis: vergi kaçırma, rüşvet, içeriden bilgi, dolandırıcılık
- **Yeni:** 12 adımlık öğretici, günlük 3 görev, dinamik danışman, 23 rastgele olay, otomatik online liderlik + günlük kâr/zarar, tam ekran/çözünürlük, yönetici borsa müdahalesi
- Türkçe + English (US), 3 tema (Koyu / Açık / Yüksek Kontrast), 10 şirket logosu, genel merkez seçimi
- Giriş: misafir, e-posta + şifre, Google, Discord; online liderlik tablosu, geri bildirim, yönetici paneli

## Kontroller

- `Boşluk`: duraklat / devam
- `F11`: tam ekran / pencere
- `← →` / `Esc`: öğreticide geri-ileri / atla
- Üst bardaki `1x` / `2x`: oyun hızı (1 gün = 60 sn; 2x'te 30 sn)
- Tüm işlemler fare ile

## Notlar

- Windows 10/11 (64-bit) gerekir. Kurulum gerekmez. İlk açılışta Windows SmartScreen "bilinmeyen yayıncı" uyarısı gösterebilir: **More info → Run anyway**.
- Kayıtlar: `%APPDATA%\Godot\app_userdata\CEO Company\saves\` — güncellemeler kayıtlara dokunmaz.
- Destek olmak istersen: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company** is a deep, panel-driven business empire simulation. Start with $35,000, grow your company, fight rivals and break into the world's richest. Godot 4.8 · Windows 64-bit · Turkish + English (US) · 3 themes.

**What's new in v0.9.5**

- **Tutorial:** a 12-step interactive tour opens automatically on your first game, follows along in the real UI, can be skipped (Esc) or replayed anytime from Settings → Tutorial.
- **Daily Tasks:** 3 fresh tasks on the Dashboard every day (open/upgrade a business, hire/train, trade, research, contracts, inbox, board, bank, repay…) for a cash reward. No more idling.
- **Smarter Advisor:** context-aware tips generated from your live situation (cash, profit, staffing, risk, research opportunities, best upgrade, idle cash, pending offers, today's top stock, IPO, milestones…). Rotates every ~35 s, "Another Tip" button, never repeats the last three, with a "Go: …" shortcut.
- **Online Leaderboard on autopilot:** your score is submitted automatically every in-game day; the table shows a **Daily** profit/loss column (▲/▼) and refreshes itself every 20 s. Nothing to enter by hand.
- **Company value fixed:** the "Group Total" jump (100K → 800K) came from valuing a single day's profit at 730×. Value now uses the **30-day average daily profit × 1.8 years** plus a brand premium (after neutral brand 10). Old saves migrate automatically.
- **Fullscreen & resolution:** Windowed / Fullscreen / Borderless Fullscreen and 1280×720 up to 2560×1440 in Settings → Display & Screen; F11 toggles fullscreen.
- **Admin → Stock Market Intervention:** shock the whole market (+10%, -10%, +25% rally, -25% crash) or any single stock (+25/+10/-10/-25%), instantly reflected in prices, company values and the rich list.
- **Random events more than doubled:** 10 → 23 events; trigger rate raised (up to 5 pending cards, every 2 days at ~34%); penalties capped so a single event can't bankrupt you.
- Networking guard for auto-submit (no request spam on failure); test suite never touches your real account or data.

**License:** © 2026 haktzn. All rights reserved. Download packages are for personal use only; copying, modifying, redistributing or commercially using the game or its source code without permission is prohibited. All company, brand and person names are parody/fictional.

**Run:** unzip and double-click `CEOCompany.exe` (keep `CEOCompany.pck` in the same folder). No installer. Windows 10/11 64-bit.
