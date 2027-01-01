# CEO Company

**CEO Company**, gerçek hayattaki gibi bir iş imparatorluğu kurduğun, panel ağırlıklı, derin bir yönetim simülasyonudur.
35.000 $ tohum sermayesiyle başla; şirketini büyüt, rakiplerle yarış ve dünyanın en zenginleri arasına adını yazdır.

Godot **4.8** · **Windows + Linux** (64-bit) · **Türkçe + English (US)** · 4 tema (Karanlık / Aydınlık / Yılbaşı / Yüksek Kontrast)

[![İndir — Windows](https://img.shields.io/badge/İndir-v1.5.4_Windows-22c55e?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/haktzn/ceo-company/releases/latest)
[![İndir — Linux](https://img.shields.io/badge/İndir-v1.5.4_Linux-c790de?style=for-the-badge&logo=linux&logoColor=white)](https://github.com/haktzn/ceo-company/releases/latest)
[![Bağış](https://img.shields.io/badge/%E2%98%95_Bize_bir_kahve_%C4%B1smarla-fbbf24?style=for-the-badge&logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/ceocompany)

![Ana ekran](docs/screens/01_start.png)

## İndir & Oyna

Her sürüm **Windows ve Linux** için birlikte yayımlanır: [**Son sürümü indir**](https://github.com/haktzn/ceo-company/releases/latest)

### 🪟 Windows 10/11 (64-bit)

1. `CEOCompany_Windows_v1.5.4.zip` dosyasını indir ve bir klasöre çıkar.
2. `CEOCompany.exe` dosyasına çift tıkla. Kurulum gerekmez. (`CEOCompany.pck` dosyası exe ile aynı klasörde kalmalı.)
3. İlk açılışta Windows SmartScreen "bilinmeyen yayıncı" uyarısı gösterebilir (exe henüz dijital imzalı değil): **More info → Run anyway**.

- Oyun açılışta yeni sürüm olup olmadığını kendisi denetler ve güncellemeyi oyun içinden alır; güncellemeler **kayıtlarına dokunmaz**.

### 🐧 Linux (x86_64)

1. `CEOCompany_Linux_v1.5.4.zip` dosyasını indir ve bir klasöre çıkar.
2. Terminalde o klasöre gir ve çalıştırma iznini ver:
   ```bash
   chmod +x CEOCompany.x86_64
   ./CEOCompany.x86_64
   ```
   ya da kısayol: `sh run.sh`
3. Gerekli: 64-bit Linux (glibc 2.31+; Ubuntu 20.04 / Debian 11 / Fedora 33 ve sonrası), OpenGL 3.3 uyumlu ekran kartı (veya Vulkan), ses için PulseAudio / PipeWire. X11 ve Wayland (XWayland üzerinden) çalışır.
4. Kayıtlar: `~/.local/share/godot/app_userdata/CEO Company/` — Windows'taki kayıtlar cihaza bağlı olduğundan taşınmaz (güvenlik özelliği); giriş ve online özellikler aynen çalışır.
5. Linux'ta oyun içi otomatik güncelleyici yoktur: yeni sürümde yeni Linux zip'ini indirip aynı klasöre çıkar; kayıtların korunur.

### Dosya bütünlüğü

- `SHA256SUMS_v1.5.1.txt` dosyasındaki özeti kendi dosyanla karşılaştır: Windows'ta `Get-FileHash .\CEOCompany_Windows_v1.5.4.zip -Algorithm SHA256`, Linux'ta `sha256sum CEOCompany_Linux_v1.5.4.zip`.
- `CEOCompany.pck` Windows ve Linux paketlerinde birebir aynıdır (aynı derleme).

### Kontroller

| Tuş / Düğme | İşlev |
|---|---|
| `Boşluk` | Duraklat / devam et |
| Üst bardaki `1x` / `2x` | Oyun hızı (1 gün = 60 sn; 2x'te 30 sn) |
| `Fare` | Tüm işlemler |
| `Ctrl+B` | Sol menüyü daralt / genişlet (ikon modu) |
| `Ctrl+K` | Sayfa ara (↑ ↓ gez · Enter aç · Esc kapat) |
| `F1` | Kısayol yardımı |

## Öne Çıkanlar

- **Topluluk & Düzeltmeler (v1.4.0):** "Sesi Dene" tek seferlik çalar (sonsuz döngü yok) · borsa grafiğine **6 Saat / 24 Saat / 1 Gün** eklendi ve **3 / 6 / 12 Ay** düğmeleri çalışıyor · menüde/düğmede sayfa **en yukarı fırlamıyor** · **misafir oyuncu Online Liderlik'te** herkesle aynı tabloda · **hapishanede zaman akıyor**, ceza oyun günü işliyor, **Geri Bildirim** hapishanede açılıyor, mahkûmiyet ihtimalinin dökümü gösteriliyor · yöneticinin **borsa ve kumarhane** değişiklikleri **tüm oyunculara** yayılıyor · **sesli arama**: Sohbet'te arkadaşını 📞 Ara → kabul edince canlı konuşma (mikrofonu kapat/aç, kapat) · **online klan üyeleri** Klan ekranında görünüp günlük **destek** gönderilebiliyor · Yönetici Paneli'nde oynayan herkes (kayıtlı + misafir) ve zenginleşmiş olay kayıtları.
- **Misafir hesabı & tam online erişim (v1.3.0):** Misafir olarak başlasan bile internete bağlıysan online dünyanın **tamamına** erişirsin: global liderlik tablolarında herkesi görür, kendi sıralamanı karşılaştırırsın; kayıtlı oyuncuların profillerini ve şirketlerini görürsün; global sohbete, grup/klan/şirket kanallarına katılır, arkadaşlık isteği gönderip direkt mesaj atarsın; klanlara, etkinliklere ve pazar yerine katılırsın. Misafirler `Misafir ETİKET` benzersiz geçici kimliğiyle diğer oyunculara görünür ve kayıtlı oyuncularla aynı topluluktadır — ayrımı kayıt değil yalnızca **internet bağlantısı** belirler. **Hesabı kaydet** ile e-posta + şifre belirlersin: online cüzdanın, şirketlerin, klanın, ilanların ve bu cihazdaki şirket kayıtların korunur, sonra her cihazdan giriş yapabilirsin. (Canlı sesli odalar yoktur; sesli mesaj Sohbet'te.)
- **Online Ekosistem — ÇOK OYUNCULU (v1.2.0):** Sol menüde yeni **ÇOK OYUNCULU** kategorisi: **Pazar Yeri** (ürün ve hisse ilanları, emanet, %5 komisyon, teklifler, 1–5 yıldız, online mağaza), **Ortak Şirketler** (hisse devri, roller, hisse ağırlıklı oylamalar: büyüme / işe alım / temettü / geri alım / prim), **Yatırımlar** (yatırım teklifi + karşı teklif), **Online Klanlar** (kasa, ortak hedefler, klan kanalı, sıralama), **Online Etkinlikler** (katıl, puan topla, ödül al), **Kanal Sohbeti** (6 bölgesel + grup + klan + şirket kanalı; engelle & şikâyet), **Online Sosyal** (gönderi, beğeni, yorum, takip), **Liderlik Tabloları** (7 kategori × 4 dönem) ve **Profilim** (gizlilik anahtarları + online cüzdan; günlük en fazla 50.000 $ yatırım). Sunucu tarafı doğrulama (Supabase RPC + RLS) — çevrimdışı kayıt sunucuya yüklenmez. **Not:** canlı sesli odalar yoktur (sesli mesaj Sohbet'te); kanallar 3 saniyelik tarama ile yenilenir.
- **İmparatorluk Güncellemesi (v1.1.0):** **Medya İmparatorluğu** (3 medya markası, 4 program, medya çalışanları, izleyici kitlesi, yayın/reklam anlaşmaları; sosyal medya şöhretiyle karşılıklı sinerji) · **Ekip derinliği** (deneyim, sadakat, memnuniyet, performans, mentorluk, zam) · **Yönetim kurulu karakterleri ve oylamalı öneriler** · **M&A** (borç/gelir/çalışan/pazar payı/marka/sinerji durum tespiti + entegrasyon) · **Yaşayan dünya** (sektör döngüleri, iflaslar, yeni şirketler, USD/TRY–EUR/USD, merkez bankası faiz kararları) · **Sosyal medya kriz yönetimi** (özür / görmezden gel / hukuk) ve **içerik ekibi**. Eski kayıtlar otomatik uyumlanır.
- **SOCIAL — kendi internet kariyerini kur (v1.0.0):** Sol menüde yeni **SOSYAL** kategorisi: **Instory** (fotoğraf & yaşam), **ViewTube** (video, abone, reklam geliri), **TikWave** (kısa video, viral şansı), **Creator Studio** (platform → konu → ekipman → küçük resim → saat → kalite → başlık → reklam bütçesi → yayınla), **Fenomen Merkezi** (9 seviye: Tanınmayan → Global İkon, 20 rakip fenomenle sıralama), **Reklam & Sponsorluk** (marka teklifleri: peşin + günlük ödeme, kabul/red), **İş Birlikleri**, **Takipçi İstatistikleri** (grafikler) ve **Gündem** (viral içerikler, trendler, marka kampanyaları).
- **Kişisel Yaşam (v1.0.0):** Şirket parası ayrı, CEO maaşın ayrı: **gayrimenkul** (7 tür, kira geliri + değer artışı), **otomobiller** (5), **seyahatler** (8), **etkinlikler** (8; yeni çevre, itibar, mutluluk, şöhret).
- **Ekonomi & Enflasyon (v1.0.0):** TÜFE / ÜFE endeksleri, aylık enflasyon, kahve işletmesinin girdi maliyeti ve satış etkisi, 42 ülkenin **gerçekçi politika faizleri** (Türkiye ~%50, ABD ~%4,5, AB ~%2,5, Japonya ~%0,5…).
- **Borsa 2.0 (v1.0.0):** **3 / 6 / 12 aylık** zoom yapılabilir etkileşimli grafikler (üzerine gelince değer), **filtreler** (yükselen/düşen/fiyat aralığı/sahip olduklarım/sabitlenenler), **temettü verimi**, **hisse sabitleme (★)**, portföy şeridi ve **Kendi Borsamız** (bağlı şirketlerini listele, komisyon kazan).
- **Haber Ağı, İhaleler, Telefon (v1.0.0):** Herkese açık haber kanalı (dünya + gerçek oyuncu haberleri), **Kamu İhaleleri** (teklif ver, en düşük kazanır), **CEO Phone** (Social, Mesajlar, Kişiler, Banka, E-posta, Takvim, Haberler, Harita, Şirketim, Bildirimler), **gerçek kıta sınırlarıyla dünya haritası**.
- **Şirket yönetimi (v1.0.0):** Panelde **kâr marjı, defter değeri, piyasa değeri, itibar, marka, risk, pazar payı** ve açıklama kutusu; 5 tür sözleşme (küçük/orta/büyük/mega/acil) ve 4 aktif sözleşme; 12 yeni gelen kutusu mektubu; işletmeye **isim ve ilçe**; botlar açtığın klana katılmaz.
- **Masaüstü deneyimi (v1.0.0):** Sinematik gece şehri ana menüsü (Yeni Oyun / Devam Et / Kayıtlar / Ayarlar / İstatistikler / Başarımlar / Hakkında / Çıkış), kısayollar (`F1`, `Alt+1…9`, `Ctrl+S`, `P`, `Boşluk`, `F11`), sekme kaydırma hafızası, gerçek vurgulu öğretici, prosedürel müzik, bot sesi anahtarı, 15 saniyede otomatik kayıt + `.bak` kurtarma.
- **Sohbet — Discord tarzı (v0.9.8):** Sol menü → **Sohbet**. Üç sütunlu salon: **Genel Sohbet** (girişli herkesin yazdığı ortak kanal), **Direkt Mesajlar** ve **Arkadaşlar** paneli. Etiketinle (`#XXXXXX`) arkadaş ekle, ad veya etiketle oyuncu ara, gelen istekleri kabul et/reddet. Arkadaşlarınla özel DM'de yazış; **mikrofona basıp konuşarak sesli mesaj** gönder (en fazla 12 sn), karşı taraf "Oynat" ile dinlesin. Okunmamış DM ve istek rozetleri kenar çubuğunda görünür. Google / Discord / e-posta hesabı gerekir (misafir ve yerel hesap kapı ekranı görür); DM'ler ve arkadaşlıklar sunucuda Row Level Security ile korunur.
- **Kumarhane Pro (v0.9.7):** Animasyonlu salon — 5 makaralı 20 çizgili Slot 777 (joker + dağınık), gerçek Avrupa ruleti çarkı ve tıklanabilir bahis masası, karta dokunmalı Blackjack (çek/dur/iki katı), Plinko, Şans Çarkı ve Yazı Tura. Prosedürel ses efektleri, üç tema, TR/EN. Kazanma oranları Yönetici Paneli'nden oyun oyun ayarlanır; rulet gerçek kurallarla çalışır.
- **Klan (v0.9.6):** Kendi klanını kur ya da katıl; üyelere günlük destek gönder, klandan destek iste, kasaya bağış yap; her klan seviyesi +%1 kalıcı gelir primi.
- **122 rastgele olay, 30 Başarım, günlük giriş serisi, Sıcak Fırsatlar ve Akıllı Otomasyon (v0.9.6).**
- **Öğretici:** İlk açılışta 12 adımlık interaktif tur — her adım ilgili sekmeyi açar, atlanabilir, Ayarlar'dan istediğin an tekrar başlatılır.
- **Günlük Görevler:** Panel'de her gün 3 yeni görev (işletme aç/yükselt, işe al/eğit, borsa, araştırma, sözleşme, banka…) → nakit ödül. Boş boş beklemek yok.
- **Danışman Atlas:** Durumuna göre değişen, kendini yenileyen öneriler; "Başka Öneri" düğmesi ve ilgili sekmeye "Git" kısayolu.
- **Online Liderlik:** Skor her oyun günü otomatik gönderilir; tabloda günlük kâr/zarar sütunu (▲/▼) ve kendini yenileme. Elle giriş yok.
- **Tam ekran ve çözünürlük:** Pencere / Tam Ekran / Çerçevesiz + 1280×720 – 2560×1440; F11 ile hızlı geçiş.
- **122 rastgele olay** (melek yatırımcı, siber saldırı, grev, magazin skandalı, halka arz söylentisi…) ve düzleştirilmiş şirket değeri.
- **Şirketlerim:** Her şirket ayrı kaydedilir. Tek tıkla şirkete dön, yeni şirket kur (mevcutlar silinmez), silmek istersen iki adımlı onay. Oturum açık kaldığı sürece oyunu kapatıp açtığında en son oynadığın şirkete doğrudan devam edersin.
- **İşletmeler & Alt Şirketler:** 7 işletme türü, 10 seviye; 1M $ değere ulaşınca en fazla 12 alt şirket kur, büyüt veya sat.
- **Dünya haritası:** 6 bölge, 40+ ülke — her ülkenin vergisi, faizi, maliyeti ve geliri farklı.
- **Borsa:** 300+ hisse, 30 günlük grafik, al/sat, pozisyon takibi.
- **Banka 2.0:** Kredi notu göstergesi, kredi ürünleri, vadeli mevduat, faiz tablosu, işlem geçmişi.
- **Dünyanın Zenginleri:** 6.000 milyarder; her gün değişen servetler ve sıralama.
- **Dünya Şirketleri:** 1.600 şirket, rakiplerin hamleleri, halka arz.
- **Medya Merkezi:** TV kanalı satın al; 4 yayın formatı (Haber, Borsa, Magazin, Spor), dönen spikerler, röportajlar, canlı altyazı ve "gibberish" sesler.
- **Yönetim Odası:** Toplantı odası, yönetim kurulu (üye işe al / görevden al), CEO gelen kutusu, rakipler.
- **Çalışanlar & Araştırma & Sözleşmeler:** Aday havuzu, işe alım, eğitim, moral ve kadro verimliliği; Ar-Ge ağacı; teklifler.
- **Karanlık İşler & Hapis:** Vergi kaçırma, rüşvet, içeriden bilgi, dolandırıcılık; risk, soruşturma, dava, hapis ve sınırlı müdahale.
- **Hedefler, rastgele olaylar, kilometre taşları** ve danışman karakter "Atlas".
- **Hesaplar:** Misafir olarak hemen oyna; ya da e-posta + şifre, **Google** veya **Discord** ile giriş yap. Online **liderlik tablosu** ve **geri bildirim** ekranı (TR/EN).
- **Güvenlik:** Kayıt dosyaları cihaza ve hesaba bağlı HMAC imzasıyla şifrelenir; kopyalanan veya değiştirilen kayıtlar açılmaz.
- **Tam Türkçe + English (US)** arayüz, Karanlık / Aydınlık / Yılbaşı / Yüksek Kontrast temalar, 10 şirket logosu, genel merkez seçimi.
- **Hata düzeltmeleri & optimizasyon (v1.5.4):** katlanmış kategorideki menü satırı hatası, Sohbet'in gereksiz yeniden kurulması ve kayıt özeti uyuşmazlığı düzeltildi; Yılbaşı teması masaüstü teması kadar hafif (FPS aynı); Ekip sayfası sayfalı (~230→~90 ms); menü işlemleri ve 130+ sayfa içi tıklama hızlandı. Ayrıntı: `docs/RELEASE_v1.5.4.md`.
- **Performans düzeltmeleri (v1.5.3):** tıklamalarda kabuk yeniden kurulmuyor, ekran titremesi giderildi, otomatik kayıt artık oyunu dondurmuyor (Şirketlerim ~276→7 ms, ortalama sekme ~100→25 ms, kayıt takılması ~280→23 ms). Ayrıntı: `docs/RELEASE_v1.5.3.md`.
- **Metin düzeltmeleri (v1.5.2):** Sohbet'te son görülme (`chat_min_ago` yerine '5 dk önce'), Sözleşmeler başlığı, İhale kuralı (20%) ve Gündem fenomen haberi düzeltildi; metin biçimlendirme artık güvenli. Ayrıntı: `docs/RELEASE_v1.5.2.md`.
- **Online bağlantı düzeltmesi (v1.5.1):** Oyunu açtığında oturum belirtecinin süresi dolmuşsa Online Dünya, Pazar Yeri, Klanlar, Liderlik, Online Sosyal ve Sohbet "Online dünyaya bağlanılıyor" ekranında takılı kalıyordu; artık belirteç sessizce yenilenir ve bağlantı kendiliğinden kurulur (401 sonrası otomatik yeniden deneme, aynı anda tek yenileme isteği, oturum tamamen düşmüşse "Giriş gerekli" kapısı). Sunucu/veri değişikliği yok. Ayrıntı: `docs/RELEASE_v1.5.1.md`.
- **Arayüz & Tasarım Yenileme (v1.5.0):** modern kartlar, derin gölgeler, cam yüzeyler; **Karanlık** (antrasit + neon yeşil), **Aydınlık** (beyaz/açık gri + canlı yeşil) ve isteğe bağlı **Yılbaşı** teması (kırmızı/çam yeşili/altın; kar taneleri, ışıklı süsler, çam ağaçları, hediyeler; fareyi engellemez) + **Yüksek Kontrast**; **katlanabilir sol menü** (Ctrl+B, ikon modunda açıklama balonu, çalışma alanı animasyonla genişler), 7 katlanır kategori (52 girişin tamamı korunur), **Hızlı Erişim/favoriler** (üst bardaki ☆/★), **Ctrl+K sayfa arama**, kategorili **Bildirim Merkezi**, **yeni ana sayfa** (tıklanabilir servet/değer/günlük net/itibar kartları, hızlı işlemler, canlı akış, haberler, piyasa özeti, online dünya, Yılbaşı kartı), girişte **şifre göster/gizle**, animasyonlu geçişler. Oyun mekanikleri, kayıtlar ve online sistem değişmedi; yeni SQL gerekmez. Ayrıntı: `docs/RELEASE_v1.5.0.md`.

![Panel](docs/screens/03_dashboard_active.png)
![Öğretici](docs/screens/02b_tutorial.png)
![Günlük Görevler ve Danışman](docs/screens/02_dashboard_fresh.png)
![Yönetim Kurulu](docs/screens/04_room_board.png)
![Borsa](docs/screens/04_stocks.png)
![Medya Merkezi](docs/screens/07_media_news.png)
![Şirketlerim](docs/screens/04_mycompanies.png)
![Online Liderlik](docs/screens/04_online.png)
![Ayarlar - Görüntü ve Ekran](docs/screens/04_settings_display.png)
![Kumarhane Pro](docs/screens/04_casino.png)
![Rulet masası](docs/screens/04_casino_roulette.png)
![Blackjack](docs/screens/04_casino_blackjack.png)
![Klan](docs/screens/04_clan.png)
![Başarımlar](docs/screens/04_achievements.png)
![Geri Bildirim](docs/screens/04_feedback.png)
![Açık tema](docs/screens/09_dashboard_light.png)

## Sürüm Geçmişi

Tüm sürümler ve ayrıntılı değişiklik notları: [**Releases**](https://github.com/haktzn/ceo-company/releases)

| Sürüm | Özet |
|---|---|
| **v1.5.4** | **Hata düzeltmeleri & optimizasyon:** katlanmış menü satırı, Sohbet yeniden kurulumu, kayıt özeti düzeltildi; Yılbaşı teması hafifletildi (FPS koyu temayla aynı); Ekip sayfası sayfalı; sayfa içi tıklamalar hızlı |
| v1.5.3 | **Performans:** tıklama gecikmesi, ekran titremesi ve otomatik kayıt donmaları giderildi (kabuk sabit, sinyal birleştirme, titremesiz tazeleme, arka planda kayıt) |
| v1.5.2 | **Düzeltme:** bozuk metinler ve biçimlendirme hataları (Sohbet 'son görülme', Sözleşmeler başlığı, İhale kuralı %20, Gündem fenomen haberi; güvenli `Loc.t`) |
| v1.5.1 | **Düzeltme:** Online Dünya / Sohbet "Online dünyaya bağlanılıyor" ekranında takılı kalıyordu — token yenilemede oturum kendiliğinden açılır (401 kurtarma + tek refresh koruması) |
| v1.5.0 | **Arayüz & Tasarım Yenileme:** Karanlık/Aydınlık/Yılbaşı/Yüksek Kontrast temalar, katlanabilir kategorili sol menü (Ctrl+B), favoriler, Ctrl+K arama, kategorili bildirim merkezi, tıklanabilir KPI kartlı yeni ana sayfa, şifre göster/gizle, animasyonlar |
| v1.4.1 | **Düzeltme:** sol menü kaydırması tıklamalarda korunuyor (başa fırlama yok) |
| v1.4.0 | **Topluluk & Düzeltmeler:** ses önizleme düzeltmesi, borsa grafiği 6 saat/24 saat/1 gün + 3/6/12 ay, kaydırma hafızası (başa fırlama yok), misafir Online Liderlik'te, hapishanede zaman akar + geri bildirim + mahkûmiyet dökümü, yönetici borsa/kumarhane değişiklikleri tüm oyunculara, sesli arama, online klan üyeleri + günlük destek, yönetici panelinde tüm oyuncular + olaylar |
| v1.3.0 | **Misafir Hesap ve Tam Online Erişim:** internete bağlı misafir otomatik anonim oturumla online dünyanın tamamına erişir (global liderlik, profiller, sohbet/arkadaşlık/DM, kanallar, klanlar, etkinlikler, pazar yeri); benzersiz geçici kimlik `Misafir ETİKET`; "Hesabı kaydet" ile misafir → kalıcı hesap (aynı kimlik, online veriler + cihazdaki şirket kayıtları korunur) |
| v1.2.0 | **Online Ekosistem (ÇOK OYUNCULU):** Pazar Yeri (ürün/hisse ilanları, teklif, emanet, %5 komisyon, yıldız), Ortak Şirketler (hisse devri, roller, hisse ağırlıklı oylamalar, yatırım + karşı teklif), Online Klanlar (kasa, ortak hedefler, sıralama), Online Etkinlikler, Kanallar (bölgesel/grup/klan/şirket; engelle/şikâyet), Online Sosyal, 7×4 Liderlik Tabloları, Profil + günlük 50.000 $ online cüzdan yatırımı; sunucu tarafı doğrulama |
| v1.1.0 | **İmparatorluk Güncellemesi:** Medya İmparatorluğu, ekip derinliği, yönetim kurulu oylamaları, M&A, yaşayan dünya ekonomisi, sosyal medya kriz yönetimi, içerik ekibi |
| v1.0.0 | **Yeni Nesil:** SOCIAL (Instory, ViewTube, TikWave, Creator Studio, Fenomen Merkezi, Sponsorluk, İş Birlikleri, Gündem), Kişisel Yaşam (gayrimenkul, otomobil, seyahat, etkinlik), Ekonomi & Enflasyon, Haber Ağı, İhaleler, Kendi Borsamız, CEO Phone, gerçek dünya haritası, 3/6/12 aylık zoomlu grafikler, filtreler, temettü, sabitleme, yeni ana menü + kısayollar, .bak kurtarma |
| v0.9.8 | **Sohbet (Discord tarzı):** Genel Sohbet, arkadaş ekleme (etiket/arama), direkt mesajlar, sesli mesajlar (mikrofonla kayıt + oynatma), çevrimiçi durumu ve okunmamış rozetleri |
| v0.9.7 | Kumarhane Pro (animasyonlu Slot 777 20 çizgi, gerçek Avrupa ruleti, Blackjack, Plinko, Şans Çarkı, Yazı Tura + ses) ve Linux sürümü (Windows + Linux birlikte) |
| v0.9.6 | 24 oyunluk **Kumarhane** (yönetici oranları ayarlayabilir), **Klan** sistemi (destekleşme + gelir primi), **+100 rastgele olay** (122 toplam), 30 **Başarım**, günlük giriş ödülü, Sıcak Fırsatlar, Akıllı Otomasyon |
| v0.9.5 | 12 adımlık öğretici (Ayarlar'dan tekrar), günlük 3 görev, duruma göre konuşan danışman, otomatik online liderlik + günlük kâr/zarar sütunu, 23 rastgele olay, düzleştirilmiş şirket değeri, tam ekran/çözünürlük, yönetici borsa müdahalesi |
| v0.9.4 | Kaynak kodu özel depoya alındı; gizlilik/güvenlik/sürüm belgeleri herkese açık; SHA-256 özetleri; oyun içi lisans satırı |
| v0.9.3 | Geri bildirim ekranı tamamen Türkçe; menü ikonları yazıyla tam hizalı; sol altta bağış kutusu |
| v0.9.2 | **Şirketlerim**, çoklu şirket kaydı, oturum açıkken otomatik devam, her gün otomatik kayıt |
| v0.9.1 | Yönetim kurulu üye işe alma ve görevden alma |
| v0.9.0 | Hile paneli kaldırıldı, otomatik güncelleme eklendi |
| v0.8.1 | Google & Discord ile giriş canlıda |
| v0.8.0 | Supabase, imzalı kayıtlar, telemetri, yönetici paneli, geri bildirim |
| v0.7.0 | Giriş / kayıt ekranı, online liderlik tablosu |
| v0.6.0 | 6 bölge / 40+ ülke, Banka 2.0, Yönetim Odası, TV yayınları |
| v0.5.0 | Yeni arayüz, vektörel ikonlar, alt şirketler, ses ayarları |

## Güven ve Gizlilik

Bu depo yalnızca **belgeler, sürüm notları, ekran görüntüleri ve indirme paketleri** içindir; oyunun kaynak kodu özel (private) bir depoda tutulur.

- [**Gizlilik ve Güvenlik**](docs/PRIVACY.md) — oyunun hangi verileri topladığı, nerede sakladığı ve neyi asla yapmadığı.
- [**Lisans**](LICENSE.md) — © 2026 haktzn. Tüm hakları saklıdır; oyun açık kaynak değildir, izinsiz kopyalanamaz/dağıtılamaz.
- [**Online Altyapı**](docs/ONLINE_SETUP.md) - giriş, liderlik tablosu, geri bildirim, sohbet ve **Online Ekosistem (v1.2.0)** şeması/mimarisinin kurulumu.
- [**Online Ekosistem şeması**](docs/ONLINE_ECOSYSTEM_v1.2.sql) - v1.2.0 Supabase tabloları, RLS politikaları ve sunucu tarafı doğrulamalı RPC'ler (tek dosya, idempotent).
- [**Topluluk şeması (v1.4.0)**](docs/COMMUNITY_v1.4.sql) - genel ayarlar (`game_config`), borsa müdahaleleri (`market_shocks`), online klan desteği (`clan_support`) ve sesli arama sinyalleri (`chat_messages.kind`).
- **Bütünlük:** her sürümün dosya özetleri (SHA-256) hem sürüm notlarında hem `SHA256SUMS` dosyasında yayımlanır.
- **Bağış:** oyun içindeki "Bize bir kahve ısmarla" düğmesi yalnızca [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) sayfasını tarayıcıda açar.

## Sistem Gereksinimleri

- **Windows:** Windows 10 / 11 (64-bit) · Kurulum gerekmez, yönetici yetkisi gerekmez
- **Linux:** 64-bit x86_64 dağıtım (glibc 2.31+; Ubuntu 20.04+, Debian 11+, Fedora 33+) · OpenGL 3.3 (veya Vulkan) · PulseAudio / PipeWire · X11 veya Wayland (XWayland)
- İnternet isteğe bağlı: misafir olarak tamamen çevrimdışı oynanır; giriş, liderlik tablosu, sohbet, Online Dünya (v1.2.0) ve güncelleme için bağlantı gerekir (oyun içi otomatik güncelleyici şu an yalnızca Windows'ta)
- **Sohbet ve sesli arama için:** Google / Discord / e-posta hesabı · sesli mesaj ve sesli arama için mikrofon (isteğe bağlı; mikrofon yoksa yazılı sohbet çalışır, aramada yalnız dinlenir)
- **Online Dünya için (v1.2.0):** Google / Discord / e-posta hesabı ya da misafir (anonim) oturum; internet bağlantısı (çevrimdışıyken tek oyunculu tüm özellikler ve kayıtlar çalışmaya devam eder)

## Sık Sorulanlar

**Godot kurmam gerekiyor mu?** Hayır. Godot yalnızca geliştirme içindir; motor Windows'ta `CEOCompany.exe`, Linux'ta `CEOCompany.x86_64` dosyasının içine gömülüdür. Sadece zip'i çıkar ve oyunu başlat.

**Linux'ta nasıl çalıştırırım?** `CEOCompany_Linux_v1.4.1.zip` dosyasını çıkar, `chmod +x CEOCompany.x86_64` ile izin ver ve `./CEOCompany.x86_64` (ya da `sh run.sh`) komutunu çalıştır. `CEOCompany.pck` aynı klasörde kalmalı.

**Linux'ta güncellemeler nasıl gelir?** Oyun içi otomatik güncelleyici şu an yalnızca Windows'ta etkindir. Linux'ta yeni sürüm bu sayfadaki yeni Linux zip'idir: indir, aynı klasöre çıkar, kayıtlar korunur. Her sürüm iki platform için birlikte yayımlanır.

**Windows'taki kayıtlarım Linux'ta açılır mı?** Hayır. Kayıtlar cihaza ve hesaba bağlı imzalandığı için başka bilgisayara/işletim sistemine kopyalanamaz. Linux'ta yeni şirketle başlarsın; giriş, liderlik tablosu ve geri bildirim yine çalışır.

**Sohbeti misafir olarak kullanabilir miyim?** Hayır. Genel Sohbet, arkadaş ekleme, direkt mesajlar ve sesli mesajlar için Google, Discord veya e-posta hesabıyla giriş yapman gerekir (istemcide "Sohbet için giriş yap" ekranı çıkar). Misafir olarak oyunun geri kalanını çevrimdışı oynamaya devam edebilirsin.

**Sohbette sesli mesaj mı var, canlı sesli arama mı?** Şu an **sesli mesaj** var: mikrofon düğmesine bas, konuş (en fazla 12 saniye), tekrar basıp gönder; arkadaşın veya genel sohbetteki oyuncular "Oynat"a basıp dinler. Discord'daki gibi canlı sesli arama/oda henüz yoktur.

**Genel Sohbet'teki mesajları kimler görür?** Giriş yapmış tüm oyuncular. Direkt mesajlar ve arkadaşlık istekleri ise yalnızca iki tarafın erişebildiği özel kayıtlardır. Lütfen genel sohbete kişisel bilgi yazma; uygunsuz mesajları Geri Bildirim ekranından bildirebilirsin.

**Sosyal medya özellikleri online mı?** Hayır — Instory, ViewTube, TikWave, takipçiler, sponsorluklar ve diğer sosyal medya sistemleri tamamen **tek oyunculu** çalışır (senin dünyandaki NPC fenomenlerle). Sohbet, arkadaşlık, liderlik tablosu ve gerçek oyuncu haberleri online'dır.

**Misafir olarak online özellikleri kullanabilir miyim?** Evet. İnternet varken misafir seçtiğinde anonim bir oturum açılır; sohbet, liderlik tablosu ve oyuncu haberleri dahil aynı online dünyada yer alırsın. Sonradan hesap açarsan yeni oturumla devam edersin (misafir şirket kaydın `saves/guest` altında kalır).

**Kayıtlarım güncellemede bozulur mu?** Hayır. Güncelleme yalnızca `CEOCompany.pck` dosyasını değiştirir. Oyun ayrıca önce geçici dosyaya yazar, önceki sağlam kaydı `.bak` olarak saklar; bozuk/yarım kalan kayıt otomatik olarak `.bak`'tan kurtarılır.

**Antivirüs / SmartScreen uyarısı çıkıyor, güvenli mi?** Exe dijital imzalı olmadığı için Windows ilk açılışta uyarabilir. Dosyaların SHA-256 özetlerini yayımlıyoruz; ayrıca Supabase haricinde hiçbir sunucuya bağlanılmaz.

**Oyunu kapatınca ilerlemem gider mi?** Hayır. Her oyun günü sonunda, pencere kapanırken ve güncelleme öncesinde otomatik kaydedilir. Oturum açık kaldığı sürece bir sonraki açılışta kaldığın şirkete doğrudan devam edersin.

**Kaynak kodu neden herkese açık değil?** Oyunun kopyalanmasını ve izinsiz dağıtılmasını önlemek için. Güven için lisans, gizlilik ve güvenlik belgeleri ile dosya özetleri burada açıkça yayımlanır.

**Nereden destek olabilirim?** [☕ buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany)

## İletişim

Hata, öneri veya soru için oyun içi **Geri Bildirim** ekranını kullanabilir ya da bu depoda bir **issue** açabilirsin.
