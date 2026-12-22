"""Tiny placeholder app so the Compose workflow runs end to end.

Replace with your real application. It only proves the container starts,
the port is reachable, and DATABASE_URL was passed through Compose.
"""
import os
from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = b"dev workflow app is up\n"
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    print("DATABASE_URL set:", bool(os.environ.get("DATABASE_URL")), flush=True)
    HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
