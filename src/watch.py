import functools
import http.server
import sys
import threading
import traceback

import watchfiles

from .build import build, build_post, get_favs
from .lib.meta import Meta
from .lib.util import PAGES, POSTS, RT, SITE, STATIC, init

HOST = '127.0.0.1'
PORT = 8000

def watch(post_id: str | None = None) -> None:

    paths = tuple([POSTS / post_id]) if post_id is not None else (
        PAGES, POSTS, STATIC, RT / 'categories.json'
    )

    with http.server.ThreadingHTTPServer(
        (HOST, PORT), functools.partial(http.server.SimpleHTTPRequestHandler, directory=str(SITE))
    ) as server:
        th = threading.Thread(target=server.serve_forever, daemon=True)
        th.start()
        print(f'Serving {SITE} at http://{HOST}:{PORT}/', flush=True)
        try:
            build()
            for _ in watchfiles.watch(*paths):
                try:
                    print('Detected changes, rebuilding...', flush=True)
                    if post_id is not None:
                        init()
                        build_post(Meta.all[post_id], get_favs())
                    else:
                        build()
                except Exception:
                    traceback.print_exc()
        except KeyboardInterrupt:
            pass
        finally:
            server.shutdown()
            th.join()

if __name__ == '__main__':
    watch(sys.argv[1] if len(sys.argv) > 1 else None)
