#metadata((
  title: "Interpres",
  date: datetime(year: 2026, month: 11, day: 19),
  summary: "Büyük belgeleri biçimini bozmadan, ekrandaki yazıyı ve konuşmayı canlı çeviren masaüstü aracı.",
  made_with: "Rust",
  status: "sürüyor",
  source: "https://github.com/hexionis/interpres",
  shape: "balon",
  example: ("Elinde ne var?", "What have you got?"),
)) <frontmatter>

Interpres büyük belgeleri biçimini bozmadan çevirir. Yazdığın metni, ekranda gördüğün yazıyı ve konuşmayı da canlı çevirir. Çeviri motoru DeepL olduğu için bir DeepL API anahtarı gerekir.

Linux ve Windows için hazır paketleri depodaki sürümler sayfasındadır.

= Neyi çevirir?

- *Belge:* Word, PowerPoint, Excel ve PDF dosyalarını pencereye bırakırsın. Sıraya girer, başlıkları ve tabloları yerinde kalmış olarak geri gelirler.
- *Metin:* Yazarsın ya da yapıştırırsın. Kopyaladığın bir metni kısayolla küçük bir pencerede de çevirebilirsin.
- *Ekrandaki yazı:* Altyazının çıktığı alanı bir kez çizersin. Çeviri o alanın hemen altında görünür ve tıklamalarını engellemez. Oyunun belleğine dokunmaz, yalnızca ekranı okur.
- *Konuşma:* Bilgisayardan çıkan sesi ya da mikrofonu dinler, her cümle bitince çevirisini ekranın altına yazar.

= Ses bilgisayarından çıkmaz

Konuşma senin bilgisayarında yazıya dökülür. DeepL'e yalnızca ortaya çıkan metin gider, sesin kendisi gitmez. Bunun için bir dil modeli ilk kullanımda bir kez iner. Uygun bir ekran kartı varsa daha doğru olan model, yoksa işlemcide çalışan daha hafif model kullanılır.

Belgeler ve yazdığın metinler çeviri için DeepL'e gönderilir. Gizli bir belgeyi çevirmeden önce bunu hesaba kat.

= Terimler hep aynı kalsın

Sözlüğe bir terim ve karşılığını eklersin, çeviriler ona uyar. Uzun bir belgede aynı parçanın bir sayfada başka, öbür sayfada başka adla geçmesini bu önler. Daha önce çevirdiğin bir metin yeniden DeepL'e gitmez, geçmişte aranıp bulunur.

= Denemek için

+ #link("https://github.com/hexionis/interpres/releases")[Sürümler sayfasından] sistemine uygun paketi indir.
+ Uygulamayı aç, Ayarlar'a DeepL API anahtarını yaz.
+ Metin ekranında bir cümleyle başla.

Pencereyi kapatınca uygulama kapanmaz, sistem tepsisinde bekler. Komut satırından çalışan bir sürümü ve yapay zekâ araçlarına bağlanan bir sunucusu da vardır.

= Şu an nerede?

Geliştirme sürüyor. Son sürüm 0.3.0, kasım 2026'da çıktı. macOS paketi yok. Kaynak kodu AGPL-3.0 lisansıyla açıktır.
