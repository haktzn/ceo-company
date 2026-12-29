# CEO Company — Gizlilik ve Güvenlik / Privacy & Security

Son güncelleme: v1.0.0 (29.12.2026) · Sorumlu: haktzn

Bu belge, CEO Company'nin hangi verileri topladığını, nerede sakladığını, kimlerle paylaştığını ve neyi **asla** yapmadığını açıkça anlatır.

## 1. Özet (kısa)

- Oyun **misafir olarak tamamen çevrimdışı** oynanabilir. Bu durumda hiçbir veri hiçbir sunucuya gönderilmez.
- Kayıt dosyaların yalnızca **senin bilgisayarında** durur ve cihaza + hesaba bağlı imzayla şifrelenir.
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

**Sohbet gizliliği:** Genel Sohbet herkese açıktır; oraya kişisel bilgi yazma. Direkt mesajlar ve arkadaşlık istekleri yalnızca ilgili iki hesap tarafından okunabilir; sunucu kuralları (RLS) başka bir hesabın bu mesajları okumasını, silmesini veya başkası adına yazmasını engeller. Misafir ve yerel hesaplar sohbeti kullanamaz.

**Misafir + online:** misafir olarak internet varken oynadığında Supabase'de anonim bir oturum açılır (rastgele kullanıcı kimliği, e-posta/şifre yok). Bu oturumla sohbet, liderlik tablosu ve oyuncu haberleri çalışır; anonim kullanıcı da diğer oyuncular tarafından görülebilir. İstemezsen Ayarlar → Online'dan Supabase bağlantısını temizleyip tamamen çevrimdışı oynayabilirsin.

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
- **Sohbet:** Mesajlar ve arkadaşlıklar Supabase Row Level Security ile korunur: kullanıcı yalnızca `auth.uid()` = kendi kimliğiyle yazabilir; DM satırları yalnızca gönderen/alıcı tarafından okunur ve DM yalnızca kanal adı iki tarafın kimliğiyle birebir eşleşiyorsa ve taraflar arkadaşsa eklenebilir. Ses dosyaları yalnızca kullanıcının kendi kimlik klasörüne yüklenebilir. Mesajlar gönderen tarafından (veya yönetici tarafından) silinebilir.

## 6. Hakların

- Hesapla ilişkili bulut verilerinin (skor, geri bildirim, güvenlik kayıtları, sohbet profili, mesajlar, arkadaşlıklar, sesli mesaj dosyaları) silinmesini isteyebilirsin: oyun içi **Geri Bildirim** ekranından "verilerimin silinmesini istiyorum" yazman yeterli.
- Sohbette kendi mesajlarını silebilirsin (sunucu tarafında gönderen silme yetkisi vardır); genel sohbette uygunsuz bir mesaj görürsen Geri Bildirim ekranından bildir.
- İnternet bağlantın yokken de oyunun tamamına (çok oyunculu özellikler hariç) erişebilirsin.

## 7. Değişiklikler

Bu belge her sürümde güncellenebilir; önemli değişiklikler sürüm notlarında duyurulur.

---

# English (short)

**What stays on your PC:** save files (encrypted + HMAC-signed, bound to your device and account), session info, optional local account hash, device ID (random, no hardware data), security log, preferences. You can delete them anytime from `%APPDATA%\Godot\app_userdata\CEO Company\`.

**What goes to the cloud (only if you sign in):** account info from your e-mail/Google/Discord sign-in (your password never reaches us), leaderboard score (company name, value, day, display name), feedback you submit, security events (login/logout, cheat attempts, save tampering), and — if you open Chat — your chat profile (display name, random `#XXXXXX` tag, colour, company, last-seen time), friends, messages and voice-message WAV files. **General Chat is public to all signed-in players; direct messages and friend requests are readable only by the two accounts involved (enforced by Supabase Row Level Security).** The microphone is used only while you record a voice message (max 12 seconds); nothing is uploaded until you press send. Guest and local accounts cannot use chat. **Your full save file is never uploaded.**

**What we never do:** ads, ad IDs, third-party analytics/tracking, selling or renting your data. The in-game donate button only opens `https://buymeacoffee.com/ceocompany` in your browser.

**Updates** are downloaded from the official source only and verified with SHA-256 before use. The game runs without administrator rights and stores everything in `%APPDATA%`.

**Your rights:** request deletion of your cloud data via the in-game Feedback screen. The whole game is playable offline as a guest.

Responsible: haktzn · Contact: in-game **Feedback** screen or [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany)
