#metadata((
  title: "Typeset: düz yazıdan siteye",
  date: datetime(year: 2026, month: 12, day: 22),
  summary: "Typst ile yazdığın dosyaları hızlı ve erişilebilir bir siteye çeviren tek dosyalık program. Bu site de onunla yapıldı.",
  draft: true,
  project: "/content/projeler/typeset.typ",
  tags: ("typst", "site yapımı"),
))<frontmatter>

Typst belge yazmak için sade bir dildir. Başlık için satırın başına `=`, liste için `-` koyarsın; formülü iki `$` işaretinin arasına yazarsın. Sonuç çoğunlukla bir PDF'tir. Typeset aynı dosyaları bir siteye çevirir. Okuduğun bu sayfa da bir Typst dosyası.

= Bir yazı neye benziyor?

Başlığı, tarihi ve metniyle bütün dosya bu kadar:

```typst
#metadata((
  title: "Lehim",
  date: datetime(year: 2026, month: 12, day: 22),
  summary: "Önce kartı ısıt.",
))<frontmatter>

Havyayı *önce karta* değdir, lehimi sonra ver.

= Ne gerekir?

- Havya
- Lehim teli
- Biraz sabır
```

Bu sitede o dosyayı `content/blog/lehim.typ` olarak kaydetmek yeter. Yazı `/blog/lehim/` adresinde açılır, blog listesine ve beslemeye girer, aramada çıkar.

= Neden PDF gibi değil?

PDF sabit bir kâğıttır, web sayfası ise ekrana göre değişir. Typeset bu yüzden belgenin resmini çıkarmaz: başlığı başlık, tabloyu tablo olarak yazar. Metin telefonda yeniden akar, ekran okuyucu sayfanın yapısını anlar. Formüller de resim değil, tarayıcının kendi matematik dilidir:

$ e^(i pi) + 1 = 0 $

HTML'de karşılığı olmayan çizimler sayfaya vektör olarak girer, büyütünce bozulmaz.

= İçinde ne var?

Tek bir program indirirsin. Bir site için gerekenlerin çoğu onun içindedir:

- *Yönetim paneli:* Yazıları tarayıcıda, yanında canlı önizlemeyle yazarsın. Bu yazı da orada yazıldı.
- *Arama:* Ziyaretçinin tarayıcısında çalışır, ayrı bir sunucu istemez.
- *Görseller:* Fotoğrafların küçük sürümleri kendiliğinden hazırlanır.
- *PDF:* İstersen her yazının bir de PDF'i olur.
- *Denetim:* Site içinde kırık bir bağlantı varsa derleme durur, hata yayına çıkmaz.

Çıkan site düz dosyalardan oluşur. Veritabanı yoktur; dosya sunabilen her sunucuda çalışır.

= Kime göre?

Blog, belge sitesi, proje tanıtımı ve ders notları için uygundur. Üyelik, sepet ya da forum istiyorsan yanına başka bir program gerekir. Hazır paketler şimdilik yalnızca Linux içindir.

= Denemek için

Önce kur, sonra yeni bir terminal aç:

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/hexionis/typeset/releases/latest/download/typeset-cli-installer.sh | sh
```

Ardından ilk siteni oluştur ve panelini aç:

```sh
typeset create sitem --lang tr
cd sitem
typeset admin
```

Kaynak kodu ve kılavuz #link("https://github.com/hexionis/typeset")[GitHub'da], kısa tanıtımı #link("/projeler/typeset/")[proje sayfasında].
