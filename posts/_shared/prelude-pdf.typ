#let THEME = (
  "#000000": "#9b9fa6", "#000001": "#9a77cf", "#000002": "#56b6c2", "#000003": "#1da912",
  "#000004": "#ee9025", "#000005": "#56b6c2", "#000006": "#118dc3", "#000007": "#eea825",
  "#000008": "#118dc3", "#000009": "#e05661", "#00000a": "#e05661", "#00000b": "#118dc3",
  "#00000c": "#ee9025", "#00000d": "#1da912", "#00000e": "#1da912", "#00000f": "#118dc3",
  "#000010": "#118dc3", "#000011": "#118dc3", "#000012": "#eea825", "#000013": "#eea825",
  "#000014": "#eea825"
)

#let thm = read("syntax.tmTheme").replace(
  regex("#0000[0-9a-f]{2}"), x => THEME.at(x.text)
).replace("#ffffff", "#000000")

#let setup(body) = {
  set document(title: sys.inputs.title)
  set page(margin: 2cm)
  set text(10pt)
  show heading: set block(above: 1.2em, below: 1.2em)
  show raw: set text(0.96em, font: "Fira Mono")
  show raw: set raw(theme: bytes(thm))
  show raw.where(block: true): block.with(
    width: 100%, fill: rgb("#f6f8fa"), radius: 6pt, inset: 8pt
  )
  show link: set text(fill: rgb("#0056b2"))
  align(center)[#heading(level: 1, sys.inputs.title)]
  body
}
