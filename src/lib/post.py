import dataclasses
import pathlib
import re
import subprocess

import bs4
import markupsafe

from .meta import Meta
from .util import POSTS

LANGS = {
    'asm': 'Assembly',
    'c': 'C',
    'cpp': 'C++',
    'cs': 'C#',
    'css': 'CSS',
    'go': 'Go',
    'html': 'HTML',
    'java': 'Java',
    'js': 'JavaScript',
    'kt': 'Kotlin',
    'lua': 'Lua',
    'php': 'PHP',
    'ps1': 'PowerShell',
    'py': 'Python',
    'rb': 'Ruby',
    'rs': 'Rust',
    'sh': 'Shell',
    'sql': 'SQL',
    'swift': 'Swift',
    'tex': 'LaTeX',
    'ts': 'TypeScript',
    'txt': 'Text',
    'typ': 'Typst'
}
TOKENS = {
    '#000000': 'tok-comment',
    '#000001': 'tok-keyword',
    '#000002': 'tok-operator',
    '#000003': 'tok-string',
    '#000004': 'tok-constant',
    '#000005': 'tok-escape',
    '#000006': 'tok-function',
    '#000007': 'tok-type',
    '#000008': 'tok-reference',
    '#000009': 'tok-variable',
    '#00000a': 'tok-typst-heading',
    '#00000b': 'tok-typst-list-marker',
    '#00000c': 'tok-typst-interpolation',
    '#00000d': 'tok-typst-link',
    '#00000e': 'tok-typst-raw',
    '#00000f': 'tok-typst-label',
    '#000010': 'tok-typst-reference',
    '#000011': 'tok-typst-math-delimiter',
    '#000012': 'tok-typst-bold',
    '#000013': 'tok-typst-italic',
    '#000014': 'tok-typst-list-term'
}

@dataclasses.dataclass(frozen=True)
class Post:

    meta: Meta
    head: markupsafe.Markup
    body: markupsafe.Markup
    sects: list[tuple[str, str, int]]

    @classmethod
    def load(cls, pth: pathlib.Path, meta: Meta) -> 'Post':

        head, body, sects = cls.cmpl(pth)

        return cls(
            meta=meta, head=markupsafe.Markup(head), body=markupsafe.Markup(body),
            sects=sects
        )

    @staticmethod
    def cmpl(pth: pathlib.Path) -> tuple[str, str, list[tuple[str, str, int]]]:

        entry = POSTS / '_shared' / 'post.typ'
        rel = pth.relative_to(POSTS).as_posix()

        txt = subprocess.run(
            [
                'typst', 'compile', '--root', str(POSTS), '--features', 'html', '--format', 'html',
                '--input', f'post=/{rel}', str(entry), '-'
            ], capture_output=True, text=True, encoding='utf-8', check=True
        ).stdout

        soup = bs4.BeautifulSoup(txt, 'html.parser')

        sects = Post.patch(soup)

        return (
            soup.head.decode_contents() if soup.head else '',
            soup.body.decode_contents() if soup.body else '',
            sects
        )

    @staticmethod
    def patch(soup: bs4.BeautifulSoup) -> list[tuple[str, str, int]]:

        for span in soup.select('code[data-lang] span[style]'):
            decls = str(span['style']).split(';')
            colors = [
                i for i, decl in enumerate(decls)
                if decl.partition(':')[0].strip().lower() == 'color'
            ]
            if len(colors) != 1:
                continue
            idx = colors[0]
            color = decls[idx].partition(':')[2].strip().lower()
            cls = TOKENS.get(color)
            if cls is None:
                continue
            span['class'] = bs4.element.AttributeValueList([*span.get_attribute_list('class'), cls])
            del decls[idx]
            style = ';'.join(decls).strip()
            if style.strip(';').strip():
                span['style'] = style
            else:
                del span['style']

        for code in soup.select('pre > code'):
            pre = code.parent
            if pre is None:
                continue
            lang = str(code.get('data-lang', '')).strip().lower()
            blk = soup.new_tag('div', attrs={'class': 'code-block'})
            pre.wrap(blk)
            dets = soup.new_tag('details')
            lns = code.get_text().removesuffix('\n').count('\n') + 1
            if lns <= 20:
                dets['open'] = ''
            pre.wrap(dets)
            smry = soup.new_tag('summary')
            lbl = LANGS.get(lang)
            if lbl:
                smry.string = lbl
            else:
                smry['aria-label'] = 'Code block'
            chev = soup.new_tag(
                'i',
                attrs={'class': 'fa-solid fa-chevron-right code-chevron', 'aria-hidden': 'true'}
            )
            smry.insert(0, chev)
            pre.insert_before(smry)
            cpy = soup.new_tag(
                'button', attrs={
                    'class': 'code-copy', 'type': 'button', 'hidden': '', 'aria-label': 'Copy code',
                    'title': 'Copy code'
                }
            )
            icon = soup.new_tag(
                'i', attrs={'class': 'fa-regular fa-clipboard', 'aria-hidden': 'true'}
            )
            cpy.append(icon)
            st = soup.new_tag('span', attrs={'class': 'code-copy-status', 'role': 'status'})
            cpy.append(st)
            blk.append(cpy)

        for tbl in soup.select('mtable.multiline-equation.aligned'):
            if tbl.find_parent('math', attrs={'display': 'block'}) is not None:
                tbl['displaystyle'] = 'true'
            rows = tbl.find_all('mtr', recursive=False)
            nc = max((len(row.find_all('mtd', recursive=False)) for row in rows), default=0)
            if nc:
                tbl['columnalign'] = ' '.join('right' if i % 2 == 0 else 'left' for i in range(nc))
            if nc > 1:
                tbl['columnspacing'] = ' '.join('0em' for _ in range(nc - 1))

        if soup.head:
            for x in soup.head.select('style, title, meta[charset], meta[name="viewport"]'):
                x.decompose()

        sects = []
        used = {str(tag['id']) for tag in soup.select('[id]')}

        for hd in soup.select('body :is(h1, h2, h3, h4, h5, h6)'):
            title = hd.get_text(' ', strip=True)
            if not title:
                continue
            anchor = hd.get('id')
            if not anchor:
                words = re.sub(r'[^\w\s]', '', title.casefold()).split()
                slug = '-'.join(words)
                anchor = f'sect-{slug}'
                while anchor in used:
                    anchor += '_'
                hd['id'] = anchor
                used.add(anchor)
            sects.append((title, anchor, int(hd.name[1])))

        lvl = min((x for _, _, x in sects), default=0)

        return [(title, anchor, level - lvl) for title, anchor, level in sects]
