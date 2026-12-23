import '@testing-library/jest-dom/vitest';

// Node 25+ ships its own Web Storage globals, and `localStorage` is undefined
// unless Node is started with a storage file. Vitest leaves globals that Node
// already defines alone, so tests would get those instead of jsdom's. Always
// use jsdom's, as in the browser.
const { jsdom } = globalThis as unknown as {
  jsdom?: { window: Window & typeof globalThis };
};
if (jsdom) {
  for (const key of ['Storage', 'localStorage', 'sessionStorage'] as const) {
    Object.defineProperty(globalThis, key, {
      configurable: true,
      writable: true,
      value: jsdom.window[key],
    });
  }
}
