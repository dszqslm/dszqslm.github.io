#let fmt = sys.inputs.at("format", default: "html")
#let pld = "prelude-" + fmt + ".typ"

#import path(pld): setup

#show: setup

#include path(sys.inputs.at("post", default: pld))
