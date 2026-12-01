import assert from 'node:assert/strict';
import { once } from 'node:events';
import test from 'node:test';
import app from './app.js';

test('serves the health endpoint at root and under the deployment prefix', async (t) => {
  const server = app.listen(0, '127.0.0.1');
  await once(server, 'listening');
  t.after(() => new Promise((resolve) => server.close(resolve)));

  const { port } = server.address();

  for (const path of ['/health', '/click-collect/health']) {
    const response = await fetch(`http://127.0.0.1:${port}${path}`);

    assert.equal(response.status, 200, `GET ${path}`);
    assert.deepEqual(await response.json(), { status: 'ok' });
  }
});
