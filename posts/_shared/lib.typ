#let st-cnt = counter("statement")

#let st(knd, name, tp, body) = {
  if tp {
    st-cnt.step()
  }
  context {
    let lbl = knd
    if tp {
      lbl += [ #st-cnt.display("1")]
    }
    if name != none {
      lbl += [ (#name)]
    }
    lbl += "."
    if target() == "html" {
      let attrs = (class: "math-statement", "data-kind": lower(knd))
      let hd = html.elem("strong", attrs: (class: "math-statement-label"), lbl)
      if tp {
        html.elem("div", attrs: attrs, hd + [ ] + body)
      } else {
        let chev = html.elem(
          "i", attrs: (
            class: "fa-solid fa-chevron-right math-statement-chevron", "aria-hidden": "true"
          )
        )
        let sm = html.elem("summary", hd + chev)
        let qed = html.elem("span", attrs: (class: "math-statement-qed"), $square$)
        html.elem("details", attrs: attrs, sm + body + [ ] + qed)
      }
    } else {
      let blk = strong(lbl) + [ ] + body
      if not tp {
        blk += [#h(1fr) $square$]
      }
      block(width: 100%, breakable: true, blk)
    }
  }
}
#let vc(x) = math.bold(math.upright(x))

#let def(name: none, body) = st("Definition", name, true, body)
#let thm(name: none, body) = st("Theorem", name, true, body)
#let prp(name: none, body) = st("Proposition", name, true, body)
#let lem(name: none, body) = st("Lemma", name, true, body)
#let cor(name: none, body) = st("Corollary", name, true, body)
#let rmk(name: none, body) = st("Remark", name, true, body)
#let exp(name: none, body) = st("Example", name, true, body)
#let prb(name: none, body) = st("Problem", name, true, body)
#let prf(name: none, body) = st("Proof", name, false, body)
#let sol(name: none, body) = st("Solution", name, false, body)

#let ii = $upright(i)$
#let span = math.op("span")
