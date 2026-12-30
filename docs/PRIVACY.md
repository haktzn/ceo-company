# CEO Company — Gizlilik ve Güvenlik / Privacy & Security

Son güncelleme: v1.5.0 (30.12.2026) · Sorumlu: haktzn

Bu belge, CEO Company'nin hangi verileri topladığını, nerede sakladığını, kimlerle paylaştığını ve neyi **asla** yapmadığını açıkça anlatır.

## 1. Özet (kısa)

- Oyun **misafir olarak tamamen çevrimdışı** oynanabilir. Bu durumda hiçbir veri hiçbir sunucuya gönderilmez.
- Kayıt dosyaların yalnızca **senin bilgisayarında** durur ve cihaza + hesaba bağlı imzayla şifrelenir.
- **Arayüz tercihleri (v1.5.0):** tema (Karanlık / Aydınlık / Yılbaşı / Yüksek Kontrast), dil, daraltılmış menü, kategori açık/kapalı durumu, hızlı erişim favorileri, bildirim okundu işaretleri ve pencere modu yalnızca cihazındaki `prefs.cfg` dosyasında tutulur; hiçbiri sunucuya gönderilmez ve kayıt dosyasına/oyun verisine yazılmaz. Yılbaşı teması isteğe bağlıdır; seçilmediğinde kar/ışık dekor katmanı hiç oluşturulmaz.
- Buluta yalnızca sen giriş yaptıysan ve yalnızca küçük kayıtlar gider (skor, geri bildirim, güvenlik günlüğü). **Kayıt dosyanın tamamı buluta yüklenmez.**
- Reklam yok, analitik izleme yok, üçüncü taraflara veri satışı yok.
- **Sosyal medya, kişisel yaşam, gayrimenkul, ihaleler, kendi borsa, enflasyon, telefon ve haber ağı (dünya haberleri) tamamen cihazında çalışır; bu veriler hiçbir sunucuya gönderilmez.** Misafir olarak internet varken oynarsan Supabase'de anonim bir oturum (rastgele kimlik, e-posta yok) açılır; online özellikler bu oturumla çalışır.
- Oyun kamera, kişiler, konum gibi cihaz izinlerine erişmez. **Mikrofona yalnızca Sohbet'te "Ses Kaydet" düğmesine bastığında** erişir; kayıt sen durdurana kadar (en fazla 12 saniye) sürer ve göndermezsen hiçbir yere yüklenmez.

## 2. Oyun çalışırken bilgisayarında neler tutulur?

Konum: `%APPDATA%\Godot\app_userdata\CEO Company\`

| Dosya | İçerik | Amaç |
|---|---|---|
| `saves\<hesap>\<şirket>.json` | Şirket kaydın (şifreli + HMAC imzalı) | İlerlemen kaybolmasın |
| `saves\<hesap>\_deleted\` | Silinen şirket kayıtlarının yedeği | Yanlışlıkla silmeye karşı kurtarma |
| `session.json` | Açık oturum bilgisi (ad, e-posta, sağlayıcı, bulut token'ı) | Oyunu açınca tekrar giriş istememesi |
| `accounts.json` | Yalnızca yerel (çevrimdışı) hesap kullanırsan: e-posta, görünen ad, tuzlanmış şifre özeti | Çevrimdışı giriş |
| `online.cfg` | Supabase bağlantı bilgileri (herkese açık anahtar) | Online özellikler |
| `device.json` | Rastgele üretilmiş cihaz kimliği (donanım bilgisi içermez) | Kayıtların bu cihaza bağlanması |
| `telemetry.json` | Güvenlik olay günlüğü (giriş/çıkış, hile denemesi, kayıt kurcalama) | Güvenlik ve yönetici paneli |
| `feedback.json` | Bu bilgisayardan gönderilen geri bildirimlerin kopyası | Geçmiş listesi |
| `prefs.cfg` | Dil ve tema tercihi | Ayarların hatırlanması |
| Kayıt dosyası (`saves/<hesap>/<şirket>.json`) + `.bak` | Şirket + v1.0.0 sosyal medya, kişisel yaşam, gayrimenkul, ihale, borsa, enflasyon ve telefon verileri (şifreli + imzalı); her kayıtta önceki sağlam sürüm `.bak` olarak tutulur | Otomatik/çökme koruması |
| `chat_read.json` | Sohbet kanallarında son okunan mesaj numaraları (hesap başına) | Okunmamış rozetlerinin hatırlanması |
| `update\` | İndirilen güncelleme paketi (geçici) | Otomatik güncelleme |

Bu dosyaları istediğin an silebilirsin; oyun çalışmıyorken `saves` klasörünü silmek tüm kayıtlarını kaldırır. (Not: imza cihaza bağlı olduğu için kayıt dosyasını başka bilgisayara kopyalamak işe yaramaz.)

## 3. Buluta (Supabase) ne gider?

Supabase (AB'de barındırılan yönetilen veritabanı) yalnızca **giriş yaptıysan** kullanılır:

| Veri | Ne zaman? | İçerik |
|---|---|---|
| Hesap | E-posta, Google veya Discord ile giriş | E-posta adresi, sağlayıcının verdiği görünen ad ve kimlik. Şifren bize hiçbir zaman ulaşmaz. |
| Liderlik tablosu skoru | Skor gönderdiğinde | Şirket adı, şirket değeri, gün sayısı, görünen ad |
| Geri bildirim | "Geri Bildirim Gönder"e bastığında | Konu, mesaj metni, istediğin iletişim bilgisi (isteğe bağlı) |
| Güvenlik olayı | Giriş/çıkış, hile denemesi, kayıt kurcalama | Olay türü, kısa açıklama, görünen ad, cihaz kimliği, zaman |
| Yönetici oyuncu özeti | Giriş sırasında | Görünen ad, sağlayıcı, son görülme, şüphe puanı, gün, şirket değeri |
| Klan bilgisi | Bir klana katıldığında / klanını güncellediğinde | Klan adı, etiketi, açıklaması, renk, seviye, kasa, üye sayısı, klan sahibinin görünen adı (herkese açık klan listesinde görünür) |
| Sohbet profili | Sohbeti ilk açtığında ve yaklaşık 25 saniyede bir | Rastgele oyuncu etiketi (`#XXXXXX`), görünen ad, seçtiğin renk, şirket adı, son görülme zamanı. Diğer girişli oyuncular görür (arkadaş ekleme ve çevrimiçi durumu için). |
| Genel sohbet mesajları | Genel Sohbet'e yazdığında | Gönderen adı/etiketi, mesaj metni veya sesli mesaj dosyası, zaman. **Girişli tüm oyuncular okur.** |
| Direkt mesajlar | Bir arkadaşına DM yazdığında | Gönderen ve alan kimliği, mesaj metni veya sesli mesaj, zaman. Yalnızca gönderen ve alan erişebilir (Supabase Row Level Security). |
| Arkadaşlık kayıtları | İstek gönderdiğinde / kabul ettiğinde | İki hesabın kimliği, isteği gönderen, durum (bekliyor/kabul/red). Yalnızca iki taraf görür. |
| Sesli mesaj dosyası | Ses Kaydet'i kullanıp gönderdiğinde | 16-bit WAV kayıt (mono, ~22 kHz'e indirilmiş), Supabase Storage'daki `chat_voice` klasöründe senin kimliğine ait klasörde; bağlantıyı bilen oynatabilir (tahmin edilemeyen rastgele dosya adı). Mikrofon kaydı cihazından ayrılmaz; yalnızca gönder'e bastığında yüklenir. |
| **Misafir oturumu (v1.3.0)** | Misafir olarak internete bağlıyken: oyun açıldığında, oyun içinde/lobide internet geldiğinde veya "Misafir olarak devam et"e basıldığında (anonim oturum yoksa ya da süresi dolduysa) | Supabase Auth'ta anonim kullanıcı kimliği (rastgele uuid, e-posta/şifre yok) ve oturum token'ları (`session.json`, cihazda). Misafirken yukarıdaki tüm online veriler (profil, cüzdan, ilan, klan, mesaj…) bu anonim kimliğe bağlanır ve diğer oyuncular tarafından `Misafir <ETİKET>` adıyla görülür. Kayıt olunursa (e-posta + şifre) aynı kimlik kalıcı hesaba dönüşür; e-posta adresi ve şifre özeti Supabase Auth'ta saklanır. |
| **Online Ekosistem (v1.2.0) — online profil** | Online Dünya açıkken açılışta, sonra 60 saniyede bir ve Profili Kaydet'te | Oyuncu etiketi (`#XXXXXX`), görünen ad, seçtiğin renk, ülke kodu, biyografi (≤120 karakter), şirket adı/değeri, toplam servet, şöhret, takipçi, medya gücü, gelir, başarım sayısı, klan etiketi ve **gizlilik anahtarların** (şirket / servet / çevrimiçi durum görünsün mü). Girişli tüm oyuncular okur; gizlilik anahtarları kapalıysa ilgili alanlar profil kartında ve listelerde boş gösterilir (sıralamalar yine seni içerir). Ayrıca günlük servet anlık görüntüsü (`online_stats`) dönemsel sıralamaların değişimini hesaplamak için tutulur. |
| Online cüzdan ve envanter | Online mağaza, para yatırma, pazar yeri işlemleri | Sunucu tarafı online bakiye (`online_accounts.cash`, günlük yatırım toplamı) ve online ürün envanteri (`online_inventory`). **Yalnızca sen okuyabilirsin** (RLS). Çevrimdışı kayıt dosyan (`saves/`) sunucuya yüklenmez; tek köprü günlük en fazla 50.000 $ yatırımdır. |
| Pazar yeri ilanları, teklifler, işlemler | İlan açtığında, teklif verdiğinde/yanıtladığında, satın aldığında, puanladığında | İlan başlığı, açıklama, fiyat, ürün/hisse bilgisi, satıcı/alıcı kimliği, komisyon, 1–5 yıldız puanın, zaman. Girişli oyuncular ilanları ve işlem kayıtlarını görür (kimlikler oyuncu etiketiyle gösterilir). |
| Ortak şirketler, ortaklar, oylamalar, yatırımlar | Şirket kurduğunda, hisse devrettiğinde, öneri açtığında, oy verdiğinde, yatırım teklifi verdiğinde/yanıtladığında | Şirket adı, sektör, kasa, gelir, hisse fiyatı, ortakların kimliği/hisse adedi/rolü (CEO, CFO…), öneriler ve oy tercihleri (hisse adediyle), şirket defteri, yatırım teklifleri ve karşı teklifler. Girişli oyuncular okur; değişiklikler yalnızca sunucu fonksiyonlarıyla yapılır. |
| Online klanlar | Klan kurduğunda/katıldığında, bağış/hedef katkısı, liderlik devri | Klan adı, etiketi, açıklaması, rengi, seviyesi, kasası, üye listesi (görünen ad, rol, katkı), hedefler ve ilerleme. Girişli oyuncular okur. |
| Kanal mesajları | Bölgesel / grup / klan / şirket kanalına yazdığında | Gönderen kimliği, o anda görünen adın ve rengin, mesaj metni (≤500 karakter), zaman. Kanal kuralları gereği yalnızca o kanala erişebilen oyuncular okur (`world_can_read`: bölgesel kanallar herkese açık; grup/klan/şirket kanalları yalnızca üyelere). Kendi mesajını silebilirsin. |
| Online sosyal gönderileri | Online akışta paylaştığında, beğendiğinde, yorum yazdığında, takip ettiğinde | Gönderi başlığı/açıklaması, platform (Instory/ViewTube/TikWave), beğeni ve yorumlar, takip ilişkisi. Girişli oyuncular okur; yalnızca kendi adına yazabilirsin (RLS `auth.uid()`). |
| Engelleme ve şikâyet | Bir oyuncuyu engellediğinde / içerik şikâyet ettiğinde | Engellediğin oyuncunun kimliği (**yalnızca sen** görürsün; engellenen kişiye bildirilmez, mesajları sana gizlenir), şikâyet türü/hedefi/nedeni ve zaman (**yalnızca yönetici** okur; saatte en fazla 20). |
| Online etkinlik katılımı | Etkinliğe katıldığında / ödül aldığında | Etkinlik kimliği, puanın (0–100), ödül tutarı, alınıp alınmadığı, zaman. |
| **Sesli arama (v1.4.0)** | Bir arkadaşını aradığında / aramayı kabul ettiğinde | Arama sinyalleri (arama / kabul / ret / kapat ve rastgele arama kimliği) DM kanalına küçük mesaj satırları olarak yazılır (yalnız iki taraf okur). **Ses, Supabase Realtime WebSocket kanalı üzerinden iki taraf arasında doğrudan akar; sunucuda kaydedilmez, saklanmaz.** Mikrofon yalnız arama sırasında ve yalnız "Sessize al" kapalıyken kullanılır; ~0,65 sn'lik parçalar hâlinde karşı tarafa gönderilir, sessiz parçalar gönderilmez. |
| **Klan üyesi desteği (v1.4.0)** | Online klan üyesine günlük destek gönderdiğinde | Destekleyen/hedef kimliği, klan, gün (`online_clan_supports`). Online klan üyeleri görür (günde bir kuralı için). |
| **Genel ayarlar (v1.4.0)** | Yönetici kumarhane oranlarını / borsa müdahalesini yayınladığında | Kumarhane oranları (`game_config`) ve borsa müdahale kaydı (hisse, yüzde, not, yönetici e-postası, zaman) — girişli tüm oyuncular okur; yalnız yönetici hesabı yazabilir. |

**Sohbet gizliliği:** Genel Sohbet herkese açıktır; oraya kişisel bilgi yazma. Direkt mesajlar ve arkadaşlık istekleri yalnızca ilgili iki hesap tarafından okunabilir; sunucu kuralları (RLS) başka bir hesabın bu mesajları okumasını, silmesini veya başkası adına yazmasını engeller. Misafir ve yerel hesaplar sohbeti kullanamaz.

**Misafir + online (v1.3.0):** misafir olarak internete bağlıyken oynadığında Supabase'de **otomatik olarak anonim bir oturum** açılır (rastgele kullanıcı kimliği; e-posta/şifre yok, Google/Discord hesabı gerekmez). Bu misafir oturumu kayıtlı oyuncularla **aynı** online dünyaya erişir: global liderlik tabloları, profiller, sohbet (genel, arkadaşlık, direkt mesaj, sesli mesaj), kanallar, klanlar, etkinlikler, pazar yeri, online sosyal ve engelleme/şikâyet. Misafir oyuncu diğer oyuncular tarafından **`Misafir <ETİKET>`** adıyla görülür (etiket anonim kimliğin ilk 6 karakteridir) ve sen de onları görürsün. Misafir oyuncunun verileri yukarıdaki tablodaki kurallarla aynı şekilde işlenir (online cüzdan, envanter, ilanlar, klan üyeliği, mesajlar vb.). Misafir hesabı, Profilim'de e-posta + şifre belirleyerek **kalıcı hesaba dönüştürülebilir**: aynı kullanıcı kimliği korunur, online verilerin ve bu cihazdaki şirket kayıtlarının yeni hesaba aktarılır. Çevrimdışıyken (internet yokken) misafir hiçbir bulut verisi göndermez; tek oyunculu tüm özellikler ve kayıtlar cihazda çalışır. İstemezsen Ayarlar → Online'dan Supabase bağlantısını temizleyip tamamen çevrimdışı oynayabilirsin (o zaman anonim oturum da açılmaz).

Gönderilmeyenler: kayıt dosyanın tamamı, kayıt dosyalarındaki ayrıntılar, Steam/Google/Discord şifreleri (OAuth ile yalnızca kimlik doğrulama yapılır), rehber, konum, cihaz donanım bilgisi, reklam kimliği.

Giriş yaparken Google/Discord OAuth akışı kullanılır: kimlik bilgilerin doğrudan ilgili sağlayıcının sayfasında doğrulanır, oyuna yalnızca "bu kişi şu e-posta ile doğrulandı" bilgisi döner.

## 4. Neyi asla yapmayız?

- Reklam göstermeyiz, reklam kimliği toplamayız.
- Üçüncü taraf analitik/izleme kodu çalıştırmayız.
- Verilerini satmayız, kiralamayız, pazarlama amacıyla paylaşmayız.
- Oyun içi bağış düğmesi yalnızca tarayıcıda `https://buymeacoffee.com/ceocompany` sayfasını açar; başka bir adres açmaz, seni izlemez.
- Senden şifre, kart bilgisi veya kimlik belgesi istemeyiz.

## 5. Güvenlik önlemleri

- **Kayıt dosyaları:** AES benzeri XOR + base64 gizleme ve cihaz + hesap kimliğine bağlı HMAC-SHA256 imzası. Başka cihaza kopyalanan veya değiştirilen kayıt açılmaz ve "kurcalama" olayı olarak kaydedilir.
- **Oturum:** Supabase erişim token'ı açılışta sessizce yenilenir; bulut oturumu düşse bile yerel oturum ve şirket kayıtların korunur.
- **Güncellemeler:** Yalnızca resmi kaynaktan indirilir, SHA-256 ile doğrulanır; doğrulanmayan paket çalıştırılmaz. Güncelleme öncesi ilerlemen otomatik kaydedilir.
- **Yönetici erişimi:** Yönetici paneli yalnızca yetkili hesapla veya PIN ile açılır; PIN varsayılan olarak kapalıdır ve değiştirilebilir.
- **Yetki minimalliği:** Oyun yönetici olarak çalışmaya ihtiyaç duymaz, Windows kayıt defterine veya sistem klasörlerine yazmaz; tüm verisi kullanıcının `%APPDATA%` klasöründedir.
- **Sesli arama (v1.4.0):** Ses, Supabase Realtime Broadcast (WebSocket) üzerinden iki taraf arasında doğrudan taşınır, sunucuda dosya/veri olarak saklanmaz; yalnız arkadaş listendeki oyuncular aranabilir ve sinyaller DM kanalının RLS kurallarıyla korunur. Mikrofon kaydı yalnız arama sırasında ve "Sessize al" kapalıyken akar; arama kapanınca durur. Yönetici genel ayarları (`game_config`, `market_shocks`) yalnız yönetici hesabıyla yazılabilir (sunucu JWT e-postasını doğrular); diğer oyuncular yalnız okur.
- **Misafir hesapları (v1.3.0):** Misafir oturumu bir Supabase *anonim* kullanıcısıdır ve sunucuda kayıtlı oyuncularla aynı `authenticated` rolüyle çalışır; aynı RLS politikaları, aynı satır kilitleri ve aynı oran sınırları (ör. saatte 20 şikâyet, 12 açık ilan, günlük 50.000 $ yatırım, anonim giriş saatlik IP limiti) misafirler için de geçerlidir. Başka bir oyuncu adına yazma, üye olmadığı özel kanalı okuma veya başka bakiyeye dokunma misafir oturumunda da reddedilir. Misafir ilerlemesini kalıcı hesaba aktardığında aynı kullanıcı kimliği korunur ve cihazdaki şirket kayıtları yeni hesap için yeniden imzalanır; eski misafir kopyası bırakılmaz.
- **Online Ekosistem (v1.2.0):** Tüm para, hisse, ürün, kasa ve ödül hareketleri sunucudaki `SECURITY DEFINER` fonksiyonlarda satır kilidiyle (`FOR UPDATE`) yapılır; istemci bakiyeye doğrudan yazamaz (tablolarda yalnızca `select` politikası vardır). Doğrudan yazılabilen tek şeyler kendi adına kanal mesajı, online gönderi, beğeni, yorum ve takiptir; Row Level Security `auth.uid()` dışına yazmayı reddeder (ör. başka oyuncu adına gönderi açılamaz). Engelleme listesi yalnızca engelleyene, şikâyetler yalnızca yöneticiye görünür. Kanal okuma yetkisi `world_can_read` ile üyelik/özel kanal ayrımına göre denetlenir.
- **Sohbet:** Mesajlar ve arkadaşlıklar Supabase Row Level Security ile korunur: kullanıcı yalnızca `auth.uid()` = kendi kimliğiyle yazabilir; DM satırları yalnızca gönderen/alıcı tarafından okunur ve DM yalnızca kanal adı iki tarafın kimliğiyle birebir eşleşiyorsa ve taraflar arkadaşsa eklenebilir. Ses dosyaları yalnızca kullanıcının kendi kimlik klasörüne yüklenebilir. Mesajlar gönderen tarafından (veya yönetici tarafından) silinebilir.

## 6. Hakların

- Hesapla ilişkili bulut verilerinin (skor, geri bildirim, güvenlik kayıtları, sohbet profili, mesajlar, arkadaşlıklar, sesli mesaj dosyaları, **online profil, online cüzdan/envanter, pazar yeri ilan ve işlemleri, ortak şirket kayıtları, online klan üyeliği, kanal mesajları, online gönderi/beğeni/yorum/takip, engelleme ve şikâyet kayıtları**) silinmesini isteyebilirsin: oyun içi **Geri Bildirim** ekranından "verilerimin silinmesini istiyorum" yazman yeterli.
- Sohbette kendi mesajlarını silebilirsin (sunucu tarafında gönderen silme yetkisi vardır); genel sohbette uygunsuz bir mesaj görürsen Geri Bildirim ekranından bildir.
- İnternet bağlantın yokken de oyunun tamamına (çok oyunculu özellikler hariç) erişebilirsin.

## 7. Değişiklikler

Bu belge her sürümde güncellenebilir; önemli değişiklikler sürüm notlarında duyurulur.

---

# English (short)

**What stays on your PC:** save files (encrypted + HMAC-signed, bound to your device and account), session info, optional local account hash, device ID (random, no hardware data), security log, preferences. You can delete them anytime from `%APPDATA%\Godot\app_userdata\CEO Company\`.

**v1.4.0 additions:** **Voice calls** — call signals (call / accept / decline / hang-up + random call id) are small DM rows readable only by the two friends; **audio itself travels directly between the two peers over a Supabase Realtime WebSocket channel and is never recorded or stored on the server**; the microphone is used only during an active call and only while not muted (sent as ~0.65 s chunks; silent chunks are skipped). **Clan support** — who supported whom, clan and day (`online_clan_supports`), visible to clan members. **Global settings** — admin casino odds (`game_config`) and market interventions (`market_shocks`, including the admin e-mail and time) are readable by signed-in players; only the admin account (verified server-side from the JWT e-mail) can write them. Player records (`players`) are now refreshed every 45 s while playing and guests get their own `sb_<uuid>` row.

**What goes to the cloud (whenever you are online — you sign in, or you play as a guest with internet):** account info from your e-mail/Google/Discord sign-in (your password never reaches us) **or, for guests, an anonymous user id (no e-mail/password)**; leaderboard scores (company name, value, day, display name); feedback you submit; security events (login/logout, cheat attempts, save tampering); and, since v1.2.0, the Online Ecosystem data described above (online profile, wallet/inventory, marketplace listings and trades, co-owned company records, clan membership, channel messages, online posts/likes/comments/follows, blocks and reports). **Guests are full members of the same online world as registered players**: they are visible to others as `Guest <TAG>`, see everyone on leaderboards and profiles, join chat, friends/DMs, clans, events and the marketplace. If you open Chat: chat profile (display name, random `#XXXXXX` tag, colour, company, last-seen time), friends, messages and voice-message WAV files. **General Chat is public to all online players; direct messages and friend requests are readable only by the two accounts involved (enforced by Supabase Row Level Security).** The microphone is used only while you record a voice message (max 12 seconds); nothing is uploaded until you press send. A guest can turn the anonymous account into a permanent e-mail+password account from the profile screen: the same user id is kept, online data and the company saves on this device move with it. When offline, nothing is sent and all single-player features work. **Your full save file is never uploaded.**

**What we never do:** ads, ad IDs, third-party analytics/tracking, selling or renting your data. The in-game donate button only opens `https://buymeacoffee.com/ceocompany` in your browser.

**Updates** are downloaded from the official source only and verified with SHA-256 before use. The game runs without administrator rights and stores everything in `%APPDATA%`.

**Your rights:** request deletion of your cloud data via the in-game Feedback screen. The whole game is playable offline as a guest.

Responsible: haktzn · Contact: in-game **Feedback** screen or [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany)
