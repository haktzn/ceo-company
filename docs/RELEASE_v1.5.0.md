# CEO Company v1.5.0 — Windows + Linux (64-bit) · Arayüz & Tasarım Yenileme

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.5.0 "Arayüz Yenileme"**, oyunun görsel kimliğini ve menü sistemini baştan düzenler: giriş ekranından ana sayfaya, katlanabilir sol menüden kategorilere, üç ana temaya (Dark / Light / Christmas) ve kategorili bildirim merkezine kadar. Oyun mekanikleri, kayıtlar, Supabase/online sistem ve mevcut özelliklerin tamamı korunur.

## Yeni tasarım dili

- **Renk ve yüzeyler:** daha yuvarlak kartlar, derin gölgeliler, cam hissi veren paneller, yüksek kontrastlı metinler, net hiyerarşi.
- **Dark Mode:** siyah/antrasit zemin + **neon yeşil** vurgular, parlayan aktif öğeler.
- **Light Mode:** beyaz/açık gri yüzeyler, koyu metin, **canlı yeşil** vurgular, belirgin sınırlar (soluk değil).
- **Christmas Mode (isteğe bağlı):** kırmızı / çam yeşili / altın / beyaz palet; yağan kar taneleri, üstte ışıklı süs dizisi, çam ağaçları, hediye kutuları, parıltılar; giriş ekranı şehri sıcak kırmızı-altın tonlara bürünür. Fare girişini **engellemez**, metin/butonları kapatmaz, yalnızca istendiğinde açılır. **Yüksek Kontrast** erişilebilirlik teması korunur.

## Sol menü: katlanabilir, kategorili, aranabilir

- **Katlan / genişlet (Ctrl+B):** açıkken 262 px (ikon + ad), kapalıyken 76 px (yalnız ortalanmış ikonlar + açıklama balonu). Tercih `prefs.cfg [ui] sidebar_collapsed` olarak hatırlanır.
- **Dinamik çalışma alanı:** menü daralınca içerik alanı animasyonla genişler; kartlar, grafikler ve tablolar yeni genişliğe uyum sağlar. Geri açılınca eski yerleşime döner.
- **7 kategori (katlanır):** Ana Sayfa · Şirket Yönetimi · Finans & Piyasa · Sosyal & Medya · Kişisel Yaşam & Eğlence · Online & Topluluk · Sistem. Açık/kapalı durum hatırlanır; açık olan sayfanın kategorisi gizlenmez.
- **Hızlı Erişim (favoriler):** üst bardaki **☆ / ★** düğmesiyle sayfayı sabitle; menünün üstünde HIZLI ERİŞİM bölümünde tek tıkla aç.
- **Ctrl+K sayfa arama:** sayfa adına göre anında arama (TR/EN), ↑ ↓ gezme, Enter ile açma, Esc ile kapatma; eşleşme yoksa açık boş durum mesajı.
- **Bütünlük:** 52 menü girişinin tamamı korunur, tekrar eden bağlantı yoktur, Online Dünya'nın 10 girişli grubu (v1.2 testi) aynen durur; hiçbir özellik kaldırılmadı.

## Yeni ana sayfa

- **Tıklanabilir KPI kartları:** Toplam servet (Finans), Şirket değeri (Borsa), Günlük net (Finans), İtibar (Şirket merkezi).
- **Hızlı İşlemler:** İşletmeler, Borsa, Banka, Ekip, Sohbet, Online Dünya, Pazar Yeri, Kişisel Yaşam.
- **Canlı Akış:** bekleyen olay kararları + son banka/nakit hareketleri.
- **Piyasa & Dünya Haberleri**, **Piyasa Özeti** (yükselen/düşen + döngü), **Online Dünyası** (bağlantı durumu, ilk 3 liderlik satırı, Online Dünyaya Git).
- **🎄 Yılbaşı Etkinliği kartı** yalnızca Christmas temasında görünür; Günlük Görevler'e götürür.
- Mevcut danışman, risk uyarısı, görevler, etkinlikler ve diğer paneller korunur.

## Bildirim merkezi

- Üst bardaki **🔔** düğmesi okunmamış sayısını gösterir; sağdan açılan panelde sekmeler: **Tümü · Şirket · Finans · Online · Olaylar · Başarımlar · Dünya**.
- Her bildirim ilgili sayfaya **Aç →** düğmesiyle gider; **Tümünü okundu say** desteklenir; okundu anahtarları `prefs.cfg` içinde saklanır. Bekleyen olay kartları (seçenekli) ayrıca sağ altta görünmeye devam eder.

## Giriş / kayıt deneyimi

- Şifre alanında **Göster / Gizle** düğmesi.
- Marka alanında çevrimiçi/çevrimdışı durum rozeti, tema düğmesi, özellik listesi ve modern tipografi.
- Yüklenme sırasında "Bağlanıyor…" metni + ilerleme çubuğu; hata/başarı mesajları belirgin kutuda.
- Google, Discord, misafir girişi, kayıtlı oyunlara erişim, yeni oyun/devam, Supabase ayarları ve hesap bağlama akışı korunur.
- Dar pencerelerde kenar boşlukları, sütun genişlikleri ve başlık boyutu küçülür; taşma olmaz.

## Animasyonlar ve geri bildirim

- Sayfa geçişlerinde yumuşak belirme, kart/düğme hover parlaması, menü daralma/genişleme tween'i, toast bildirimlerinde belirme + hafif büyüme, olay bildirimlerinde süzülme, seçili menüde parlama.
- Christmas dekor katmanı (`SnowLayer`) tamamen prosedüreldir (dosya yok), yalnızca christmas temasında çalışır ve `mouse_filter = IGNORE` ile girişi engellemez.
- Dar pencerelerde üst bar: şirket adı kısalır, ikincil göstergeler (kâr / değer / telefon / F1) sığmazsa gizlenir; ilgili özellikler sayfa ve kısayollardan erişilebilir kalır.

## Korunanlar ve bilinçli sınırlar

- Oyun mekanikleri, kayıt formatı, Supabase şeması/RLS, online sistem (profiller, arkadaşlar, sohbet, DM, klanlar, liderlik, pazar, etkinlikler) **değişmedi**; yeni SQL gerekmez.
- Tema yalnızca görsel tercihtir: `prefs.cfg` içinde tutulur, `Game.state`/kayda yazılmaz.
- Mevcut tüm testler ve yeni V142 testi yeşildir (aşağıya bakın).
- **Sınırlar:** Christmas efektleri 2B prosedürel çizimdir (gerçek 3B parçacık motoru değil); mobil düzen masaüstü penceresinin daraltılmış halleriyle test edilmiştir, ayrı bir mobil cihaz/port yoktur; Linux ikilisi bu ortamda çalıştırılamadığı için yalnız export + ortak PCK doğrulanmıştır.

### ✅ Testler
- **V142 testi (ağsız, yeni):** 93/93 OK — temalar + kontrast oranları, SnowLayer, TR/EN metinler, giriş ekranı (şifre göster/gizle, durum, özellikler, christmas arka planı), NAV bütünlüğü (52 giriş, 7 kategori, 10'lu Online Dünya grubu), menü daralt/genişlet + çalışma alanı genişliği + `prefs.cfg` kalıcılığı, kategori katlama, favoriler/hızlı erişim, Ctrl+K arama, kategorili bildirim merkezi + okundu, tema değişiminde verinin değişmemesi, yeni ana sayfa KPI kartları + christmas kartı, Ayarlar'da dört tema.
- **Mevcut testler:** Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71 · V1 101/101 · V11 85/85 · V12 182/182 · V13 149/149 · V14 173/173.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.5.0.zip`: `ca196738347b6432b8a2247a22316e1d67caba30463dade59dca1b1be61d3e26`
**SHA-256** — `CEOCompany_Linux_v1.5.0.zip`: `d5a93b98a75cb2673c032bc5141a0695b48995efb198430cf2f300c844976277`
**SHA-256** — `CEOCompany.exe`: `acd8e5693f5bad3923ebec8bb7d885a96e0f238a146bc026c2c3a991943637b7`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `efd309e4de1ec69ef96768ca355b5208d459d8443a4f326e3379258939063be6`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur. Tema/menü tercihleri `prefs.cfg` içinde tutulur ve kayıtlardan bağımsızdır.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur; Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.5.0 — UI & Design Refresh**

- **Design language:** rounder cards, deeper shadows, glass-like surfaces, stronger typography and hierarchy. **Dark** = near-black/anthracite with neon-green accents; **Light** = white/light-gray with dark text and vivid green accents; **Christmas** (optional) = red / pine green / gold / white with falling snowflakes, lit garlands, pine trees, gift boxes and sparkles — it never blocks the mouse or covers buttons, and is only enabled when you choose it. **High Contrast** remains available.
- **Collapsible left sidebar (Ctrl+B):** 262 px with icon + label, 76 px icon-only with tooltips (preference saved in `prefs.cfg`). The workspace expands with an animation when collapsed and returns when expanded. Seven collapsible categories: Home, Company Management, Finance & Market, Social & Media, Personal Life & Fun, Online & Community, System. All 52 entries are preserved (no duplicates; the 10-entry Online World group is intact).
- **Quick Access / favorites:** pin the current page with the ☆ / ★ button in the top bar; pinned pages appear in a QUICK ACCESS section at the top of the sidebar.
- **Ctrl+K page search:** type a page name (TR/EN), browse with ↑ ↓, open with Enter, close with Esc, with an explicit empty state.
- **New dashboard:** clickable KPI cards (Total wealth → Finance, Company value → Stocks, Daily net → Finance, Reputation → HQ), quick actions, live feed (pending events + recent transactions), market & world news, market summary (top gainer/loser + cycle), online world card (status, top 3, go to Online World) and a 🎄 Christmas Event card visible only in Christmas theme.
- **Notification center:** bell button with unread count; category tabs All / Company / Finance / Online / Events / Achievements / World; per-item Open → button; Mark all as read (persisted in `prefs.cfg`).
- **Login / register:** show/hide password button, online/offline status badge, theme switch, feature bullets, "Connecting…" loading label + progress bar, clear error/success boxes; Google, Discord, guest login, saved games, account linking and Supabase settings are unchanged.
- **Animations & responsiveness:** page fade-in, hover/press glow, sidebar width tween, toast entrance pop, event card slide-in; top bar adapts in narrow windows (company name clips, secondary metrics collapse) and the login/start screens shrink margins/columns.
- **Preserved:** gameplay, save format, Supabase schema/RLS and all online systems are unchanged; no SQL migration is required. Themes are visual only (`prefs.cfg`, never written to saves).
- **Tests:** new V142 93/93; Smoke 357/357, Casino Pro 122/122, Chat 71/71, V1 101/101, V11 85/85, V12 182/182, V13 149/149, V14 173/173.
- **Known limits:** Christmas effects are 2D procedural drawing (not a 3D particle engine); mobile layout was checked via narrowed desktop windows (no separate mobile port); the Linux binary was not executed in this environment (export + shared PCK verified).
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
