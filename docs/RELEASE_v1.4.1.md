# CEO Company v1.4.1 — Windows + Linux (64-bit) · Düzeltme: sol menü kaydırması

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.4.1**, v1.4.0'daki kaydırma düzeltmesinin eksik kalan parçasını tamamlar: sol menüde (MENÜ) aşağı kaydırıp bir sekmeye tıkladığında **menü listesi artık en yukarı fırlamıyor**; kaydırdığın yerde kalıyor. Sayfa içi kaydırma hafızası (v1.4.0) aynen çalışmaya devam ediyor. Windows + Linux birlikte.

## Bu sürümdeki düzeltme

- **Sol menü (kenar çubuğu) kaydırması korunuyor.** Menü listesi uzun (70+ giriş); önceden menüde aşağı inip bir sekmeye tıkladığında tüm arayüz yeniden çiziliyor ve menü başa dönüyordu — alt sıradaki sekmelere ulaşmak için her seferinde tekrar aşağı inmek gerekiyordu. Artık menünün kaydırma konumu hatırlanıyor: sekmeye tıkla, menü aynı yerde kalsın (aynı sekmeye tekrar tıklama, art arda yeniden çizimler ve sekme geçişleri dahil). Yukarı kaydırırsan hatırlanan konum da güncellenir.
- Sayfa içi (sağ içerik) kaydırma hafızası ve tüm v1.4.0 düzeltmeleri (ses önizleme, borsa grafiği 6s/24s/1g + 3/6/12 ay, misafir Online Liderlik, hapishanede zaman, yönetici ayarlarının yayılması, sesli arama, online klan üyeleri + destek, yönetici listeleri) değişmeden geçerli.
- Sunucu şeması değişmedi (`docs/COMMUNITY_v1.4.sql` aynen geçerli).

### ✅ Testler
- **V14 testi (ağsız):** 173/173 OK (v1.4.0'ın 163 kontrolü + sol menü kaydırması için 10 yeni kontrol: menü kaydırılabilir, tıklamada konum korunur, aynı sekmeye tıklama, art arda çizim, yukarı kaydırma hafızası, içerik hafızasıyla birlikte çalışma).
- Diğerleri: V13 149/149 · V12 182/182 · V11 85/85 · V1 101/101 · Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.4.1.zip`: `b907f662fa84b96fd6c7080bf6e4495e1ff8854ba53ccd1e763f1b0c63c03dd1`
**SHA-256** — `CEOCompany_Linux_v1.4.1.zip`: `349851c76123a551f1e573687f0cb45027762aa1fd44a01a0b746bb9ecf0aee9`
**SHA-256** — `CEOCompany.exe`: `dcd94d06d56e4d11b9c5359fc8b0935232bd61d881e14abee9ec6c3b028e1a0c`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `d93a7941f9d1a315dc4b8f8aa7e7628be367ebb393b0d6d98d06461fd217e465`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur; Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.4.1 — Side-menu scroll fix**

- **The left side menu (SIDEBAR) now keeps its scroll position.** The menu list is long (70+ entries); previously scrolling it down and clicking a tab rebuilt the UI and sent the menu back to the top, forcing you to scroll down again for lower items. The menu's scroll position is now remembered across clicks, repeated clicks on the active item, back-to-back rebuilds and tab switches; scrolling up updates the remembered position too.
- In-page content scroll memory and every v1.4.0 fix (sound preview, 6h/24h/1d + 3/6/12-month chart, guest leaderboard, prison time flow, global admin settings, voice calls, online clan members + support, admin player lists) are unchanged. No server schema change.
- **Tests:** V14 173/173, V13 149/149, V12 182/182, V11 85/85, V1 101/101, smoke 357/357, Casino Pro 122/122, Chat 71/71.
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
