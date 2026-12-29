# CEO Company v1.2.0 — Windows + Linux (64-bit) · "Online Ekosistem"

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.2.0**, tek oyunculu imparatorluğun yanına **çok oyunculu bir dünya** koyar: oyuncular arası **Pazar Yeri** (ürün ve hisse ilanları, teklifler, güvenli emanet, %5 komisyon, 1–5 yıldız), **Ortak Şirketler** (hisse devri, roller, hisse ağırlıklı oylamalar, yatırım teklifi + karşı teklif), **Online Klanlar** (kasa, ortak hedefler, klan sohbeti, sıralama), **Online Etkinlikler** (puan + ödül), **Kanallar** (bölgesel / grup / klan / şirket sohbeti, engelle & şikâyet), **Online Sosyal** (gönderi, beğeni, yorum, takip), **7 kategori × 4 dönem Liderlik Tabloları** ve **profil + günlük sınırlı online cüzdan yatırımı**. Online ekonominin tamamı sunucuda (Supabase RPC + RLS) doğrulanır; **çevrimdışı kaydın sunucuya yüklenmez**. Windows + Linux birlikte.

## Bu sürümde neler var?

### 🌐 Online Dünya (yeni sol menü grubu: ÇOK OYUNCULU)
Sol menüye **10 girişli** yeni bir **ÇOK OYUNCULU** kategorisi geldi: Online Dünya (merkez), Pazar Yeri, Ortak Şirketler, Yatırımlar, Liderlik Tabloları, Online Klanlar, Etkinlikler, Kanal Sohbeti, Online Sosyal ve Profilim. Üst barda bağlantı göstergesi (`● ONLINE` / `…` / `○ OFFLINE`) görünür; Online Dünya ekranları **çevrimdışı**, **oturum yok**, **bağlanılıyor** ve **hata** durumları için ayrı kapı ekranları ve "Tekrar dene" düğmesi gösterir. Oturum düşerse (401) bağlantı kendiliğinden yenilenir; internet gelince ekranlar kendiliğinden bağlanır.

### 🛒 Pazar Yeri
- **Online mağaza:** 5 ürün (Kahve Tokeni 1.200 $, Teknoloji Cihazı 3.500 $, Gayrimenkul Senedi 9.000 $, Medya Lisansı 15.000 $, Lüks Koleksiyon 25.000 $) online cüzdanla alınır, **envantere** girer.
- **İlanlar:** Ürün ya da **hisse** sat; varlık satılana kadar **emanete (escrow)** alınır, iptal edersen geri döner. Tüm ilanlarda kategori filtresi, satıcı/başlık arama, kendi ilanlarını iptal etme.
- **Satın alma & teklifler:** "Satın Al" anında öder; satıcıya **%5 komisyon** kesilerek ödenir. Beğenmediğin fiyata **teklif** ver (ilan başına en fazla 4 bekleyen teklif); satıcı kabul ederse teklif fiyatından satış tamamlanır, reddederse ilan açık kalır.
- **İşlem geçmişi & puanlama:** Aldığın/sattığın her işlem geçmişte; karşı tarafa **1–5 yıldız** ver. Açık ilan sınırı 12.
- Tüm para ve varlık hareketleri sunucuda `FOR UPDATE` kilidiyle yapılır: **çift harcama** ve **ikinci kez satın alma** imkânsızdır; satıcı kendi ilanını alamaz.

### 🏢 Ortak Şirketler & Yatırımlar
- **Şirket kur:** 10.000–5.000.000 $ kuruluş sermayesiyle kendi online şirketini kur (kişi başı en fazla 5). 1.000.000 hisse senin; kasa, günlük gelir ve hisse fiyatı işler.
- **Hisse devri & roller:** CEO, **oyuncu etiketiyle** (#XXXXXX) ortak ekler (hisse devri), ortaklara rol verir: CFO, COO, Yönetim Kurulu, Ortak, Müdür. Her şirketin kendi **şirket sohbet kanalı** ve **şirket defteri** vardır.
- **Hisse ağırlıklı oylamalar:** Ortaklar öneri açar: **Büyüme** (kasadan yatırım → gelir +%30), **İşe alım** (gelir +%15), **Temettü** (ortaklara pay), **Geri alım** (hisse fiyatı +%8), **CEO primi** (kasanın en fazla %10'u; CEO kendi primine oy veremez). Evet > %50 ise hemen kabul; ≥ %50 hayır ise hemen ret; 48 saat sonunda evet > hayır ise kabul. Oylar hisse adedine göre sayılır.
- **Yatırım teklifleri + karşı teklif:** Şirketin için hisse karşılığı yatırım iste (5.000–50.000.000 $, %1–49 pay). Yatırımcı ya kabul eder (para kasadan → şirkete, hisse ihraç edilir — **seyreltme**) ya da **karşı teklif** verir (farklı tutar ve pay); şirket sahibi karşı teklifi kabul/red eder. Yaptığın yatırımlar "Yatırımlarım" listesinde toplamıyla görünür.

### ⚔️ Online Klanlar
- Klan kur (ad + 2–4 harfli benzersiz etiket), klan kataloğundan katıl; **lider / yönetici / üye** rolleri, 50 üye sınırı, seviye 1–10 (kasa bağışı XP kazandırır).
- **Kasa:** Online cüzdandan 1.000 / 10.000 / 50.000 $ bağış; yalnızca lider çekebilir; liderlik devredilebilir (lider, başka üye varken ayrılamaz).
- **Ortak hedefler:** Klan serveti, yatırım kampanyası, sosyal medya kampanyası veya ticaret hacmi hedefi (1.000–10.000.000 $, en fazla 3 aktif). Üyeler katkı verir; hedef tamamlanınca kasaya **%15 ödül** eklenir ve klan XP kazanır.
- **Klan kanalı:** Klanın özel sohbet kanalı (`clan:<id>`) ve üye katkı sıralaması; kapatılan klan silinir.

### 🎪 Online Etkinlikler
- 8 tür etkinlik (**Global Yatırım Zirvesi, Teknoloji Fuarı, Şirket Satın Alma Haftası, Büyük Ticaret Etkinliği, Medya Festivali, Fenomen Buluşması, Klan Kupası, Ekonomik Yarışma**); sunucu takvimi 10 gün boyunca her gün 4 etkinlik (00:00 / 06:00 / 12:00 / 18:00 UTC, 5 saat) içerir.
- **Katıl** (başlangıçtan 1 saat önce açılır), etkinlik boyunca online hareketliliğinden (ticaret, şirket defteri, paylaşım, klan katkısı, şöhret) **puan** topla (0–100) ve **ödülü al**: `ödül = min(ödül, 5.000 $) × (0,5 + puan/200)`. Etkinlik başına bir kez; bitişten sonra 24 saate kadar alınabilir. Canlı / yaklaşan / bitti durumları ve geri sayım gösterilir.

### 💬 Kanallar & Moderasyon
- **6 bölgesel kanal** (Türkiye, Avrupa, Kuzey Amerika, Asya-Pasifik, Orta Doğu & Afrika, Güney Amerika), **grup kanalları** (kendi grubunu kur — en fazla 5; diğer gruplara katıl — en fazla 30 kanal üyeliği), **klan** ve **şirket** kanalları tek ekranda.
- Mesaj geçmişi + **3 saniyelik** yeni mesaj taraması; Enter ile gönder. Yazı kutusu ve odak, yeni mesaj gelince bozulmaz (yalnızca mesaj listesi yerinde tazelenir).
- **Engelle / engeli kaldır:** Engellediğin oyuncunun mesajları kanalda gizlenir; engelliler listesi solda. **Şikâyet** (mesaj / gönderi / profil; saatte en fazla 20) yöneticiye iletilir.
- **Bilinçli sınır:** Canlı sesli odalar bu sürümde yoktur — sesli iletişim Sohbet sekmesindeki sesli mesajlardır (kaydet → gönder → dinle). Gerçek zamanlı ses için WebRTC + TURN altyapısı gerekir; metin kanalları Realtime değil polling ile çalışır.

### 📣 Online Sosyal
- Instory / ViewTube / TikWave gönderilerinin başlığını **online akışa** taşı; diğer oyuncular görür, **beğenir**, **yorum yazar** ve seni **takip eder**.
- "Herkesten" / "Sadece takip ettiklerim" akış filtresi, gönderi başına beğeni sayısı ve yorumlar, sağda **Online Fenomenler** (takipçiye göre) listesi. Gönderiler yalnızca kendi adına yazılabilir (RLS: `author_id = auth.uid()`).

### 🏆 Liderlik Tabloları
- **7 kategori:** En Zengin CEO, En Değerli Şirket, En Yüksek Gelir, En Büyük Fenomen, En Çok Takipçi, En Büyük Medya Patronu, En Başarılı Yatırımcı (online nakit).
- **4 dönem:** Günlük, Haftalık, Aylık, Tüm Zamanlar. Dönemsel tablolar `online_stats` günlük anlık görüntüsüne göre **değişimi (▲/▼)** sıralar; kendi satırın vurgulanır.
- **Sektör payları** (online şirketlerin sektöre göre toplam değeri) ve **Klan Sıralaması** aynı ekranda.

### 👤 Profilim & Güvenli Online Ekonomi
- Profil kartı: oyuncu etiketi (`#XXXXXX`, sohbetteki etiketle aynı), görünen ad, biyografi, ülke kodu, 8 renkten profil rengi; şirket, servet, şöhret, takipçi, medya gücü, başarım, klan.
- **Gizlilik anahtarları:** şirket adı/değeri, servet ve çevrimiçi durum profil kartında ve listelerde gizlenebilir.
- **Online Cüzdan & Yatırım:** Online ekonominin ayrı bir sunucu cüzdanı vardır (başlangıç 50.000 $). Çevrimdışı kaydındaki nakitten online cüzdana **günde en fazla 50.000 $** (tek seferde 100–50.000 $) aktarabilirsin; yatırım geri çekilemez. Yerel kayıt sunucuya yüklenmez; tek köprü budur.
- **Sunucu tarafı doğrulama:** Supabase şeması `docs/ONLINE_ECOSYSTEM_v1.2.sql` (20+ tablo, 40 RPC, RLS politikaları). Tüm para/hisse/ürün/kasa/ödül hareketleri `SECURITY DEFINER` fonksiyonlarda `FOR UPDATE` kilidiyle yapılır; tablolara doğrudan yazma yoktur.

### 🔧 Diğer
- Mevcut tüm v1.0.0 / v1.1.0 özellikleri, sohbet, kayıtlar, Supabase katmanı ve otomatik güncelleme **korundu**; eski kayıtlar uyumlu kalır.
- TR + EN (yeni **~210** metin anahtarı), üç tema (Koyu / Açık / Yüksek Kontrast), Windows + Linux.

### ✅ Testler
- **V12 testi (ağsız):** 182/182 OK — metinler (TR/EN parite), cüzdan & günlük yatırım sınırı, pazar yeri (ilan/teklif/komisyon/işlem/puan), ortak şirketler (kuruluş/hisse/rol/oylama/yatırım/karşı teklif), online klanlar (kasa/hedef/liderlik), etkinlikler (durum/puan/ödül penceresi/formül), kanallar (grup/üyelik/mesaj tamponu/gönderim), moderasyon, online sosyal (takip/beğeni/yorum/RLS), liderlik (7×4), hata metinleri, sürüm senkronu, **tüm Online Dünya ekranlarının gerçek içerikle çizilmesi**, kapı ekranları, kayıt turu uyumu.
- **Canlı RPC/RLS duman testi (gerçek Supabase, iki geçici hesapla):** 61/61 OK — yatırım sınırı, online mağaza, escrow + %5 komisyon, ikinci satın alma reddi, teklif kabulü, hisse devri (yalnızca CEO), oylama, yatırım + seyreltme + karşı teklif, klan kasası/hedef ödülü, etkinlik katıl/ödül/tekrar engeli, kanal RLS, engelleme/şikâyet, online gönderi/takip/beğeni/yorum RLS (başkası adına yazma reddi), liderlik RPC'leri. Test verileri temizlendi.
- **V11:** 85/85 · **V1:** 101/101 · **Duman:** 357/357 · **Casino Pro:** 122/122 · **Sohbet:** 71/71. Tüm testler gerçek oyuncu verisini yedekleyip geri koyar.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.2.0.zip`: `d111c5c029a200bba77cce9fb7db2cc77bf215a58aed6fa271b069a604ea6b87`
**SHA-256** — `CEOCompany_Linux_v1.2.0.zip`: `458b3df45cc553be9370cb6d863c1261306f7f3f8206c842f1dedbadb4829632`
**SHA-256** — `CEOCompany.exe`: `59d2daac0fa673dc1abaaaad45937fa718b452f42a01453ec1ae5bd1061e1485`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `1383bc9fa7e30476a5e65cb9b55caf8e6c1a766d5c9317eba71a79a013ae15c8`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves/` — güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- **Bilinçli sınırlar:** (1) Canlı sesli odalar / WebRTC yoktur (Sohbet'teki sesli mesajlar vardır). (2) Supabase Realtime yoktur; kanallar 3 saniyelik tarama ile yenilenir. (3) Çevrimdışı kayıt sunucuya yüklenmez; online ekonomi ayrı cüzdanla çalışır, tek köprü günlük 50.000 $ sınırlı yatırımdır. (4) Etkinlik takvimi tohumu 10 günlük periyotlar hâlindedir; yeni periyot `docs/ONLINE_SETUP.md` içindeki tek SQL ile üretilir. (5) Linux ikilisi Windows'ta çapraz derlenir; bu ortamda Linux'ta çalıştırma testi yapılamadı. (6) Sunucuda yönetici paneli/otomatik moderasyon yoktur; şikâyetler `content_reports` tablosuna düşer.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.2.0 — “Online Ecosystem”**

**What's new**

- **Online World (new sidebar group: MULTIPLAYER, 10 entries):** Online World hub, Marketplace, Co-owned Companies, Investments, Leaderboards, Online Clans, Events, Channel Chat, Online Social and My Profile. A connection indicator in the top bar (● ONLINE / … / ○ OFFLINE) and dedicated gate screens for offline / no session / connecting / error states with a Retry button; expired sessions (401) refresh automatically.
- **Marketplace:** online store with 5 items bought with your online wallet and stored in your inventory; item and share listings (assets held in escrow until sold, cancel returns them), category filter + search; Buy Now pays instantly and credits the seller minus a 5% fee; make offers (max 4 pending per listing) that the seller can accept or decline; trade history and 1–5 star ratings for the other party. Open listing limit 12; double spending and double buying are impossible (server-side row locks).
- **Co-owned Companies & Investments:** found an online company with $10,000–$5,000,000 seed capital (max 5 per player, 1,000,000 shares); transfer shares by player tag, assign roles (CEO/CFO/COO/Board/Partner/Manager); each company has its own channel and ledger; **share-weighted votes** on Growth (+30% revenue), Hiring (+15%), Dividend, Buyback (+8% price) and CEO bonus (≤10% of treasury; the CEO cannot vote on their own bonus) — >50% yes passes immediately, ≥50% no rejects, after 48h yes>no passes. **Investment offers** ($5,000–$50,000,000 for 1–49% equity): investors accept (new shares issued — dilution) or send a counter offer that the owner accepts or rejects.
- **Online Clans:** found a clan (unique name + 2–4 letter tag) or join from the catalogue; leader/officer/member roles, up to 50 members, levels 1–10; treasury donations from your online wallet (only the leader withdraws; leadership transferable); shared goals (wealth / investment / social / trade, $1,000–$10,000,000, up to 3 active) that pay a 15% reward into the treasury when completed; private clan channel, contribution ranking and clan leaderboard.
- **Online Events:** 8 event kinds (Global Investment Summit, Tech Fair, M&A Week, Grand Trade Fair, Media Festival, Creator Fan Meet, Clan Cup, Economic Race) on a 10-day server calendar (4 events per day, 00:00/06:00/12:00/18:00 UTC, 5 hours each). Join from 1 hour before the start until the end, earn a 0–100 score from your recent online activity (trades, company ledger, posts, clan contribution, fame) and claim `min(reward, 5000) × (0.5 + score/200)` once per event, up to 24 hours after it ends.
- **Channels & moderation:** 6 regional channels, player-created group channels (max 5 created, 30 memberships), clan and company channels; message history plus a 3-second poll for new messages; typing focus is preserved on refresh (only the message list updates). Block/unblock players (their messages are hidden, managed from the left panel) and report messages/posts/profiles (max 20 per hour).
- **Online Social:** share a title from Instory / ViewTube / TikWave to the online feed; other players like, comment and follow; "Everyone" / "Following only" filter; Online Creators ranking. RLS enforces `author_id = auth.uid()`.
- **Leaderboards:** 7 categories (Richest CEO, Most Valuable Company, Highest Revenue, Biggest Creator, Most Followers, Biggest Media Mogul, Best Investor = online cash) × 4 periods (daily / weekly / monthly / all time, period boards rank the delta since the first snapshot); plus sector shares of online companies and the clan leaderboard.
- **My Profile & secure online economy:** player tag (#XXXXXX, same as chat), display name, bio, country code, profile colour, and privacy switches for company, wealth and online status. The online economy uses a separate server-side wallet (starts at $50,000); the only bridge from the offline save is a **daily deposit capped at $50,000** (non-withdrawable). The offline save is never uploaded. All money/share/item/treasury/reward movements run inside server-side `SECURITY DEFINER` RPCs with row locks and RLS; clients never write balances directly.
- **Intentional limits:** (1) no live voice rooms / WebRTC (voice messages in Chat remain); (2) no Supabase Realtime — channels poll every 3 seconds; (3) offline save is not uploaded, only the capped deposit bridges local → online; (4) event seed covers 10-day windows and is renewed with the SQL snippet in `docs/ONLINE_SETUP.md`; (5) the Linux binary is cross-compiled and was not run-tested in this environment; (6) no server-side admin panel/auto-moderation — reports land in `content_reports`.
- **Tests:** V12 182/182 (offline), live RPC/RLS smoke 61/61 (real Supabase, cleaned up afterwards), V11 85/85, V1 101/101, smoke 357/357, Casino Pro 122/122, Chat 71/71. All tests back up and restore real player data. Old saves stay compatible.

**License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
