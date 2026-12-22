// Sayfaların PDF'i: Typeset'in kendi düzeni, sitenin yeşiliyle.
#import "@typeset/web:0.1.0" as typeset

#let green = rgb("#1f5c49")

// Kaynaklar sayfasının listesi web'de şablondan, burada aynı tablodan gelir.
#let resources() = for topic in toml("/data/kaynaklar.toml").topics {
  heading(level: 1, topic.title)
  list(..topic.links.map(it => [#link(it.url, strong(it.name)): #it.about]))
}

#let template(body) = {
  show heading: set text(fill: green)
  show link: set text(fill: green)
  typeset.pdf-template({
    body
    if typeset.page().url == "/kaynaklar/" { resources() }
  })
}
