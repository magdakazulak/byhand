// Builds public/writing-sheet-en.pdf and public/writing-sheet-pl.pdf from tools/writing-sheet.html.
// Needs Playwright: NODE_PATH=$(npm root -g) node tools/make-writing-sheet.js
const path = require("path");
const { chromium } = require("playwright");

(async () => {
  const src = "file://" + path.join(__dirname, "writing-sheet.html");
  const browser = await chromium.launch();
  const page = await browser.newPage();
  for (const lang of ["en", "pl"]) {
    const out = path.join(__dirname, "..", "public", `writing-sheet-${lang}.pdf`);
    await page.goto(src + "?lang=" + lang);
    await page.evaluate(() => document.fonts.ready);
    await page.pdf({ path: out, format: "A4", printBackground: true, preferCSSPageSize: true });
    console.log("Wrote " + out);
  }
  await browser.close();
})();
