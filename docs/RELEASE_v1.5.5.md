# CEO Company v1.5.5 — Windows + Linux (64-bit) · Giriş ekranı okunurluğu & tanıtım güncellemesi

35.000 $ ile başla, dünyanın en zenginleri arasına adını yazdır. Kurulum gerekmez: zip'i çıkar, oyunu başlat.

> **1.5.5** küçük bir görsel düzeltme ve tanıtım sürümüdür: giriş ve başlangıç ekranlarında sol taraftaki tanıtım metinleri hareketli gece şehri arka planının üzerinde doğrudan duruyordu; koyu/renkli şehir detaylarının üstünde bazı satırlar zor okunuyordu. Artık sol taraf yarı saydam **cam panel** içinde — başlık, özellik listesi ve butonlar her temada net okunuyor. Ayrıca GitHub sayfası ve tanıtım ekran görüntüleri v1.5 arayüzüne göre yenilendi (eski sürüm notları/özetleri ve eski ekran görüntüleri kaldırıldı; sürüm geçmişi v1.5.0'dan itibaren).

## Bu sürümdeki değişiklikler

- **Giriş / başlangıç ekranı:** sol taraftaki marka ve lobi bölümü artık yarı saydam, gölgeli bir cam panel içinde (`_build_auth`, `_build_start`). Karanlık, aydınlık ve Yılbaşı temalarına uyumlu; giriş animasyonu (belirme) korunuyor. Hata/başarı mesajları, Google/Discord/misafir girişi, şifre göster/gizle, tema düğmesi ve çevrimiçi durum rozeti değişmedi.
- **GitHub / tanıtım sayfası:** README sadeleştirildi (kısa tanıtım → indirme → ekran görüntüleri → özellikler → sürüm geçmişi v1.5.0+ → güven/gizlilik → SSS); eski sürüm notları (v0.9.4–v1.4.1), eski SHA dosyaları ve eski ekran görüntüleri kaldırıldı; v1.5 arayüzünün yeni ekran görüntüleri eklendi.
- Oyun mekanikleri, kayıtlar, online sistem ve diğer tüm ekranlar değişmedi; sunucu değişikliği yoktur.

### ✅ Testler
- Tüm testler yeşil: Duman 357/357 · Casino Pro 122/122 · Sohbet 71/71 · V1 101/101 · V11 86/86 · V12 182/182 · V13 149/149 · V14 173/173 · V142 93/93 · V151 28/28 · V152 27/27 · V153 55/55 · V154 48/48.
- **Görsel doğrulama:** yeni ekran görüntüleri gerçek 1440×900 pencerede alındı (giriş, koyu/aydınlık/Yılbaşı tema panelleri, borsa, online liderlik, ekip, banka, medya imparatorluğu, kumarhane, ayarlar, şirketlerim, yönetim kurulu, başarımlar) ve kontrol edildi.

## Dosyalar

| Windows | Linux |
|---|---|
| `CEOCompany.exe` | `CEOCompany.x86_64` (`chmod +x`) |
| `CEOCompany.pck` (iki platformda birebir aynı) | `CEOCompany.pck` |
| `README.txt`, `ONLINE_SETUP.md` | `run.sh`, `README.txt`, `ONLINE_SETUP.md` |

**SHA-256** — `CEOCompany_Windows_v1.5.5.zip`: `d9b1c10da890f7002aae6ebb1a87c066e03a94541d46b7acfcd3fe4cb09bd05b`
**SHA-256** — `CEOCompany_Linux_v1.5.5.zip`: `f1d142e045eb8ed8468c4fa55fa1e5477dd909247d2c7029e723427b021860d6`
**SHA-256** — `CEOCompany.exe`: `19162e42ef8776c07b23f49c947fb89d8ede9505ddcf3ef805f3cbdec359b9fa`
**SHA-256** — `CEOCompany.x86_64`: `b82e14a8372e07ac58abf333459175bbe2c156e2c66258390dcc7adb4900a535`
**SHA-256** — `CEOCompany.pck`: `0640c51a079ff187c683fe6e7a0a31bb4051f97e679dd9c64cc676e3dc08cfff`

## Notlar

- Kayıtlar: Windows `%APPDATA%\Godot\app_userdata\CEO Company\saves\` · Linux `~/.local/share/godot/app_userdata/CEO Company/saves\`. Güncelleme yalnız `CEOCompany.pck` değiştirir; `.bak` kurtarma korunur.
- Güncelleme: Windows'ta oyun açılışta yeni sürümü kendisi bulur; Linux'ta yeni zip'i aynı klasöre çıkar. Kayıtlar korunur.
- Destek: [buymeacoffee.com/ceocompany](https://buymeacoffee.com/ceocompany) ☕

---

# English (US)

**CEO Company v1.5.5 — Login screen readability & presentation update**

- **Login / start screen:** the left-hand brand and lobby column now sits inside a translucent, shadowed glass panel (`_build_auth`, `_build_start`) so the title, feature list and buttons stay readable over the animated night-city background in every theme (dark, light, Christmas). The fade-in, error/success messages, Google/Discord/guest login, show/hide password, theme button and online status badge are unchanged.
- **GitHub / presentation page:** README simplified (intro → download → screenshots → features → changelog from v1.5.0 → trust/privacy → FAQ); old release notes (v0.9.4–v1.4.1), old SHA files and old screenshots removed; new screenshots of the v1.5 interface added.
- Gameplay, saves, online systems and all other screens are unchanged. No server changes.
- **Tests:** all green — Smoke 357, Casino Pro 122, Chat 71, V1 101, V11 86, V12 182, V13 149, V14 173, V142 93, V151 28, V152 27, V153 55, V154 48. Screenshots were captured in a real 1440×900 window and reviewed.
- **License:** © 2026 haktzn. All rights reserved. Packages are for personal use only. All names are parody/fictional. Casino money is in-game currency only.
