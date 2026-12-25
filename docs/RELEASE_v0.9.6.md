# CEO Company v0.9.6 — Windows (64-bit)

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, `CEOCompany.exe` dosyasına çift tıkla.

> Bu sürüm oyunu **çok daha dolu ve oynanabilir** yapıyor: 24 oyunluk Kumarhane (yönetici oranları ayarlayabiliyor), Klan sistemi, +100 yeni rastgele olay (toplam 122), 30 Başarımlar, günlük giriş ödülü, günlük "Sıcak Fırsatlar", Akıllı Otomasyon ve listeden çıkan "bekleme" sorununu çözen onlarca ufak iyileştirme.

## Bu sürümde neler var?

### 🎰 Kumarhane — 24 oyunluk salon
- Sol menü → **Kumarhane**: kategorilere ayrılmış 24 oyun (Slot, Masa, Kart, Zar, Şans, Arcade, Spor, Izgara):
  - **Slot:** Şans Makinesi 777 (25x'e kadar ikramiye), Plinko, Şans Çarkı, Şans Kutusu
  - **Masa:** Rulet (Kırmızı/Siyah, Tek Sayı 30x, Düzine), Blackjack 21, Bakarat, Zar Çifti
  - **Kart:** Video Poker, Yüksek mi Düşük mü, Kart Savaşı
  - **Zar:** Barbut Büyük/Küçük, Şanslı 7
  - **Şans:** Yazı Tura, Keno (50x'e kadar), Piyango Bileti, Tombala
  - **Spor:** At Yarışı (5 at, 2x–8x), Penaltı, Basketbol Atışı (2'lik/3'lük)
  - **Arcade/Izgara:** Crash (1,5x–5x otomatik çıkış), Altın Madeni
- Her oyunun kendi ekranı: seçim düğmeleri (renk/sayı/at/köşe…), bahis kutusu, %1/%5/%25/%50 hızlı bahis, sonuç kartı (kazandın/kaybettin, görsel sonuç, net kâr/zarar), son 6 oynananın geçmişi.
- Üstte: kasa, **bugünkü kumarhane neti**, oynanan oyun sayısı (kaç kazanç/kaç kayıp), en büyük kazanç ve büyük ikramiye sayacı.
- **Kumarhane bahisleri yatırım akışına (`inv_out`/`inv_in`) yazılır**, kasa anında güncellenir; 20 kattan büyük kazançlar bildirimle duyurulur.
- Yeni günlük görev: "Kumarhanede 1 oyun oyna" ve 4 yeni başarım (ilk oyun, 10 oyun, 100.000 $ kazanç, 20x+ kraliyet kazancı).

### ⚙️ Yönetici → Kumarhane Oranları (her oyun ayrı ayrı)
- **Yönetici Paneli → Kumarhane** sekmesi: 24 oyunun her biri için **kazanma yüzdesi** ±1 / ±5 düğmeleriyle ayarlanır, anında geçerli olur.
- Her satırda **Kazanma Oranı**, **Getiri (RTP = oran × ortalama ödeme)** ve **Ödeme** görünür; üstte ortalama getiri.
- Hızlı ayarlar: **Oyuncu Dostu (×1.2)**, **Ev Avantajı (×0.8)**, **Varsayılana Dön**.
- Seçimli oyunlarda (at yarışı, crash, basketbol) oran seçime göre ölçeklenir: 8x'lik at, 2x'lik attan daha az kazanır.
- Ayar kayıt dosyasında saklanır (`casino_odds`); 0% = asla kazandırmaz, 100% = her zaman kazandırır (test kolaylığı).

### 🛡️ Klan sistemi (Şirket Grubu)
- Sol menü → **Klan**: kendi klanını kur (ad, 2-4 harfli etiket, 10 renkli amblem, slogan) veya listedeki bir klana katıl (8 hazır klan + online'daki gerçek oyuncu klanları).
- Klan seviyesi **tüm üyelere kalıcı gelir primi** verir: her seviye **+%1** (en fazla 10. seviye = +%10). İşletme gelirlerine otomatik uygulanır.
- **Üyelere destek gönder** (günde bir kez, kişi başı): sana marka, klana XP; "Destek gönderildi ✓".
- **Klandan destek iste** (günde 1 kez): seviyeye göre nakit destek + marka.
- **Kasaya bağış** (1.000 / 10.000 / 100.000 $): klana XP kazandırır; kasa klanın prestijidir.
- Üye kartları (lider/üye/sen, katkı çubukları), klan günlüğü (destek mesajları, bağışlar, seviye atlama), seviye atlamada haber + bildirim, lider üye çıkarabilir, iki adımlı "Klandan Ayrıl".
- Klanın online modda **Supabase `clans` tablosuna** yazılır (giriş yapmış oyuncuların klanları herkesin listesinde görünür).

### 🎲 +100 yeni rastgele olay (toplam 122)
- 10 kategoriye ayrılmış 100 yeni olay: ofis & çalışanlar, pazarlama & medya, ürün & teknoloji, yatırım & finans, rakipler, hukuk & düzenleme, insan & kültür, dünya & beklenmedik, kurumsal & prestij, eğlenceli & absürt.
- Her biri TR + EN başlık, açıklama, 2 seçenek ve 2 sonuç metniyle; seçim etkileri (nakit, marka, itibar, risk, kredi notu, yüzdesel nakit) olay kartında önceden gösterilir.
- Olaylar artık daha sık tetiklenir (2 günde bir ~%34, en fazla 5 bekleyen kart) ve cezalar kasanın en fazla %3'ü + 150 $ ile sınırlıdır.
- **Masum oyuncu artık hapse girmez:** rastgele soruşturma yalnızca gerçekten suç işlemiş (`crimes_done > 0`) oyuncuda açılır; risk her gün 0,5 puan kendiliğinden azalır.

### 🏆 Başarımlar (30 hedef)
- Sol menü → **Başarımlar**: ilk işletme, 5/10 işletme, ekip büyüklüğü, 100K → 1M → 100M → 1B değer, borsa işlemleri, araştırmalar, TV, halka arz, alt şirket, şirket satın alma, kredi kapatma, kumarhane (ilk oyun, 10 oyun, büyük kazanç, kraliyet), klan (kur, seviye 3), 10 olay, 10 görev, 7 gün seri, tam kurul, medya gücü, otomasyon…
- Her başarımda ilerleme çubuğu (`1 / 10`), nakit ödülü ve tek tıkla **"Ödülü Al"** (bir kez ödenir). Üstte tamamlanan / alınan / alınabilir sayaçları.

### 🎁 Günlük Giriş Ödülü (seri)
- Panel'de günün ilk açılışında altın çerçeveli kart: **"Günlük Giriş Ödülü — Ödülü Al +$X"**. Üst üste gelen her gün seri büyür (en fazla 10 gün), ödül 400 $ – 50.000 $ arası; kaçırılan gün seriyi sıfırlar.
- Cihaz tarihine göre günde bir kez; "7 gün seri" başarımı da var.

### 🔥 Sıcak Fırsatlar (günlük kampanya)
- Her oyun günü 2 kampanya: örn. "Kahve dükkânı kurulumu −%35" veya "medya fırsatları −%25". Panel'de kart olarak görünür, ilgili kurulum/satın alma fiyatına **otomatik** uygulanır (işletme kurulumu ve varlık fiyatları).

### 🤖 Akıllı Otomasyon (beklemeye son)
- **Ayarlar → Akıllı Otomasyon:** 3 açma/kapama:
  - **Otomatik Mevduat:** gün sonunda 25.000 $ üzerindeki nakdin yarısı vadeli mevduata geçer, faiz işlemeye başlar.
  - **Otomatik Kredi Kapatma:** kasa borcun 1,5 katına ulaşınca kredi gün sonunda kapanır.
  - **Otomatik Eğitim:** günde bir kez en düşük yetenekli çalışan eğitilir.
- Hepsi kapatılabilir; "Açık ✓ / Kapalı" düğmeleri ve açık sayacı (`2 / 3 açık`).

### 🔧 Diğer iyileştirmeler
- Online Liderlik: Supabase bağlantısı yoksa artık 5 adımlık kurulum formu yerine sade bir **"Çevrimdışı mod"** notu görünür (form yalnızca geliştirici içindir; oyuncuyu ürkütmüyordu).
- Tutorial 10. adımda Kumarhane, Klan ve Başarımlar'dan bahsedilir.
- Yeni ikonlar: zar (Kumarhane), kalkan (Klan), kupa (Başarımlar).
- Mevcut kayıtlar otomatik uyumlanır (yeni alanlar varsayılanlarla eklenir; kasa/değer formülü değişmedi).
- Supabase: `clans` tablosu + politikaları oluşturuldu (bkz. `docs/ONLINE_SETUP.md`); `leaderboard` tablosu `daily_change` sütunuyla uyumlu.

## Topluluk geri bildirimlerinden çıkan yenilikler (neden bunlar?)

Tycoon/işletme simülasyonu oyuncularının en sık şikâyetleri forum ve incelemelerde şöyle sıralanıyor: *"geç oyun sıkıcı / tekrara düşüyor"*, *"harcayacak anlamlı bir şey yok"*, *"hedef belirsiz"*, *"beklemekten başka iş yok"*. Bu sürümdeki eklemeler tam olarak bunlara cevap veriyor:

| Oyuncu şikâyeti | Bu sürümdeki çözüm |
|---|---|
| "Sadece bekliyorum, yapacak bir şey yok" | Günlük görevler, 122 olay, Kumarhane, aktif destepler, otomasyon |
| "Geç oyunda harcayacak yer yok" | Kumarhane (24 oyun), Klan kasası bağışları, Sıcak Fırsatlar, 1B $ başarımları |
| "Hedef belirsiz / ilerleme hissi yok" | 30 Başarımlar, günlük giriş serisi, 12 adımlık öğretici, günlük ipuçları |
| "Tekrar tekrar aynı şeyler" | 100 yeni olay, 24 farklı kumarhane oyunu, günlük değişen kampanyalar |
| "Sosyal / topluluk yok" | Klan sistemi (kur, katıl, destekleş, seviye atlat), online liderlik |

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `CEOCompany.exe` | Oyun (Windows 64-bit) |
| `CEOCompany.pck` | Oyun verisi — exe ile aynı klasörde olmalı |
| `README.txt` | Kısa kullanım notları |
| `ONLINE_SETUP.md` | Online altyapı (Supabase) kurulum kılavuzu |

**SHA-256** — `CEOCompany_Windows_v0.9.6.zip`: `7fc67a3f2b2f6a068a7a69cf0cad10014f176e1a314481320b5ea080984d161e`
**SHA-256** — `CEOCompany.exe`: `215bfc156ffcb770a9e12b79c34861efcd5fe30b9279b15219ea7e4b18da5714`
**SHA-256** — `CEOCompany.pck`: `14a92616e7fc42b145b735c30645c38af1fb4996a45d028f7b1e64dd135d8d4d`

Windows'ta doğrulamak için (PowerShell):
```powershell
Get-FileHash .\CEOCompany_Windows_v0.9.6.zip -Algorithm SHA256
```

## Kontroller

- `Boşluk`: duraklat / devam
- `F11`: tam ekran / pencere
- `← →` / `Esc`: öğreticide geri-ileri / atla
- Üst bardaki `1x` / `2x`: oyun hızı (1 gün = 60 sn; 2x'te 30 sn)

## Notlar

- Windows 10/11 (64-bit) gerekir. Kurulum gerekmez.
- Kayıtlar: `%APPDATA%\Godot\app_userdata\CEO Company\saves\` — güncellemeler kayıtlara dokunmaz.
- Kumarhane yalnızca oyun içi paradır; gerçek para ile ilgisi yoktur. Oranlar yönetici tarafından ayarlanır ve oyun içinde gösterilir.
- Destek olmak istersen: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company** is a deep, panel-driven business empire simulation. Start with $35,000, grow your company, fight rivals and break into the world's richest. Godot 4.8 · Windows 64-bit · Turkish + English (US) · 3 themes.

**What's new in v0.9.6**

- **Casino — a hall of 24 games:** Slots 777 (jackpot up to 25x), Plinko, Wheel, Mystery Box, Roulette (red/black, single number 30x, dozen), Blackjack, Baccarat, Dice Doubles, Video Poker, Hi-Lo, War, Craps high/low, Lucky 7, Coin Flip, Keno (up to 50x), Scratch Card, Bingo, Horse Race (5 horses, 2x–8x), Penalty, Basketball (2 or 3 points), Crash (1.5x–5x) and Gold Mine. Every game has its own picks, bet box, quick-bet buttons, result card and recent-play history; top stats show today's casino net, plays, biggest win and jackpots.
- **Admin → Casino Odds:** set the win percentage of each of the 24 games individually (±1/±5), instantly applied; live RTP and payout columns; quick presets Player Friendly (×1.2), House Edge (×0.8), Reset. Choice games scale with your pick. 0% never wins, 100% always wins.
- **Clan system:** found your own clan (name, 2-4 letter tag, 10 colours, slogan) or join one (8 built-in clans + real player clans online). Every clan level gives all members a permanent **+1% revenue bonus** (up to +10%). Send daily support to members (brand + clan XP), ask the clan for daily cash support, donate to the treasury for XP; member cards, clan log, level-ups, leader kick, two-step leave. Clans sync to the Supabase `clans` table when signed in.
- **+100 new random events (122 total)** across 10 categories, each with TR + EN texts, two choices and visible effects. Penalties are capped; random investigations only trigger for players who actually committed crimes and risk decays daily.
- **30 Achievements** with progress bars and one-time cash rewards; **Daily Login Reward** streak card; **Hot Deals** — two rotating daily discounts applied automatically to business setups and asset purchases; **Smart Automation** toggles (auto deposit, auto loan payoff, auto training).
- Online screen now shows a simple "Offline mode" notice instead of the developer Supabase setup form when no connection is configured.
- Existing saves migrate automatically.

**License:** © 2026 haktzn. All rights reserved. Download packages are for personal use only. All company, brand and person names are parody/fictional. Casino money is in-game currency only.
