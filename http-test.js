import http from 'k6/http';
import { check, sleep } from 'k6';

// HTTP-Modus: viele leichte virtuelle Nutzer, ohne Chromium und Seitenrendering.
export const options = {
  vus: Number(__ENV.VUS || 5),
  duration: __ENV.DURATION || '30s',
};

const url = __ENV.TARGET_URL;

export default function () {
  const response = http.get(url, { timeout: '10s' });
  check(response, {
    'Seite antwortet mit HTTP 2xx/3xx': (r) => r.status >= 200 && r.status < 400,
  });
  sleep(2 + Math.random() * 5);
}
