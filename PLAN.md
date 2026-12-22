# romlab.dev — site planı

Durum: taslak, onay bekliyor (22.12.2026). Ana sayfanın iki taslağı var: yenisi [design/mat.html](design/mat.html) (kesim matı), eskisi [design/home.html](design/home.html) (bellek haritası). Aşağıdaki "Tasarım" bölümü eskisini anlatır; seçilen taslağa göre yazılacak.

## Amaç

Republic of Makers: donanım, yazılım ve aradaki her şeyi kendi elleriyle yapanların merkez sayfası. Ziyaretçi üç şey bulur: yapılmış projeler, nasıl yapıldıklarını anlatan yazılar, işe yarayan kaynaklar. Kişisel site değildir.

## Kararlar

| Konu | Karar |
|---|---|
| Bölümler | Ana sayfa; Projeler, Blog, Kaynaklar. Haberler yok, gerekirse sonra |
| Görünüm | Koyu (antrasit) ve açık (krem): cihazın ayarına uyar, düğmeyle değişir. Saf siyah ve beyaz zemin yok. Tasarım rehberindeki "yalnız koyu" kuralından bilerek ayrılır |
| Dil | Önce Türkçe. Adresler ve menüler İngilizce eklenebilecek biçimde kurulur |
| Katılım | Şimdilik düğme yok; bir topluluk yeri açılınca eklenir |
| Altyapı | Typeset 1.1 ve sonrası, Docker imajıyla Coolify'da; yazılar panelden |

## Sayfalar

| Adres | Ne var |
|---|---|
| `/` | Bellek haritası, son projeler, son yazılar, seçilmiş kaynaklar |
| `/projeler/` | Bütün projeler; alana (yazılım, donanım, web) göre süzme |
| `/projeler/<ad>/` | Ne olduğu, neden yapıldığı, durumu, bağlantıları, ilgili yazılar |
| `/blog/` ve `/blog/<yazı>/` | Yazılar, yeniden eskiye; etiketler, okuma süresi, besleme |
| `/kaynaklar/` | Konulara ayrılmış bağlantılar, her birinde tek cümle açıklama |
| `/hakkinda/`, 404 | Topluluk nedir, siteye nasıl katkı verilir |

Her sayfada arama vardır.

## Panelden doldurulan alanlar

- **Proje:** ad, tek cümle özet, alan, durum (fikir, sürüyor, yayında, durdu), dil ya da malzeme, kaynak kodu, site, başlangıç tarihi, kapak (isteğe bağlı).
- **Yazı:** başlık, özet, tarih, etiketler, ilgili proje, kapak (isteğe bağlı).
- **Kaynak:** ad, adres, açıklama, konu, dil. Hepsi tek veri dosyasında, tabloyla düzenlenir.

## Tasarım

- **Özgün fikir: bellek haritası.** ROM aynı zamanda bir bellektir; ana sayfa onun haritasıdır. Her dolu hücre bir proje, yazı ya da kaynaktır ve kendi satırına bağlıdır; boş hücreler henüz yapılmamış olanlardır. Site büyüdükçe harita dolar, dolunca satır eklenir. Harita derlemede üretilir, betiksiz de görünür.
- **Kimlik:** Inter ve JetBrains Mono, mor tıklanır, turuncu yalnızca "en yeni"yi gösterir. Kart ızgarası yok: projeler satır, yazılar sütun, kaynaklar raf.
- **Hareket:** Hücreler açılışta bir kez sırayla yazılır. Az hareket isteyen cihazlarda yoktur.
- **Ölçü:** 390 px'te sağa taşma yok; metin karşıtlığı iki görünümde de en az 4,5:1; Lighthouse ≥ 95; haritanın ve düğmenin betiği 5 KB'ı geçmez.

## Senden gerekenler

- Yayında görünecek projelerin listesi. Taslakta yalnızca herkese açık depolar var: Typeset, Apeiron, Interpres, Atlas.
- İlk gerçek yazının konusu. Taslaktaki üç yazı örnektir, yayına girmez.
