import pathlib
import subprocess

import jinja2
import json

from .category import Category
from .meta import Meta

RT = pathlib.Path(__file__).resolve().parents[2]
PAGES = RT / 'pages'
POSTS = RT / 'posts'
SITE = RT / '_site'
STATIC = RT / 'static'

env = jinja2.Environment(loader=jinja2.FileSystemLoader(PAGES), autoescape=True)

def init() -> None:

    Meta.all.clear()
    Category.all = [
        Category(id=i, name=name, par=par)
        for i, (name, par) in enumerate(json.loads((RT / 'categories.json').read_text('utf-8')))
    ]

    for x in POSTS.iterdir():
        if x.name.startswith('_') or not x.is_dir():
            continue
        meta = Meta.load(x / 'meta.toml')
        Category.all[meta.category].posts.append(meta)

    for cat in Category.all:
        cat.posts.sort(key=lambda meta: meta.order)
        if cat.par != -1:
            Category.all[cat.par].chds.append(cat)

    for cat in Category.all:
        cat.chds.sort(key=lambda chd: chd.name.casefold())

def render_html(pth: str, dst: pathlib.Path, **kwargs) -> None:

    env.get_template(pth).stream(**kwargs).dump(str(dst), encoding='utf-8')

def render_pdf(meta: Meta, dst: pathlib.Path) -> None:

    entry = POSTS / '_shared' / 'post.typ'

    subprocess.run(
        [
            'typst', 'compile', '--root', str(POSTS), '--font-path', str(STATIC / 'font'),
            '--format', 'pdf', '--input', 'format=pdf', '--input', f'post=/{meta.id}/index.typ',
            '--input', f'title={meta.title}', str(entry), str(dst)
        ], check=True
    )
