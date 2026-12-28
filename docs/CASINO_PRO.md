# Casino Pro — animasyonlu kumarhane modülü (v0.9.7 adayı)

CEO Company'nin **Kumarhane** sekmesini oluşturan animasyonlu, sesli, gerçek rulet masalı salon.
Eski 24 oyunluk klasik salon **kaldırıldı**; kasa, kayıtlar, Yönetici oranları, günlük görevler, başarımlar ve istatistikler aynı şekilde çalışır.

![Slot 777 — kazanç](screens/pro_03_slot_win.png)
![Rulet — sonuç](screens/pro_06_roulette_result.png)

## Ne ekliyor?

| Oyun | Ne var | Oran nereden gelir |
|---|---|---|
| **Slot 777** | 5 makara × 3 sıra, **20 ödeme çizgisi**, ★ joker, $ dağınık, sırayla duran makaralar, kazanan çizgilerin parlaması, altın konfeti | Yönetici → `slot777` (varsayılan %28) |
| **Rulet** | **Avrupa ruleti**, 37 cep (tek sıfır), dönen çark + düşen top, tıklanabilir masa: tek sayı (36x), kırmızı/siyah, tek/çift, 1-18/19-36 (2x), düzine ve sütun (3x), fiş seçimi, SON FİŞ / TEMİZLE / TEKRAR | Gerçek çark (yöneticiden bağımsız) |
| **Blackjack** | Gerçek kartlar, krupiye 17'de durur, KART ÇEK / DUR / İKİ KATI, blackjack 2,5x, beraberlikte iade, kapalı kartın çevrilmesi | Yönetici → `blackjack` (varsayılan %46) |
| **Plinko** | 12 sıra çivi, 13 kova (10x 5x 2x 1,2x 0 …), her çiviye çarpmada ses, kova vurgusu | Yönetici → `plinko` (varsayılan %48) |
| **Şans Çarkı** | 12 dilimli dönen çark; 2x, 3x, 5x ve boş dilimler | Yönetici → `wheel` (varsayılan %33) |
| **Yazı Tura** | Uçuşan, dönen madeni para, tahmin seçimi | Yönetici → `coinflip` (varsayılan %49) |

Ayrıca:

- **Ses efektleri:** 21 efektin tamamı kendi içinde sentezlenir (dosya gerekmez); `assets/casino_sfx/` klasörüne
  aynı adla ses dosyası koyarsan (Mulato paketi gibi) o dosya çalınır. Ayrıntı: `assets/casino_sfx/ORNEK_DOSYA_ADLARI.txt`.
  Ses seviyesi ve açma/kapama oyunun **Ayarlar → Ses** (Voice) ayarlarına uyar; sağ üstte `Ses: Açık/Kapalı` düğmesi var.
- **Eski klasik salon kaldırıldı:** Kumarhane sekmesi artık doğrudan Casino Pro'yu açar; tüm oyunlar (Slot 777, Rulet, Blackjack, Plinko, Şans Çarkı, Yazı Tura) bu salondadır.
- **Ortak kasa ve istatistik:** Casino Pro turları `Game.state["cash"]`, `ledger` (`inv_in`/`inv_out`), `casino`
  istatistikleri (`played/wins/losses/net/day_net/biggest/jackpots`) ve günlük "Kumarhanede 1 oyun oyna" görevi üzerinden işler.
  Kayıt dosyasına yalnızca yeni bir `casino_pro_history` listesi eklenir (eski kayıtlar sorunsuz açılır).
- **TR + EN**, üç tema (Koyu / Açık / Yüksek Kontrast).

## Kurulum (özet)

Kurulum tamamlandı: `scripts/casino_pro/` projeye eklendi ve `scripts/ui/main.gd` içindeki `"casino":` dalı
`CasinoProScreen.casino(self, content)` çağırıyor. `project.godot` değişmedi, autoload eklenmedi.

## Dosya haritası

```
scripts/casino_pro/
  cp_loc.gd                     TR/EN metinleri (Loc.STRINGS'e ilk çağrıda eklenir)
  cp_data.gd                    Oyun tanımları, ödeme tabloları, 20 çizgi, rulet masası, plinko/çark verisi
  cp_core.gd                    Oyun mantığı (saf hesap) + kasa mutabakatı (settle)
  cp_sfx.gd                     Ses çalar + prosedürel sentez (dosya varsa dosyayı çalar)
  cp_ui.gd                      Ortak arayüz parçaları (istatistik kartları, sekmeler, bahis kutusu, sonuç, geçmiş)
  screen_casino_pro.gd          Ana ekran: Slot, Plinko, Çark, Yazı Tura, Blackjack
  screen_casino_pro_roulette.gd Rulet sekmesi: çark + bahis masası
  cp_slot_view.gd               Slot görünümü (çizim + animasyon)
  cp_roulette_view.gd           Rulet çarkı görünümü (çizim + animasyon)
  cp_blackjack_view.gd          Blackjack masası görünümü (kartlar + dağıtma/çevirme animasyonu)
  cp_plinko_view.gd             Plinko görünümü (çiviler, top yolu, kovalar)
  cp_wheel_view.gd              Şans çarkı görünümü
  cp_coin_view.gd               Yazı tura görünümü
tests/
  casino_pro_test.gd / .tscn    Başsız kendi kendini test eden duman testi (122 kontrol)
  casino_pro_testi.bat          Testi çift tıkla çalıştır (Windows)
docs/
  CASINO_PRO.md                 Bu belge
  screens/pro_*.png             Ekran görüntüleri
assets/casino_sfx/
  ORNEK_DOSYA_ADLARI.txt        Hangi ses dosyası hangi ada konur
```

Tüm görünümler **vektörel çizilir** (`_draw`), resim dosyası gerekmez. Prosedürel sesler `Voice.gd` ile aynı teknikle (PCM 16-bit) üretilir.

## Oyun kuralları ve matematik

### Kazanma şansı (yönetici oranı)

Oranlı oyunlarda (Slot, Plinko, Çark, Yazı Tura, Blackjack) kazanma sıklığı doğrudan
**Yönetici Paneli → Kumarhane → oyunun "Kazanma Oranı"** değeridir (0–100). Oran, kayıt dosyasındaki `casino_odds`
tablosundan `odds_id` ile okunur (`slot777`, `plinko`, `wheel`, `coinflip`, `blackjack`); yönetici panelinde yapılan her değişiklik
Casino Pro'da anında geçerlidir. Çarpanlar/ödeme tabloları **sabittir**, değişen tek şey kazanma sıklığıdır.

- **0%** → hiç kazandırmaz (slot/plinko/çark boş sonuç, yazı tura yanlış yüz, blackjack 12–16 el ve batar).
- **100%** → her tur kazandırır (blackjack'te %4,4 doğal blackjack 2,5x, gerisi 2x).
- Yüzde, *tur başına net kazanç* olasılığıdır: yazı turada yanlış tahmin edince 0 döner, plinko/çarkta yine de
  en az 1,2x ödeyen kova/dilim gelir (o yüzden yüksek oranda slot/plinko/çark oyuncuya çok cömerttir; oranı
  varsayılan civarında tutmak dengelidir).

### Ödeme tabloları (brüt getiri: bahis × çarpan; net = getiri − bahis)

| Oyun | Kural | Çarpan | Ortalama getiri (kazanınca) |
|---|---|---|---|
| **Slot 777** | 3'lü / 4'lü / 5'li aynı çizgi | 7: 1,5x / 4x / 12x · BAR: 1,2x / 2,5x / 6x · ★: 2x / 8x / 25x · ♦ ♣ ♥: 1,2x / 2x / 4x | 3,34x |
| | $ dağınık (herhangi yerde) | 3 → 2x · 4 → 6x · 5 → 20x | |
| | ★ joker: $ hariç her simgenin yerine geçer; çizgi ödemeleri toplanır, toplam **25x ile sınırlı** | | |
| **Plinko** | 13 kova | 10x · 5x · 2x · 1,2x · 0 · 0 · 0 · 0 · 0 · 1,2x · 2x · 5x · 10x (kazanınca: %70 → 1,2x, %20 → 2x, %8 → 5x, %2 → 10x) | 1,846x |
| **Şans Çarkı** | 12 dilim | 2x ×3 dilim · 3x ×2 · 5x ×1 · boş ×6 (kazanınca: %60 → 2x, %22 → 3x, %18 → 5x) | 2,76x |
| **Yazı Tura** | Doğru yüz | 1,95x | 1,95x |
| **Blackjack** | Galibiyet 2x · Blackjack 2,5x · Beraberlik 1x (iade) · İki katı (double) bahsi ikiye katlar | | %4,4 doğal 2,5x + gerisi 2x |
| **Rulet** | Tek sayı 36x · Kırmızı/Siyah, Tek/Çift, 1-18/19-36 2x · Düzine/Sütun 3x · 0 gelirse bahis gider | | Gerçek Avrupa ruleti (%97,3) |

Varsayılan oranlarla **beklenen getiri (RTP) = kazanma oranı × ortalama ödeme** (yönetici panelindeki "Getiri" sütunu
ve Casino Pro'daki "Ortalama getiri ~%X" rozeti bu değerdir). Slot: %28 × 3,34 ≈ %93,5 · Plinko: %48 × 1,846 ≈ %88,6 ·
Çark: %33 × 2,76 ≈ %91 · Yazı Tura: %49 × 1,95 ≈ %95,5.

Teknik not: plinko/çark/slot "kazanınca düşük çarpan" ağırlıkları bilerek seçildi ki ortalama ödeme, yönetici
panelindeki getiri hesabının kullandığı `AVG_PAYOUT` değerlerine (slot 3,3 · plinko 1,875 · wheel 2,8) yakın olsun ve
panelde gösterilen RTP oyuncuya gerçeği söylesin.

### Blackjack nasıl "dizilir"?

Blackjack bir şans oyunu olarak hedef orana göre dağıtılır, ama **oyuncu gerçek kurallarla oynar**:

1. `bj_deal` zarı atar: doğal blackjack (%4,4), galibiyet, beraberlik (%6) ya da kayıp.
2. Hedefe göre eller kurulur: galibiyette oyuncu 18–20 alır, krupiye daha düşük kalır; kayıpta oyuncu 12–16 alır,
   krupiye 18–20 yapar. Çekilecek kartlar ("deste") baştan belli bir sırayla hazırlanır:
   galibiyette **ilk çekilen kart güvenli** (toplam 21'i aşmaz), ikinci kart batırır; kayıpta kart 10'dur.
3. Oyuncu **DUR** derse hedef sonuç uygulanır; **KART ÇEK** derse kurallı sonuç geçerlidir
   (galibiyette 1. kart sonrası durursan yine kazanırsın, 2. kartta batarsın; kayıpta ilk kartta batarsın).
4. **İKİ KATI** yalnızca ilk iki kartla ve kasadaki para yetiyorsa yapılabilir; bahsi ikiye katlar, bir kart çeker
   (kazanırsa 4x, blackjack'te 5x, kayıpta 2 kat kayıp).

## Teknik kararlar (ve nedenleri)

1. **Tek satır bağlantı + klasik salonun kaldırılması (v0.9.7).** `scripts/ui/main.gd` içindeki `"casino":` dalı
   `CasinoProScreen.casino(self, content)` çağırır. Eski `scripts/ui/screen_casino.gd` ve 24 oyunluk `CasinoData.resolve`
   kaldırıldı; `scripts/data/casino_data.gd` yalnızca 5 oranlı oyunun kayıt tablosu (`GAMES`) olarak sadeleştirildi.
2. **Autoload eklenmedi.** `project.godot` değişmez. Ses çalar ilk çağrıda sahne ağacına `CasinoProSfx` düğümü ekler.
3. **Metinler `Loc.STRINGS`'e çalışma anında eklenir** (`cp_loc.gd → ensure()`). `loc.gd` dosyasına 130+ satır
   yazmak gerekmez; mevcut anahtarların üzerine yazılmaz. TR ve EN birlikte.
4. **`settle()` neden `Game._emit()` çağırmıyor?** `Game.state_changed` bağlı olduğu için `_emit()` tüm ekranı yeniden
   kurar (`main._rebuild_all()`), bu da animasyon oynayan görünümü hemen siler. Bu yüzden bahis/ödül tur başında
   doğrudan `Game.state`/ledger/istatistiklere işlenir, ekran yalnızca **animasyon bitince** `_rebuild_all()` ile tazelenir.
   Animasyon sırasında başka düğmeler devre dışıdır (`cp_anim` dolu iken), çift tıklama para kaybettirmez.
   `settle()` `settled` bayrağı taşır; aynı tur iki kez faturalanmaz.
5. **Rulet gerçek.** Rulet, yönetici oranına bağlı değildir (`real: true`); 37 cebin her biri eşit olasılıkla gelir,
   ödemeler gerçektir (ev avantajı %2,7). Yönetici ruleti etkilemek isterse ileride `cp_core.roulette_spin` içine bir
   ağırlık eklenebilir; şu an bilinçli olarak "Gerçek kurallar" rozetiyle sunulur.
6. **Çark/rulet açı hesabı.** Rulet cebi `i` için açı = `rot + i·SEG − 90°`; gösterge −90°'de (tepede). Hedef cebin
   tepeye gelmesi için `rot + i·SEG ≡ 0 (mod 360°)` → son açı `−i·SEG` (+ tam turlar). Çarkta dilim merkezi
   `rot + (i+0,5)·seg − 90°` → `rot = −(i+0,5)·seg`. Testte rulet sonucu gerçekten çarkın gösterdiği ceple eşleşiyor.
7. **Görünümler `_draw` ile çizilir, `_process` ile ilerler.** Tema renkleri `main.p()` paletinden `pal` sözlüğüyle
   geçirilir; Açık/Koyu/Yüksek Kontrast temalarında yeniden kurulunca doğru renklerle çizilir. `mouse_filter = IGNORE`
   oldukları için fare olayı yutup düğmeleri engellemezler.
8. **Animasyon olayları `call_deferred` ile yayılır.** `anim_finished` sinyali `_rebuild_all` içinde görünümü
   silerken yayılmaz; bir sonraki karede tetiklenir.
9. **Ses:** Önce `Voice.is_channel_on("ui")` ve `Voice.volume` kontrol edilir (Ayarlar → Ses ile uyum). Ses seviyesi
   `Voice._db_for(volume) + 9 dB + gain`. 12 `AudioStreamPlayer` döngüsel kullanılır (aynı anda çok tık sesi için).
10. **Kayıt uyumu:** Yeni tek alan `casino_pro_history` (en son 24 tur: oyun, bahis, ödül, net, görsel). Kayıt
    formatı/sürümü değişmedi; `load_game` eski kayıtlarda bu alanı yok saysa da `settle` ilk turda oluşturur.
    Genel `casino.history` listesi de (son 12 tur) geriye dönük uyumluluk için güncellenir.
11. **Test kancaları:** `Core.set_seed(n)` sabit tohum; `Core.slot_spin(bet, chance)` gibi oran parametreli fonksiyonlar
    testte %0/%100/%28 gibi değerlerle doğrudan çağrılabilir. `tests/casino_pro_test.gd` gerçek ekran düğmelerine basar
    (`pressed.emit()`), animasyonun bitmesini bekler, kasayı karşılaştırır.

## Testler

`tests/casino_pro_testi.bat` (veya `godot --headless --path . res://tests/casino_pro_test.tscn`) — 122 kontrol, ~65 sn:

- **Slot:** jokerli çizgi, 25x tavan, 3 dağınık $, kaybeden ızgarada sıfır ödeme, 20.000 turluk kazanınca ortalama ödeme
  (3,337x), %100'de hep kazanma, %0'da hiç kazanmama, %28 oranın tutması.
- **Plinko:** yolun her zaman hedef kovaya çıkması, ortalama 1,846x, %0'da hep orta kovalar.
- **Çark:** yalnızca dolu dilimler, ortalama 2,761x, %0'da hep boş dilim.
- **Yazı Tura:** doğru tahmin 1,95x, yanlış 0.
- **Rulet:** 37 cep / 18 kırmızı, 17 gelince 100 → 3600, kırmızı+düzine ödemeleri, 4000 çevrimde 37 cebin tamamı,
  37.000 çevrimde tek sayı RTP ≈ %96,8 (teorik %97,3).
- **Blackjack:** %100'de hep kazanma (blackjack 2,5x, normal 2x), %0'da 12–16 el ve batma, güvenli ilk kart / batıran
  ikinci kart, iki katı 400 ödeme, beraberlikte iade.
- **Kasa:** net kadar değişim, sayaçlar, geçmiş, çift faturalama yok.
- **Arayüz:** her sekme düğmesi, her oyunda gerçek akış (düğmeye bas → animasyon → sonuç şeridi → kasa), rulet masa
  tıklamaları/TEKRAR/SON FİŞ/TEMİZLİ, blackjack 3 el (DUR/KART ÇEK/İKİ KATI), klasik salon düğmesinin olmadığı, 3 tema, EN/TR,
  21 ses efektinin sentezi.

## Ekran görüntüleri

| | |
|---|---|
| ![](screens/pro_01_slot_idle.png) | ![](screens/pro_02_slot_spin.png) |
| ![](screens/pro_03_slot_win.png) | ![](screens/pro_04_roulette_bets.png) |
| ![](screens/pro_05_roulette_spin.png) | ![](screens/pro_06_roulette_result.png) |
| ![](screens/pro_07_blackjack_turn.png) | ![](screens/pro_08_blackjack_result.png) |
| ![](screens/pro_09_plinko_drop.png) | ![](screens/pro_10_plinko_result.png) |
| ![](screens/pro_11_wheel_spin.png) | ![](screens/pro_12_wheel_result.png) |
| ![](screens/pro_13_coin_flip.png) | ![](screens/pro_14_coin_result.png) |
| ![](screens/pro_15_light_slot.png) | ![](screens/pro_16_light_roulette.png) |
| ![](screens/pro_17_contrast_roulette.png) | |

## Bilinen sınırlar / sonraki adımlar

- Kumarhane oranı `Game.state` içinde (kayıt dosyasında) tutulur; yani her şirket kaydının kendi oranları vardır.
- Rulet yönetici oranına bağlı değil; bilinçli tercih. İstenirse `roulette_spin` içinde cep seçimi ağırlıklandırılabilir.
- Mulato ses paketinden dosyalar klasöre konursa isimlendirme `ORNEK_DOSYA_ADLARI.txt`'deki gibi olmalı; dosya adı
  eşleşmezse sentez çalar (sessiz kalmaz).
- Slot'ta "ücretsiz çevirme / bonus turu" veya rulette "split / bahis çiftleme" gibi ileri varyantlar yok.
- Blackjack'te kart sayma/sigorta/bölme (split) yok; tek el, tek krupiye.
- Gelecek fikirler: slot bonus turu (dağınık 3+ → 5 ücretsiz çevirme), rulet istatistik paneli (sıcak/soğuk sayılar),
  blackjack "sigorta", turnuva/lig (haftalık en büyük kazanç).

## Sürüm notları

Ayrıntılı v0.9.7 sürüm notu: `docs/RELEASE_v0.9.7.md` (TR + EN).
