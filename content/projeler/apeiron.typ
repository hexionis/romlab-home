#metadata((
  title: "Apeiron",
  date: datetime(year: 2026, month: 9, day: 20),
  summary: "Sürüm denetimi, arşivleme, yedekleme ve eşitlemeyi tek çekirdekte birleştiren veri motoru.",
  made_with: "Rust",
  status: "sürüyor",
  source: "https://github.com/hexionis/apeiron",
  shape: "deste",
)) <frontmatter>

Apeiron bir yazılım deposuna, bir müzisyenin projesine ve bir aile fotoğraf arşivine aynı gözle bakar: hepsi, içeriğiyle adreslenen ve değişmeyen parçaların anlık görüntüleridir. Yedekleme, arşivleme, eşitleme ve sürüm tutma dört ayrı motor değil, aynı parçalar üzerinde dört ayrı tutumdur.

Önce yerelde çalışır. Temel işlerin hiçbiri bulut, hesap ya da internet istemez.

= Hangi derdi çözer?

Aynı dosyalar için çoğu zaman ayrı ayrı programlar kullanılır: biri yedek alır, biri iki bilgisayarı eşitler, biri eski sürümleri tutar. Her birinin kendi kuralı ve kendi klasörü olur. Apeiron bunların hepsini tek bir depodan yapar. Depo sıradan bir klasördür; harici diskte, ev sunucusunda ya da bulut depolamada durabilir.

= Nasıl çalışır?

Bir klasörü yedeklediğinde o anki hâlinin bir görüntüsü alınır. Dosyalar parçalara ayrılır ve her parça içeriğinden hesaplanan bir adla saklanır. Bundan üç sonuç çıkar:

- *Aynı şey iki kez saklanmaz.* Değişmeyen dosyalar yeni yedekte yer kaplamaz.
- *Bozulma gizli kalmaz.* İçerik değişirse adıyla uyuşmaz ve fark edilir.
- *Geçmişe dönülür.* Bir dosyanın geçen ayki hâlini bulup geri alabilirsin.

= Bir yedek neye benziyor?

```sh
apeiron init /mnt/disk/depo
export APEIRON_REPO=/mnt/disk/depo

apeiron backup ~/Belgeler --ref backup/belgeler
apeiron log backup/belgeler
```

İlk komut depoyu açar, üçüncüsü klasörü yedekler, sonuncusu o klasörün geçmişini gösterir. Komut yazmak istemeyenler için aynı işleri yapan bir masaüstü penceresi de vardır.

= Neler yapabiliyor?

- Klasörleri yedekler, geri yükler ve iki yedek arasındaki farkı gösterir.
- İki bilgisayardaki aynı klasörü eşitler, çakışma olursa haber verir.
- Dosyaları eski yedeklerin içinde de arar.
- Bir işi ayrı bir dalda dener, sonra birleştirir.
- Git depolarını geçmişiyle birlikte içeri alır.
- Depoyu şifreler. Parola ve kurtarma anahtarı birlikte kaybolursa depoyu kimse açamaz.

= Şu an nerede?

Erken geliştirme aşamasında. Son sürüm 0.14.0, kasım 2026'da çıktı; #link("https://github.com/hexionis/apeiron/releases")[hazır paketleri] Linux, Windows ve Apple işlemcili macOS içindir. Yerel yedekleme, uzak kopyalar, eşitleme, dallar ve arayüzler tamam. Şimdi kurumlar için gereken özellikler yapılıyor.

Denerken var olan yedeğini silme, Apeiron'u onun yanında kullan.
