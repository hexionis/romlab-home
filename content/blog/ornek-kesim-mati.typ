#metadata((
  title: "Örnek yazı: Kesim matından bir site",
  date: datetime(year: 2026, month: 12, day: 20),
  summary: "Kâğıtlar neden kayıyor, cetvel neyi ölçüyor.",
  tags: ("tasarım", "typst"),
  draft: true,
)) <frontmatter>

Bu bir örnek yazıdır: taslaktır ve yayına girmez. Yazı biçimlerinin kâğıtta nasıl durduğunu gösterir.

= Bir bölüm başlığı

Kâğıdın üstündeki metin rahat okunmalı. *Kalın*, _eğik_, `kod` ve #link("/projeler/typeset/")[site içi bir bağlantı] aynı satırda durabilir.#footnote[Dipnotlar sayfanın sonunda toplanır.]

- Birinci madde
- İkinci madde, biraz daha uzun olsun ki alt satıra insin ve girinti görünsün
  - İç madde

== Kod

```rust
/// Hücrenin alanı, milimetre kare.
fn alan(en: f64, boy: f64) -> f64 {
    en * boy // iki kenar
}
```

== Tablo ve formül

#table(
  columns: 3,
  table.header[Kâğıt][Gramaj][Bıçak],
  [Fotokopi], [80 g/m²], [Bir geçiş],
  [Karton], [300 g/m²], [Üç geçiş],
)

$ A = integral_0^1 sqrt(1 - x^2) dif x = pi / 4 $

#quote(block: true, attribution: [Eski bir usta])[İki kez ölç, bir kez kes.]
