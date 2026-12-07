from http.server import SimpleHTTPRequestHandler, HTTPServer

class H(SimpleHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"Hello from CI Pipeline App!")

HTTPServer(('0.0.0.0', 5000), H).serve_forever()
