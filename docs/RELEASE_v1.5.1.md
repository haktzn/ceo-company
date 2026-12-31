# CEO Company v1.5.1 — Windows + Linux (64-bit) · Düzeltme: Online Dünya "bağlanılıyor" ekranında takılı kalıyordu

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.5.1**, v1.5.0'ın ardından bildirilen online kilitlenmesini düzeltir: oyunu açtığında oturumunun erişim belirteci (access token) süresi dolmuşsa, Online Dünya, Pazar Yeri, Klanlar, Liderlik Tabloları, Online Sosyal ve Sohbet **"Online dünyaya bağlanılıyor" ekranında sonsuza kadar kalıyordu**. Artık belirteç sessizce yenilenir ve bağlantı kendiliğinden kurulur. Sunucu/şema değişikliği yoktur; yalnız istemci düzeltmesidir.

## Sorun neydi?

- Google/Discord/e-posta ile giriş yapan bir oyuncunun erişim belirteci 1 saat sonra dolar. Oyun her açılışta bunu arka planda sessizce yeniler (`refresh`).
- Eski kodda Online Dünya ilk isteklerini **henüz yenilenmemiş eski belirteçle** gönderiyor, sunucudan **401** alıyor ve oturumu "bağlanılıyor" durumuna alıp bırakıyordu. Token yenileme biraz sonra başarıyla tamamlansa bile **hiçbir şey Online oturumunu yeniden başlatmıyordu** → tüm online ekranlar kalıcı olarak "Online dünyaya bağlanılıyor" kapısında kalıyordu (üst bardaki bağlantı göstergesi de "…" olarak takılı kalıyordu).
- Ek olarak: arka arkaya gelen 401'ler ikinci bir yenileme isteği gönderip (Supabase refresh token'ları tek kullanımlıktır) oturumun tamamen düşmesine yol açabiliyordu; oturumu tamamen düşmüş kayıtlı bir hesapta ise sonsuz "bağlanılıyor" yerine artık **"Giriş gerekli"** kapısı (Misafir olarak devam et / Giriş yap) gösteriliyor.

## Bu sürümdeki düzeltmeler

- **Token yenilenince Online Dünya ve Sohbet hemen uyanır.** Sessiz yenileme tamamlandığında `Online` ve (hazır değilse) `Chat` oturumları yeniden başlatılır; açık online sekmeleri kendiliğinden içeriğe geçer.
- **Otomatik kurtarma zamanlayıcısı:** 401 alan Online oturumu artık yeniden deneme zamanı planlar (1,5 sn → 3 → 6 → 12 sn artan bekleme). Yenileme yanıtı gecikse veya kaçsa bile oturum en geç 12 sn içinde yeniden denenir; 401 yüzünden "bağlanılıyor"da kilitlenme olmaz.
- **Tek yenileme isteği:** Yenileme yoldayken ikinci bir refresh isteği gönderilmez (tek kullanımlık refresh token korunur, oturum kazara düşmez).
- **Ölü oturumda net kapı:** Refresh token da geçersizse (sunucuda oturum sonlandırılmış) bulut oturumu temizlenir; kayıtlı hesap sonsuz "bağlanılıyor" yerine giriş kapısını görür ("Giriş yap" / "Misafir olarak devam et"). Üst barda yanıltıcı "…" gösterilmez. Yerel oturum ve şirket kayıtları korunur.
- **Misafir davranışı değişmedi:** İnternetli misafir yine otomatik anonim oturumla online dünyaya katılır (v1.3.0).
- **Testler gerçek tercihlerden bağımsız:** V14/V142/V151 testleri başlarken oyuncunun `prefs.cfg` dosyasını yedekleyip taze tercihlerle başlar (daraltılmış menü / kapanmış kategoriler menü kaydırma testini bozmaz), sonda aynen geri koyar.
- v1.5.0 "Arayüz & Tasarım Yenileme" özelliklerinin tamamı (temalar, katlanabilir menü, Ctrl+K arama, bildirim merkezi, yeni ana sayfa, animasyonlar) değişmeden geçerli.

### ✅ Testler
- **V151 testi (ağsız, yeni):** 28/28 OK — sürüm senkronu (dört dosya + BOM), kapı durumları (ölü oturum → giriş, canlı oturum → bağlanılıyor/içerik, hata, çevrimdışı, misafir yolları), `_recover_auth` zamanlayıcısı + artan bekleme (3 → 6 → 12 sn tavan), eşzamanlı ikinci refresh engeli, refresh başarısında Online/Chat uyanması + `online_state_changed`, refresh 400'ünde oturumun temizlenmesi ve kapının "giriş"e dönmesi.
- **Canlı doğrulama (gerçek Supabase, geçici hesap):** açılışta geçersiz/süresi dolmuş access token + geçerli refresh token → oturum ~6 sn içinde "ready" (token yenilendi); oturum açıkken belirteç geçersizleştirilince 401 → yenileme → ~6 sn içinde tekrar "ready"; refresh token da geçersizse kapı "login" (sonsuz "connecting" değil). Geçici test hesabı silindi.
- **Mevcut testler:** Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71 · V1 101/101 · V11 85/85 · V12 182/182 · V13 149/149 · V14 173/173 · V142 93/93.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.5.1.zip`: `49f74bd53e18d41eec0d401543e6f0204e468fc1560a1ea6168e267d8f9d046f`
**SHA-256** — `CEOCompany_Linux_v1.5.1.zip`: `7ca826c01d5620149af142035d514e338ce843ab7102a453e8d04c9a77148b3e`
**SHA-256** — `CEOCompany.exe`: `83263f17b7db1dbd16930be3c930facf84959e4ae5ef6b0f0c1a3cc6d347a396`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `dd00e3b94c614f22a98cc71479dabec127a26cb587c9ff97e228083b12396b03`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur. Tema/menü tercihleri `prefs.cfg` içinde tutulur ve kayıtlardan bağımsızdır.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur (1.5.0 kullanıyorsan bir sonraki açılışta 1.5.1'e otomatik geçer); Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Sorun devam ederse: Ayarlar → Online'dan bağlantıyı kontrol et; Online Dünya'daki "Tekrar dene" düğmesi oturumu yeniden başlatır.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.5.1 — Fix: Online World stuck on the "Connecting to the online world" screen**

- **Root cause:** for players signed in with Google/Discord/e-mail, the 1-hour access token expires. On launch the game silently refreshes it in the background, but the old code sent the first Online World requests with the **stale token**, received **401**, and left the session in "connecting" — nothing ever restarted it once the refresh completed. Online World, Marketplace, Clans, Leaderboards, Online Social and Chat stayed on the "Connecting to the online world" gate forever (the top-bar indicator froze at "…").
- **Fix:** a completed silent refresh now immediately wakes Online (and Chat if needed) and notifies listeners; a 401 schedules an automatic retry with backoff (1.5 → 3 → 6 → 12 s cap) so the session recovers even if the refresh response is late; only one refresh request can be in flight at a time (single-use refresh tokens are protected); if the refresh token itself is invalid, the dead cloud session is cleared and a registered account sees the sign-in gate (Sign in / Continue as guest) instead of an endless "connecting" gate — local session and company saves are kept. Guest behaviour is unchanged.
- **Tests:** new offline V151 28/28 (version sync, gate states, recovery timer + backoff cap, single-refresh guard, refresh-success wake-up, dead-session gate). Live check against the real Supabase with a temporary account: expired/invalid access token at launch → ready in ~6 s after refresh; mid-session 401 → ready again in ~6 s; invalid refresh token → "login" gate; temporary account deleted. Existing suites: Smoke 357, Casino Pro 122, Chat 71, V1 101, V11 85, V12 182, V13 149, V14 173, V142 93 — all green.
- All v1.5.0 UI refresh features (themes, collapsible sidebar, Ctrl+K search, notification center, new dashboard, animations) are unchanged. No server/schema changes.
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
