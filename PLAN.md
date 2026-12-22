# romlab.dev — site planı

Durum (22.12.2026): kesim matı tasarımı onaylandı; iskelet, tema ve sayfalar kuruldu. Sırada ilk gerçek içerik ve yayın var. Onaylanan taslak: [design/mat.html](design/mat.html); önceki deneme: [design/home.html](design/home.html).

## Amaç

Republic of Makers: donanım, yazılım ve aradaki her şeyi kendi elleriyle yapanların merkez sayfası. Ziyaretçi üç şey bulur: yapılmış projeler, nasıl yapıldıklarını anlatan yazılar, işe yarayan kaynaklar. Kişisel site değildir.

## Kararlar

| Konu | Karar |
|---|---|
| Bölümler | Ana sayfa; Projeler, Blog, Kaynaklar. Haberler yok, gerekirse sonra |
| Görünüm | Koyu yeşil ve açık yeşil: cihazın ayarına uyar, "Matı çevir" düğmesiyle değişir ve hatırlanır |
| Dil | Önce Türkçe. Adresler ve menüler İngilizce eklenebilecek biçimde kurulur |
| Katılım | Şimdilik düğme yok; bir topluluk yeri açılınca eklenir |
| Altyapı | Typeset 1.1 ve sonrası, Docker imajıyla Coolify'da; yazılar panelden |

## Sayfalar

| Adres | Ne var |
|---|---|
| `/` | Son dört proje, son üç yazı, seçilmiş kaynaklar. Hiç yazı yokken blog bölümü görünmez |
| `/projeler/` | Bütün projeler. Alana göre süzme, proje sayısı artınca eklenecek |
| `/projeler/<ad>/` | Ne olduğu, neden yapıldığı, durumu, bağlantıları, ilgili yazılar |
| `/blog/` ve `/blog/<yazı>/` | Yazılar, yeniden eskiye; etiketler, okuma süresi, besleme |
| `/kaynaklar/` | Konulara ayrılmış bağlantılar, her birinde tek cümle açıklama |
| `/hakkinda/`, 404 | Topluluk nedir, siteye nasıl katkı verilir |

Her sayfada arama vardır.

## Panelden doldurulan alanlar

- **Proje:** ad, tek cümle özet, başlangıç tarihi, alan, durum (fikir, sürüyor, yayında, durdu), dil ya da malzeme, kaynak kodu, kendi sitesi, kâğıdın şekli (sayfa, deste, balon, harita) ve kâğıttaki örnek.
- **Yazı:** başlık, özet, tarih, etiketler, ilgili proje.
- **Kaynak:** ad, adres, açıklama, ana sayfada görünsün mü. Hepsi konularına göre `data/kaynaklar.toml` dosyasında.

## Tasarım

- **Özgün fikir: kesim matı.** Site, bir şey yapan herkesin masasındaki cetvelli kesim matıdır; üstündeki her şey kâğıttan kesilmiştir. Üstteki cetvel yerinde durur, soldaki sayfayla uzar.
- **Kâğıtlar:** Başlığın harfleri ve proje kâğıtları fareyle sürüklenir; "Masayı topla" yerine koyar. Dokunmatik ekranda kapalıdır, kaydırmayı engellemesin.
- **Metre:** Son yazılar, bugünden geriye giden bir şerit metrenin üstündedir. En eski yazıya göre her çizgi bir gün, bir hafta ya da bir ay olur.
- **Kimlik:** Bricolage Grotesque; başlıklar dar ve kalın. Kâğıt renkleri: beyaz, sarı, mercan, mavi.
- **Hareket:** Harfler açılışta bir kez sırayla konur. Az hareket isteyen cihazlarda yoktur.
- **Ölçü:** 390 px'te sağa taşma yok; metin karşıtlığı en az 4,5:1; Lighthouse ≥ 95.

## Senden gerekenler

- Yayında görünecek projelerin listesi. Sitede şimdi yalnızca herkese açık depolar var: Typeset, Apeiron, Interpres, Atlas.
- İlk gerçek yazının konusu. `content/blog/` içindeki üç yazı örnek taslaktır, yayına girmez; ilk gerçek yazıyla birlikte silinecek.
