== Introduction

Welcome to my blog!
For now, I plan on posting mainly technical content, such as analyses of interesting problems,
my notes, and projects.

The design of this blog is heavily inspired by the
#link("https://github.com/cotes2020/jekyll-theme-chirpy")[Chirpy] Jekyll theme.

== Native Typst

The posts on this site are written in #link("https://github.com/typst/typst")[Typst],
which provides several benefits compared to the traditional Markdown and LaTeX approach.

*Unified Language*

Typst allows us to mix markup, mathematical typesetting, and scripting.
We can generate content programmatically. For example,

#let f(n) = calc.pow(1 + 1 / n, n)

$ f(n) = (1 + frac(1, n))^n $
$ #range(1, 6).map(n => $f(#n) & = #f(n)$).join(linebreak()) $

is typeset with the following code.

```typ
#let f(n) = calc.pow(1 + 1 / n, n)

$ f(n) = (1 + frac(1, n))^n $
$ #range(1, 6).map(n => $f(#n) & = #f(n)$).join(linebreak()) $
```

We can implement shared widgets or styling directly in Typst.
For example, take a look at the
#link("https://github.com/dszqslm/dszqslm.github.io/blob/main/posts/_shared")[`_shared`] folder.
Additionally, I prefer Typst's typesetting syntax to LaTeX's, as shown in the above example.

*Incremental Compilation*

Typst supports incremental compilation natively, which can speed up the preview process.
This blog doesn't take advantage of that yet and recompiles posts from scratch for each build.

*PDF Export*

Typst outputs PDF by default and can also generate HTML from the same source file.
My implementation uses separate preludes for HTML and PDF output,
but both can use the same shared components.
The PDF file for each post is linked at the top right, next to the post date.

== Architecture

*Core Architecture*

Each post is a Typst source file along with a TOML metadata file.
The source file is compiled with Typst's experimental HTML compiler.
We patch the generated HTML in Python to fix equation alignment and inject heading ids.
#link("https://github.com/pallets/jinja")[Jinja] is then used to render individual webpages.
PDF files are rendered separately through the standard Typst compiler.

*Math Rendering*

Typst outputs typeset mathematics in #link("https://w3c.github.io/mathml-core/")[MathML] for HTML.
The blog currently uses #link("https://github.com/mathjax/MathJax")[MathJax's]
MathML renderer to give mathematical content a more consistent look across browsers.
MathJax currently runs client side, but it can also be moved to the build step.
As support for MathML improves, I expect that this step will no longer be necessary.

*Syntax Highlighting*

Typst supports syntax highlighting through the #link("https://github.com/trishume/syntect")[syntect]
library, which supports TextMate themes.
I use unique identifiers for different token classes, defined in #link(
  "https://github.com/dszqslm/dszqslm.github.io/blob/main/posts/_shared/syntax.tmTheme"
)[`syntax.tmTheme`].
For HTML output, the Python patcher transforms these identifiers to token classes,
which are highlighted by CSS in #link(
  "https://github.com/dszqslm/dszqslm.github.io/blob/main/static/css/syntax.css"
)[`syntax.css`].
For PDF output, #link(
  "https://github.com/dszqslm/dszqslm.github.io/blob/main/posts/_shared/prelude-pdf.typ"
)[`prelude-pdf.typ`] replaces token classes with corresponding theme colors.
