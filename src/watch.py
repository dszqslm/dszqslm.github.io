import functools
import http.server
import threading
import traceback

import watchfiles

from .build import build
from .lib.util import PAGES, POSTS, RT, SITE, STATIC

HOST = '127.0.0.1'
PORT = 8000

def watch() -> None:

    with http.server.ThreadingHTTPServer(
        (HOST, PORT), functools.partial(http.server.SimpleHTTPRequestHandler, directory=str(SITE))
    ) as server:
        th = threading.Thread(target=server.serve_forever, daemon=True)
        th.start()
        print(f'Serving {SITE} at http://{HOST}:{PORT}/', flush=True)
        try:
            build()
            for _ in watchfiles.watch(PAGES, POSTS, STATIC, RT / 'categories.json'):
                try:
                    print('Detected changes, rebuilding...', flush=True)
                    build()
                except Exception:
                    traceback.print_exc()
        except KeyboardInterrupt:
            pass
        finally:
            server.shutdown()
            th.join()

if __name__ == '__main__':
    watch()
