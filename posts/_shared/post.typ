#context {
  let fmt = if target() == "html" { "html" } else { "pdf" }
  let pld = "./prelude-" + fmt + ".typ"
  import path(pld): setup
  show: setup
  include path(sys.inputs.at("post", default: pld))
}
