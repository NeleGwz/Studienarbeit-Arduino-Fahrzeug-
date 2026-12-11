from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler

class Handler(SimpleHTTPRequestHandler):
    extensions_map = {**SimpleHTTPRequestHandler.extensions_map,
                      '.wasm': 'application/wasm', '.js': 'text/javascript',
                      '.html': 'text/html'}

print('Oeffne im Browser: http://localhost:8082')
ThreadingHTTPServer(('localhost', 8082), Handler).serve_forever()
