#!/usr/bin/env node

/**
 * Evaluate JavaScript in the running React Native app via Chrome DevTools Protocol.
 *
 * Usage:
 *   ./js-eval.js '<expression>'
 *   ./js-eval.js '__setSubscription("global_driver")'
 *   ./js-eval.js '__showSubscription()'
 */

const WebSocket = require('ws');
const { execSync } = require('child_process');

const expression = process.argv.slice(2).join(' ');

if (!expression) {
  console.error('Usage: js-eval.js \'<expression>\'');
  process.exit(1);
}

// Get the correct WebSocket URL from Metro
let wsUrl;
try {
  const json = JSON.parse(
    execSync('curl -s http://localhost:8081/json', { encoding: 'utf-8', timeout: 5000 })
  );
  if (!json.length) throw new Error('No targets');
  wsUrl = json[0].webSocketDebuggerUrl;
} catch {
  console.error('Could not connect to Metro on localhost:8081. Is the app running?');
  process.exit(1);
}

const ws = new WebSocket(wsUrl);

ws.on('open', () => {
  ws.send(JSON.stringify({
    id: 1,
    method: 'Runtime.evaluate',
    params: { expression, returnByValue: true, awaitPromise: true }
  }));
});

ws.on('message', (data) => {
  const { id, result, error } = JSON.parse(data.toString());
  if (id !== 1) return; // ignore other messages

  if (error) {
    console.error('Error:', error.message || JSON.stringify(error));
    ws.close();
    process.exit(1);
  }

  const r = result?.result;
  if (r?.type === 'undefined') {
    console.log('(undefined)');
  } else if (r?.value !== undefined) {
    console.log(typeof r.value === 'string' ? r.value : JSON.stringify(r.value, null, 2));
  } else if (r?.description) {
    console.log(r.description);
  } else {
    console.log(JSON.stringify(r, null, 2));
  }

  if (result?.exceptionDetails) {
    console.error('Exception:', result.exceptionDetails.text);
    if (result.exceptionDetails.exception?.description) {
      console.error(result.exceptionDetails.exception.description);
    }
    ws.close();
    process.exit(1);
  }

  ws.close();
  process.exit(0);
});

ws.on('error', (e) => {
  console.error('WebSocket error:', e.message);
  process.exit(1);
});

setTimeout(() => { console.error('Timeout'); process.exit(1); }, 10000);
