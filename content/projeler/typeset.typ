#metadata((
  title: "Typeset",
  date: datetime(year: 2026, month: 12, day: 3),
  summary: "Typst ile yazılmış sayfalardan hızlı ve erişilebilir siteler üreten komut satırı aracı. Bu site de onunla yapılıyor.",
  made_with: "Rust",
  status: "yayında",
  source: "https://github.com/hexionis/typeset",
  shape: "sayfa",
  example: ("= Lehim\nÖnce kartı ısıt.", "Lehim\nÖnce kartı ısıt."),
)) <frontmatter>

Typst, belge yazmak için sade bir dildir. Typeset aynı dosyaları PDF yerine bir siteye çevirir: başlık başlık kalır, tablo tablo kalır, formüller tarayıcının kendi matematik diliyle yazılır.

Tek bir programdır. Şablonlar, görsellerin küçük sürümleri, arama, beslemeler ve yazıları tarayıcıdan düzenlemek için bir yönetim paneli içindedir.

= Nasıl çalışır?

Her sayfa bir metin dosyasıdır. Şu dosya bir yazıdır:

```typst
= Lehim

Havyayı *önce karta* değdir, lehimi sonra ver.
```

Typeset bu dosyayı okur, sitenin şablonuna yerleştirir ve bitmiş sayfayı bir klasöre yazar. Çıkan site düz dosyalardan oluşur, veritabanı istemez ve her web sunucusunda çalışır.

= Neler yapıyor?

- *Okunabilir sayfa:* Metin telefonda yeniden akar, ekran okuyucu sayfanın yapısını anlar.
- *Hızlı açılış:* Görsellerin küçük kopyaları hazırlanır, dosyalar küçültülür.
- *Sağlam bağlantı:* Site içinde kırık bir bağlantı varsa derleme durur, hata yayına çıkmaz.
- *PDF:* İstenirse her sayfanın aynı dosyadan bir de PDF'i çıkar.
- *Arama:* Ziyaretçinin tarayıcısında çalışır, sunucu istemez.

= Typst bilmeden yazmak

Yönetim paneli tarayıcıda açılır ve sayfayı sitede göründüğü gibi gösterir. Yazının üstüne tıklar, yazarsın. Kalın, italik, tablo, görsel, kod ve formül için düğmeler vardır. Geçmişten eski bir hâle bakıp tek bir paragrafı geri getirebilirsin. Panel istenirse sunucuda da çalışır, o zaman telefondan da yazılır.

= Nerede kullanılır?

Blog, belge sitesi, proje tanıtımı ve ders notları için uygundur. Üyelik, sepet ya da forum yapmaz.

= Şu an nerede?

Son sürüm 1.2.0, 25 Aralık 2026'da çıktı. Hazır programlar Linux içindir, bir de Docker imajı vardır. Bu site Typeset'in ilk gerçek sitesidir ve panelinden yönetiliyor. Kurulumu ve ilk siteyi #link("/blog/typeset-duz-yazidan-siteye/")[Typeset yazısı] anlatır.
