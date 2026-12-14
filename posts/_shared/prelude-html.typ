#let setup(body) = {
  show raw: set raw(theme: "./syntax.tmTheme")
  show enum: it => context {
    if it.numbering == "I." and not it.full {
      html.elem("div", attrs: ("data-enum-style": "roman"), it)
    } else {
      it
    }
  }
  body
}
