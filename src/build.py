import shutil

from .lib.category import Category
from .lib.meta import Meta
from .lib.post import Post
from .lib.util import POSTS, SITE, STATIC, init, render

def build() -> None:

    init()

    if SITE.exists():
        shutil.rmtree(SITE)

    SITE.mkdir()
    (SITE / 'b').mkdir()

    shutil.copytree(STATIC, SITE / 's')

    render('index.html.jinja', SITE / 'index.html')
    render('404.html.jinja', SITE / '404.html')

    arch: dict[int, list[Meta]] = {}
    favs = sorted(
        (meta for meta in Meta.all.values() if meta.favorite),
        key=lambda meta: meta.order, reverse=True
    )

    for meta in sorted(Meta.all.values(), key=lambda meta: meta.order, reverse=True):
        arch.setdefault(meta.date.year, []).append(meta)

    render(
        'blog.html.jinja', SITE / 'b' / 'index.html', cats=Category.all[0].chds,
        archive=sorted(arch.items(), reverse=True), favs=favs
    )

    for post_id, meta in Meta.all.items():
        fld = SITE / 'b' / post_id
        fld.mkdir()
        post = Post.load(POSTS / post_id / 'index.typ', meta)
        render(
            'post.html.jinja', fld / 'index.html', post=post, favs=favs,
            pars=Category.all[meta.category].pars
        )

if __name__ == '__main__':
    build()
