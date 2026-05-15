import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { extname, join, resolve } from 'node:path';

const host = '127.0.0.1';
const port = Number(process.env.PORT || 8080);
const root = resolve('build/web');

const contentTypes = {
  '.css': 'text/css',
  '.html': 'text/html',
  '.ico': 'image/x-icon',
  '.js': 'text/javascript',
  '.json': 'application/json',
  '.png': 'image/png',
  '.svg': 'image/svg+xml',
  '.wasm': 'application/wasm',
};

const server = createServer(async (request, response) => {
  const urlPath = decodeURIComponent(request.url?.split('?')[0] || '/');
  const requestedPath = resolve(join(root, urlPath === '/' ? 'index.html' : urlPath));
  const filePath = requestedPath.startsWith(root) ? requestedPath : join(root, 'index.html');

  try {
    const data = await readFile(filePath);
    response.writeHead(200, {
      'Content-Type': contentTypes[extname(filePath)] || 'application/octet-stream',
    });
    response.end(data);
  } catch {
    const fallback = await readFile(join(root, 'index.html'));
    response.writeHead(200, {'Content-Type': 'text/html'});
    response.end(fallback);
  }
});

server.listen(port, host, () => {
  console.log(`Serving Flutter web build at http://${host}:${port}`);
});

