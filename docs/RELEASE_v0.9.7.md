# CEO Company v0.9.7 — Windows (64-bit)

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, `CEOCompany.exe` dosyasına çift tıkla.

> Bu sürüm **Kumarhane'yi baştan yeniler**: 24 oyunluk eski salon kaldırıldı; yerine animasyonlu, sesli, gerçek rulet masalı **Kumarhane Pro** geldi.

## Bu sürümde neler var?

### 🎰 Kumarhane Pro — animasyonlu salon
Eski 24 oyunluk klasik salon **tamamen kaldırıldı**. Kumarhane sekmesi artık 6 oyunluk, animasyonlu, sesli bir salon:

| Oyun | Öne çıkanlar |
|---|---|
| **Slot 777** | 5 makara × 3 sıra, **20 ödeme çizgisi**, ★ joker, $ dağınık, sırayla duran makaralar, kazanan çizgilerin parlaması, konfeti |
| **Rulet** | **Gerçek Avrupa ruleti** (37 cep, tek sıfır), dönen çark + düşen top, tıklanabilir bahis masası: tek sayı 36x, kırmızı/siyah · tek/çift · 1-18/19-36 2x, düzine/sütun 3x, fiş seçimi, SON FİŞ / TEMİZLE / TEKRAR |
| **Blackjack** | Gerçek kart dağıtma, kapalı kartın çevrilmesi, **KART ÇEK / DUR / İKİ KATI**, krupiye 17'de durur, blackjack 2,5x, beraberlikte iade |
| **Plinko** | 12 sıra çivi, 13 kova (10x … 0), topun çivilere çarpa çarpa düşmesi |
| **Şans Çarkı** | 12 dilimli dönen çark (2x, 3x, 5x, boş) |
| **Yazı Tura** | Havaya atılıp dönen madeni para, yazı/tura seçimi, 1,95x |

- **Ses efektleri:** 21 efektin tamamı oyunun içinde sentezlenir (dosya gerekmez); `assets/casino_sfx/` klasörüne aynı adla `.ogg/.wav/.mp3` koyarsan o dosya çalınır. Sağ üstte **Ses: Açık/Kapalı**.
- **Ortak kasa ve istatistik:** Turlar kasadan düşer, ödüller anında eklenir; bugünkü net, oynanan oyun, en büyük kazanç, büyük ikramiye sayacı, günlük "Kumarhanede 1 oyun oyna" görevi ve başarımlar aynı çalışır.
- Kayıt dosyasına yalnızca yeni bir `casino_pro_history` listesi eklenir; eski kayıtlar sorunsuz açılır.
- TR + EN, üç tema (Koyu / Açık / Yüksek Kontrast).

### ⚙️ Yönetici → Kumarhane (oranlar)
- **Yönetici Paneli → Kumarhane** artık Kumarhane Pro'nun oranlı oyunlarını listeler: **Slot 777 (%28), Blackjack (%46), Plinko (%48), Şans Çarkı (%33), Yazı Tura (%49)** — her biri ±1 / ±5 ile ayrı ayrı ayarlanır, anında geçerli.
- Hızlı ayarlar: Oyuncu Dostu (×1.2), Ev Avantajı (×0.8), Varsayılana Dön. Her satırda kazanma oranı, getiri (RTP) ve ortalama ödeme görünür.
- **0% = asla kazandırmaz, 100% = her tur kazandırır.** Ödeme tabloları sabittir; değişen tek şey kazanma sıklığıdır.
- **Rulet gerçek Avrupa ruletidir** (37 cep, tek sıfır, ev avantajı %2,7) ve yönetici oranından etkilenmez; panelde bu açıkça not edilir.
- Blackjack'te oyuncu gerçek kurallarla oynar (çek/dur/iki katı); eller hedef orana göre dizilir.

### 🧹 Temizlik
- Eski `screen_casino.gd` (24 oyunluk salon) ve `CasinoData.resolve` kaldırıldı; `casino_data.gd` sadeleşti.
- "Klasik salon" düğmesi kaldırıldı; Kumarhane doğrudan Kumarhane Pro'yu açar.
- Mevcut 5 oranın varsayılanları ve `casino_odds` yapısı korundu; eski kayıtlardaki fazladan oran anahtarları zararsız durur.
- Öğretici, kumarhane sayfası açıklamaları ve sürüm notları yeni salona göre güncellendi.

### ✅ Testler
- **Casino Pro testi:** 122/122 OK (slot 20 çizgi/joker/dağınık, rulet 37 cep ve ödemeler, blackjack, plinko, çark, yazı tura, kasa mutabakatı, arayüz akışları, 21 ses).
- **Duman testi:** 354/354 OK (Kumarhane Pro çekirdeği, oranlar, TR/EN metinler).
- Her iki test de gerçek oyuncu kayıtlarına dokunmaz: başta yedekler, sonda geri koyar.

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `CEOCompany.exe` | Oyun (Windows 64-bit) |
| `CEOCompany.pck` | Oyun verisi — exe ile aynı klasörde olmalı |
| `README.txt` | Kısa kullanım notları |
| `ONLINE_SETUP.md` | Online altyapı (Supabase) kurulum kılavuzu |

**SHA-256** — `CEOCompany_Windows_v0.9.7.zip`: `d6e516f1488f1076f38c6b0aa42e7a4d60925904c22124b02c806d6e6c968552`
**SHA-256** — `CEOCompany.exe`: `14faed10dbbe1e3c0a0c8e34b20087995cf8b4d084ba49465d9690fa5379f7d1`
**SHA-256** — `CEOCompany.pck`: `e55ddae70ff3c023785e8c8cf3d57f34ded81a039a4914b5337a711018b75077`

## Kontroller

- `Boşluk`: duraklat / devam · `F11`: tam ekran / pencere · `← →` / `Esc`: öğreticide geri-ileri / atla
- Üst bardaki `1x` / `2x`: oyun hızı (1 gün = 60 sn; 2x'te 30 sn)

## Notlar

- Kumarhane yalnızca oyun içi paradır; gerçek parayla ilgisi yoktur. Oranlar yönetici tarafından ayarlanır ve oyun ekranında gösterilir.
- Rulet gerçek Avrupa ruleti kurallarına göre çalışır. Tüm oyunlarda sonuçlar rastgeledir; kazanma oranı uzun vadeli bir eğilimdir, tek turda garanti değildir.
- Kayıtlar: `%APPDATA%\Godot\app_userdata\CEO Company\saves\` — güncellemeler kayıtlara dokunmaz.
- Destek olmak istersen: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company** is a deep, panel-driven business empire simulation. Start with $35,000, grow your company, fight rivals and break into the world's richest. Godot 4.8 · Windows 64-bit · Turkish + English (US) · 3 themes.

**What's new in v0.9.7**

- **Casino Pro — the animated hall.** The old 24-game classic hall is gone. The Casino tab now opens a six-game, animated, sound-equipped salon:
  - **Slots 777:** 5 reels × 3 rows, 20 paylines, ★ wild, $ scatter, reels stopping one by one, winning lines lighting up, confetti.
  - **European Roulette:** a real 37-pocket single-zero wheel with a spinning wheel and falling ball, clickable betting mat (straight 36x, red/black · odd/even · 1-18/19-36 2x, dozen/column 3x), chip selection, UNDO / CLEAR / REBET.
  - **Blackjack:** real card dealing and hole-card flip, HIT / STAND / DOUBLE, dealer stands on 17, blackjack pays 2.5x, push returns the bet.
  - **Plinko** (12 rows, 13 buckets up to 10x), **Wheel of Fortune** (12 segments: 2x, 3x, 5x, empty) and **Coin Flip** (1.95x).
- **Synthesized sound effects** (all 21 built in; drop `.ogg/.wav/.mp3` files with matching names into `assets/casino_sfx/` to override). Sound on/off button in the hall.
- **Admin → Casino:** tune the win rate of each chance-based game individually — Slots 777 (28), Blackjack (46), Plinko (48), Wheel (33), Coin Flip (49) — with ±1 / ±5 buttons, quick presets (Player Friendly ×1.2, House Edge ×0.8, Reset) and live RTP/payout columns. 0% never wins, 100% always wins. **Roulette is real European roulette** (house edge 2.7%) and is not affected by the odds.
- Shared cash, ledger, casino stats, the daily "play one casino game" task and achievements all work as before. Saves gain a single new `casino_pro_history` list; old saves open without changes.
- Tests: Casino Pro 122/122, smoke 354/354. Both back up and restore real player data.

**License:** © 2026 haktzn. All rights reserved. Download packages are for personal use only. All company, brand and person names are parody/fictional. Casino money is in-game currency only; all outcomes are random and win rates are long-run tendencies, not per-round guarantees.
