<div align="center">

# CEO Company

**35.000 $ ile başla. Bir şirket kur, borsada oyna, medya imparatorluğu inşa et — dünyanın en zenginleri arasına adını yazdır.**

Modern, panel ağırlıklı, derin bir iş imparatorluğu simülasyonu · Godot 4.8 · **Windows + Linux (64-bit)** · Türkçe + English (US)

[![Son sürüm](https://img.shields.io/github/v/release/haktzn/ceo-company?style=for-the-badge&label=SON%20S%C3%9CR%C3%9CM&color=22c55e)](https://github.com/haktzn/ceo-company/releases/latest)
[![Windows](https://img.shields.io/badge/Windows-10%2F11%20(x64)-0ea5e9?style=for-the-badge&logo=windows&logoColor=white)](#-windows)
[![Linux](https://img.shields.io/badge/Linux-x86__64-f59e0b?style=for-the-badge&logo=linux&logoColor=white)](#-linux)
[![Lisans](https://img.shields.io/badge/Lisans-%C3%96zel%20(Telif)-64748b?style=for-the-badge)](#g%C3%BCven-ve-gizlilik)

<br>

[![İndir — Windows](https://img.shields.io/badge/%E2%AC%87%EF%B8%8F_%C4%B0ndir-Windows_v1.5.5-22c55e?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/haktzn/ceo-company/releases/latest)
[![İndir — Linux](https://img.shields.io/badge/%E2%AC%87%EF%B8%8F_%C4%B0ndir-Linux_v1.5.5-f59e0b?style=for-the-badge&logo=linux&logoColor=white)](https://github.com/haktzn/ceo-company/releases/latest)
[![Bağış](https://img.shields.io/badge/%E2%98%95_Bize_bir_kahve_%C4%B1smarla-fbbf24?style=for-the-badge&logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/ceocompany)

<a href="docs/screens/02_dashboard_dark.png"><img src="docs/screens/02_dashboard_dark.png" alt="CEO Company — ana sayfa (karanlık tema)" width="880"></a>

<sub>Karanlık tema · ana sayfa — tıklanabilir KPI kartları, canlı akış, piyasa özeti, online dünya</sub>

</div>

---

## ⬇️ İndir & Oyna

Kurulum yok, kayıt olmak zorunlu değil. Zip'i indir, çıkar, oyunu başlat. Son sürüm: **[Releases](https://github.com/haktzn/ceo-company/releases/latest)** · boyut ~38 MB (Windows) / ~32 MB (Linux).

| 🪟 Windows 10/11 (64-bit) | 🐧 Linux (x86_64) |
|---|---|
| 1. `CEOCompany_Windows_v1.5.5.zip` dosyasını indir ve bir klasöre çıkar.<br>2. `CEOCompany.exe` dosyasına çift tıkla. Kurulum gerekmez.<br>3. `CEOCompany.pck` exe ile aynı klasörde kalsın.<br>4. SmartScreen "bilinmeyen yayıncı" uyarısı gösterirse: **More info → Run anyway**. | 1. `CEOCompany_Linux_v1.5.5.zip` dosyasını indir ve bir klasöre çıkar.<br>2. `chmod +x CEOCompany.x86_64 && ./CEOCompany.x86_64`<br>   (ya da `sh run.sh`)<br>3. `CEOCompany.pck` aynı klasörde kalsın.<br>4. Gerekli: 64-bit Linux (glibc 2.31+), OpenGL 3.3 / Vulkan, PulseAudio veya PipeWire. |

- **Otomatik güncelleme:** Windows'ta oyun her açılışta yeni sürümü kendisi bulur ve oyun içinden günceller; **kayıtlar korunur**. Linux'ta yeni zip'i aynı klasöre çıkarman yeterli.
- **Dosya bütünlüğü:** sürüm notlarındaki SHA-256 özetleriyle karşılaştır (`Get-FileHash .\CEOCompany_Windows_v1.5.5.zip -Algorithm SHA256` · `sha256sum CEOCompany_Linux_v1.5.5.zip`). `CEOCompany.pck` iki platformda birebir aynıdır.
- **Kayıt yeri:** Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\` (cihaza bağlı şifreli; `.bak` kurtarma otomatik).

---

## 📸 Ekran Görüntüleri

<table>
<tr>
<td width="50%"><a href="docs/screens/01_login.png"><img src="docs/screens/01_login.png" alt="Giriş ekranı"></a><br><sub><b>Giriş ekranı</b> — gece şehri, cam panel, Google/Discord/misafir</sub></td>
<td width="50%"><a href="docs/screens/03_dashboard_light.png"><img src="docs/screens/03_dashboard_light.png" alt="Aydınlık tema"></a><br><sub><b>Aydınlık tema</b> — beyaz/açık gri, canlı yeşil vurgular</sub></td>
</tr>
<tr>
<td><a href="docs/screens/04_dashboard_christmas.png"><img src="docs/screens/04_dashboard_christmas.png" alt="Yılbaşı teması"></a><br><sub><b>Yılbaşı teması</b> (isteğe bağlı) — kar, ışıklar, çam ağaçları, hediyeler</sub></td>
<td><a href="docs/screens/06_stocks.png"><img src="docs/screens/06_stocks.png" alt="Borsa"></a><br><sub><b>Borsa</b> — 300+ hisse, etkileşimli grafik, filtreler, temettü</sub></td>
</tr>
<tr>
<td><a href="docs/screens/07_online_leaderboard.png"><img src="docs/screens/07_online_leaderboard.png" alt="Online Dünya — Liderlik"></a><br><sub><b>Online Dünya</b> — 7 kategori × 4 dönem liderlik, pazar yeri, klanlar, etkinlikler</sub></td>
<td><a href="docs/screens/10_media_empire.png"><img src="docs/screens/10_media_empire.png" alt="Medya İmparatorluğu"></a><br><sub><b>Medya İmparatorluğu</b> — markalar, programlar, izleyici, reklam anlaşmaları</sub></td>
</tr>
</table>

<details>
<summary><b>Tüm ekran görüntülerini gör (15)</b></summary>
<br>

<table>
<tr>
<td width="50%"><a href="docs/screens/05_dashboard_widgets.png"><img src="docs/screens/05_dashboard_widgets.png" alt="Ana sayfa alt bölüm"></a><br><sub>Ana sayfa — danışman, günlük ödül, fırsatlar, şirket göstergeleri</sub></td>
<td width="50%"><a href="docs/screens/08_team.png"><img src="docs/screens/08_team.png" alt="Ekip"></a><br><sub>Ekip — deneyim, sadakat, memnuniyet, mentorluk, zam</sub></td>
</tr>
<tr>
<td><a href="docs/screens/09_bank.png"><img src="docs/screens/09_bank.png" alt="Banka"></a><br><sub>Banka & Finans Merkezi — kredi notu, krediler, vadeli mevduat</sub></td>
<td><a href="docs/screens/11_casino.png"><img src="docs/screens/11_casino.png" alt="Kumarhane Pro"></a><br><sub>Kumarhane Pro — Slot 777, rulet, blackjack, plinko, çark, yazı tura</sub></td>
</tr>
<tr>
<td><a href="docs/screens/12_settings.png"><img src="docs/screens/12_settings.png" alt="Ayarlar"></a><br><sub>Ayarlar — ses, dil, 4 tema, görüntü, otomasyon</sub></td>
<td><a href="docs/screens/13_my_companies.png"><img src="docs/screens/13_my_companies.png" alt="Şirketlerim"></a><br><sub>Şirketlerim — her şirket ayrı kayıt, tek tıkla devam</sub></td>
</tr>
<tr>
<td><a href="docs/screens/14_room_board.png"><img src="docs/screens/14_room_board.png" alt="Yönetim Odası"></a><br><sub>Yönetim Odası — kurul üyeleri, oylamalar, gelen kutusu, rakipler</sub></td>
<td><a href="docs/screens/15_achievements.png"><img src="docs/screens/15_achievements.png" alt="Başarımlar"></a><br><sub>Başarımlar — 30 hedef, ilerleme çubukları, nakit ödülleri</sub></td>
</tr>
</table>

</details>

---

## ✨ Özellikler

<table>
<tr><td width="50%" valign="top">

**🏢 İş imparatorluğu**
- 7 işletme türü, 10 seviye; 12 alt şirket; 42 ülkeli dünya haritası
- Çalışanlar (deneyim, sadakat, memnuniyet, mentorluk, zam), yönetim kurulu ve oylamalı kararlar
- Ar-Ge ağacı, 5 tür sözleşme, 122 rastgele olay, 30 başarım, günlük görevler
- Karanlık işler: vergi kaçırma, rüşvet, içeriden bilgi; risk, soruşturma, dava, hapis
- M&A: durum tespiti, satın alma, entegrasyon; halka arz

**📈 Piyasalar & finans**
- 300+ hisse, 3/6/12 ay + 6s/24s/1g grafik, filtreler, temettü, sabitleme
- Banka: kredi notu, krediler, vadeli mevduat, faiz tablosu
- Dünyanın Zenginleri (6.000 milyarder), 1.600 dünya şirketi, ekonomi & enflasyon, ihaleler, kendi borsan

</td><td width="50%" valign="top">

**🌐 Online Dünya (çok oyunculu)** — misafir dahil tam erişim
- Liderlik tabloları (7 kategori × 4 dönem), profiller, arkadaşlar, sohbet + DM + sesli mesaj + **sesli arama**
- Pazar yeri, ortak şirketler, online klanlar, etkinlikler, kanallar, online sosyal
- Sunucu tarafı doğrulama (Supabase RPC + RLS); çevrimdışı kayıt yüklenmez

**🎬 Medya, sosyal ve yaşam**
- Medya İmparatorluğu: TV/radyo/gazete markaları, programlar, reyting, anlaşmalar
- Instory, ViewTube, TikWave, Creator Studio, Fenomen Merkezi, sponsorluk, iş birlikleri
- Kişisel yaşam: gayrimenkul, otomobil, seyahat, etkinlikler · CEO Phone (10 uygulama)

</td></tr>
</table>

**🎨 Arayüz & temalar (v1.5)**
- **4 tema:** Karanlık (antrasit + neon yeşil) · Aydınlık (beyaz/açık gri + canlı yeşil) · **Yılbaşı** (isteğe bağlı: kar, ışıklar, çam ağaçları, hediyeler) · Yüksek Kontrast
- **Katlanabilir sol menü** (Ctrl+B): açıkken ikon + ad, kapalıyken yalnız ikonlar + açıklama balonu; çalışma alanı otomatik genişler
- **7 katlanır kategori**, **Hızlı Erişim/favoriler** (üst bardaki ☆/★), **Ctrl+K sayfa arama**, kategorili **Bildirim Merkezi**
- Yeni ana sayfa: tıklanabilir servet / şirket değeri / günlük net / itibar kartları, hızlı işlemler, canlı akış, haberler, piyasa özeti, online dünya
- Girişte şifre göster/gizle, çevrimiçi durum rozeti; akıcı sayfa geçişleri, animasyonlu menü ve bildirimler
- **Türkçe + English (US)** tam arayüz, 10 şirket logosu, genel merkez seçimi, tam ekran/çözünürlük

---

## 🎮 Kontroller

| Tuş / Düğme | İşlev |
|---|---|
| `Fare` | Tüm işlemler |
| `Boşluk` | Duraklat / devam et |
| Üst bardaki `1x` / `2x` | Oyun hızı (1 gün = 60 sn; 2x'te 30 sn) |
| `Ctrl+B` | Sol menüyü daralt / genişlet (ikon modu) |
| `Ctrl+K` | Sayfa ara (↑ ↓ gez · Enter aç · Esc kapat) |
| `Alt+1…9` | Hızlı sekmeler |
| `Ctrl+S` | Kaydet · `P` Telefon · `F1` kısayol yardımı · `F11` tam ekran |

---

## 🕘 Sürüm Geçmişi

Ayrıntılı notlar: [**Releases**](https://github.com/haktzn/ceo-company/releases) · v1.5.0'dan itibaren sürüm notları bu depoda: [`docs/`](docs)

| Sürüm | Özet |
|---|---|
| **v1.5.5** | Giriş ekranı okunurluğu (cam panel) & tanıtım sayfası yenileme |
| v1.5.4 | **Kararlılık & optimizasyon:** hata düzeltmeleri (katlanmış menü satırı, Sohbet, kayıt özeti), Yılbaşı teması hafifletildi (FPS koyu temayla aynı), Ekip sayfası sayfalı, hızlı sayfa içi tıklamalar |
| v1.5.3 | **Performans:** tıklama gecikmesi, ekran titremesi ve otomatik kayıt donmaları giderildi (kabuk sabit, sinyal birleştirme, arka planda kayıt) |
| v1.5.2 | Metin düzeltmeleri (Sohbet "son görülme", Sözleşmeler başlığı, İhale kuralı, Gündem haberi; güvenli metin biçimlendirme) |
| v1.5.1 | Online Dünya "bağlanılıyor" ekranında takılma düzeltmesi (token yenileme + otomatik kurtarma) |
| v1.5.0 | **Arayüz & Tasarım Yenileme:** 4 tema, katlanabilir kategorili sol menü, favoriler, Ctrl+K arama, bildirim merkezi, yeni ana sayfa |

---

## 🔒 Güven ve Gizlilik

Bu depo yalnızca **belgeler, sürüm notları, ekran görüntüleri ve indirme paketleri** içerir; oyunun kaynak kodu özel bir depoda tutulur.

- [**Gizlilik ve Güvenlik**](docs/PRIVACY.md) — hangi verilerin toplandığı, nerede saklandığı ve neyin asla yapılmadığı
- [**Lisans**](LICENSE.md) — © 2026 haktzn. Tüm hakları saklıdır; oyun açık kaynak değildir
- [**Online Kurulum Kılavuzu**](docs/ONLINE_SETUP.md) · [Online Ekosistem şeması](docs/ONLINE_ECOSYSTEM_v1.2.sql) · [Topluluk şeması (v1.4)](docs/COMMUNITY_v1.4.sql)
- [**Kumarhane Pro notları**](docs/CASINO_PRO.md) · [**itch.io sayfa metni**](docs/ITCH_PAGE.md)

**Kayıt güvenliği:** şirket kayıtları cihaza ve hesaba bağlı HMAC imzasıyla şifrelenir; kopyalanan veya değiştirilen kayıtlar açılmaz. Reklam yok, analitik izleme yok, üçüncü taraflara veri satışı yok. Misafir olarak tamamen çevrimdışı oynanabilir.

---

## 💻 Sistem Gereksinimleri

| | |
|---|---|
| **Windows** | Windows 10 / 11 (64-bit) · kurulum ve yönetici yetkisi gerekmez |
| **Linux** | 64-bit x86_64 (glibc 2.31+; Ubuntu 20.04+, Debian 11+, Fedora 33+) · OpenGL 3.3 veya Vulkan · PulseAudio / PipeWire · X11 veya Wayland (XWayland) |
| **İnternet** | İsteğe bağlı. Misafir olarak çevrimdışı oynanır; online dünya, sohbet ve güncelleme için bağlantı gerekir (otomatik güncelleyici şu an yalnız Windows'ta) |
| **Mikrofon** | İsteğe bağlı (sesli mesaj ve sesli arama için) |

## ❓ Sık Sorulanlar

**Godot kurmam gerekiyor mu?** Hayır. Motor exe/x86_64 dosyasının içindedir; zip'i çıkar ve başlat.

**Linux'ta güncellemeler nasıl gelir?** Yeni sürümün Linux zip'ini indir, aynı klasöre çıkar — kayıtlar korunur.

**Misafir olarak oynayabilir miyim?** Evet. İnternet varsa anonim oturumla online dünyanın tamamına erişirsin; sonra "Hesabı kaydet" ile e-posta + şifre ekleyip ilerlemeni (şirketler, online cüzdan, klan, ilanlar) koruyabilirsin.

**Temayı değiştirmek oyun verimi etkiler mi?** Hayır. Tema yalnız görsel bir tercihtir, `prefs.cfg` içinde tutulur; kayıtlarına yazılmaz.

**Oyunum bozuldu / hata buldum.** Oyun içi **Geri Bildirim** ekranını kullan ya da [GitHub Issues](https://github.com/haktzn/ceo-company/issues) aç — kayıt dosyası olmadan da yazabilirsin.

---

<div align="center">

### 💛 Destek

Oyun ücretsiz. Beğendiysen [**bize bir kahve ısmarla**](https://buymeacoffee.com/ceocompany) ☕

<sub>© 2026 haktzn · Tüm hakları saklıdır · Oyun içindeki tüm isimler kurgusaldır/parodidir · Kumarhane parası oyun içi paradır</sub>

</div>

---

<details>
<summary><b>English (US) — About & Download</b></summary>
<br>

**CEO Company** is a deep, panel-driven business empire simulation. Start with $35,000, build companies, trade stocks, grow a media empire and make it onto the world's richest list.

**Download:** [Latest release](https://github.com/haktzn/ceo-company/releases/latest) — `CEOCompany_Windows_v1.5.5.zip` (extract, run `CEOCompany.exe`) or `CEOCompany_Linux_v1.5.5.zip` (`chmod +x CEOCompany.x86_64 && ./CEOCompany.x86_64`). No installer required.

**Highlights:** 7 business types, 12 subsidiaries, 42 countries, 300+ stocks, bank, 1,600 world companies, 6,000 billionaires, 122 random events, 30 achievements, board votes, M&A, media empire, social networks (Instory/ViewTube/TikWave/Creator Studio), personal life, CEO Phone, casino (Slot 777, roulette, blackjack, plinko, wheel, coin flip) and an **Online World** (leaderboards, marketplace, co-owned companies, clans, events, channels, social feed, voice calls). Full **Turkish + English (US)** interface with **4 themes** (Dark, Light, Christmas, High Contrast), collapsible sidebar (Ctrl+B), quick favorites, Ctrl+K page search and a categorized notification center.

**Privacy & license:** see [`docs/PRIVACY.md`](docs/PRIVACY.md) and [`LICENSE.md`](LICENSE.md). © 2026 haktzn. All rights reserved. Packages are for personal use only.

</details>
