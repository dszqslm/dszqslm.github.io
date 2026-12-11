import shutil

from .lib.category import Category
from .lib.meta import Meta
from .lib.post import Post
from .lib.util import POSTS, SITE, STATIC, init, render_html, render_pdf

def get_favs() -> list[Meta]:

    return sorted(
        (meta for meta in Meta.all.values() if meta.favorite), key=lambda meta: meta.order,
        reverse=True
    )

def build_post(meta: Meta, favs: list[Meta]) -> None:

    fld = SITE / 'b' / meta.id
    post = Post.load(POSTS / meta.id / 'index.typ', meta)

    fld.mkdir(exist_ok=True)

    render_html(
        'post.html.jinja', fld / 'index.html', post=post, favs=favs,
        pars=Category.all[meta.category].pars
    )
    render_pdf(meta, SITE / 's' / 'pdf' / f'{meta.id}.pdf')

def build() -> None:

    init()

    if SITE.exists():
        shutil.rmtree(SITE)

    SITE.mkdir()
    (SITE / 'b').mkdir()

    shutil.copytree(STATIC, SITE / 's')

    (SITE / 's' / 'pdf').mkdir(exist_ok=True)

    render_html('index.html.jinja', SITE / 'index.html')
    render_html('404.html.jinja', SITE / '404.html')

    arch: dict[int, list[Meta]] = {}
    favs = get_favs()

    for meta in sorted(Meta.all.values(), key=lambda meta: meta.order, reverse=True):
        arch.setdefault(meta.date.year, []).append(meta)

    render_html(
        'blog.html.jinja', SITE / 'b' / 'index.html', cats=Category.all[0].chds,
        archive=sorted(arch.items(), reverse=True), favs=favs
    )

    for meta in Meta.all.values():
        build_post(meta, favs)

if __name__ == '__main__':
    build()
