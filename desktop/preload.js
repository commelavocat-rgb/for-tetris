// Runs in the renderer context before the page loads.
// Keep this minimal — contextIsolation: true means the page cannot access Node APIs.
window.addEventListener('DOMContentLoaded', () => {
  // Suppress service-worker registration in Electron (file:// doesn't support SW)
  if (navigator.serviceWorker) {
    Object.defineProperty(navigator, 'serviceWorker', {
      get: () => ({ register: () => Promise.resolve(), ready: Promise.resolve({}) }),
    });
  }
});
