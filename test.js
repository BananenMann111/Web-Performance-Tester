import { browser } from 'k6/browser';
import { check, sleep } from 'k6';

// Browser-Modus: wenige echte Chromium-Browser, da jeder Browser viel RAM/CPU braucht.
export const options = {
  scenarios: {
    browser_visit: {
      executor: 'constant-vus',
      vus: Number(__ENV.VUS || 1),
      duration: __ENV.DURATION || '30s',
      options: { browser: { type: 'chromium' } },
    },
  },
};

const url = __ENV.TARGET_URL;

export default async function () {
  const page = await browser.newPage();
  try {
    const response = await page.goto(url, { waitUntil: 'networkidle', timeout: 30000 });
    check(response, {
      'Seite antwortet mit HTTP 2xx/3xx': (r) => r !== null && r.status() >= 200 && r.status() < 400,
    });
    await page.evaluate(() => window.scrollBy(0, Math.round(window.innerHeight * 0.7)));
    sleep(2 + Math.random() * 5);
    await page.evaluate(() => window.scrollTo(0, 0));
  } finally {
    await page.close();
  }
}
