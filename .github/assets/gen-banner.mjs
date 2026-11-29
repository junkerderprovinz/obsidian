/**
 * Generates the Obsidian README banners (theme-adaptive pair, 1600x500):
 *   obsidian-banner.svg / .png      : white bg, Obsidian mark, black wordmark, grey claim
 *   obsidian-banner-dark.svg / .png : GitHub-dark #0d1117, white wordmark, lighter grey claim
 * The README serves the pair via <picture> (prefers-color-scheme).
 *
 * House banner standard: the mark (icon.svg, Obsidian's own logo, embedded
 * unchanged in both themes) is left-anchored at x=165, 400px tall. Obsidian's
 * brand guidelines ask for the purple mark with black or white text, so the
 * wordmark is the logotype from their lockup at obsidian.md/brand, not a font.
 * The claim in Bree Light grey sits under it, left-aligned. The claim is
 * rendered to vector paths (opentype.js), so the SVG needs no font.
 *
 * Deps: `npm i -g @resvg/resvg-js opentype.js`. Bree is read as TTF from
 * HOUSE_FONTS (default %LOCALAPPDATA%\halleluja-fonts). Run:
 *   node .github/assets/gen-banner.mjs
 */
import { readFileSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { tmpdir } from "node:os";
import { createRequire } from "node:module";
import { execSync } from "node:child_process";

const require = createRequire(import.meta.url);
const gRoot = execSync("npm root -g").toString().trim();
const opentype = require(`${gRoot}/opentype.js`);
const { Resvg } = require(`${gRoot}/@resvg/resvg-js`);
const __dir = dirname(fileURLToPath(import.meta.url));

const NAME = "Obsidian";
const CLAIM = "Your second brain, behind your own walls.";
const W = 1600, H = 500;
const LH = 400;                     // mark height (house standard), square
const startX = 165;                 // left-anchor (house standard)
const gap = 70;                     // mark-to-wordmark gap
const wordH = 100;                  // wordmark height from the top of the b to the baseline
const claimSize = 44, lineGap = 26; // wordmark -> claim gap
const THEMES = [
  { suffix: "",      bg: "#ffffff", name: "#000000", claim: "#5a5d5e" },
  { suffix: "-dark", bg: "#0d1117", name: "#ffffff", claim: "#9aa4ad" },
];

// The logotype path from obsidian-logo-text-black.svg, in its 143x25 viewBox.
// It spans x 29.63 to 143 and y 4.52 to 22.37.
const WORDMARK = "M39.93 4.52c-5.98 0-10.3 3.77-10.3 8.93 0 5.15 4.32 8.92 10.3 8.92 5.96 0 10.28-3.77 10.28-8.92 0-5.16-4.32-8.93-10.28-8.93Zm0 3.5c3.6 0 6.18 2.15 6.18 5.43 0 3.27-2.58 5.42-6.18 5.42-3.61 0-6.2-2.15-6.2-5.42 0-3.28 2.59-5.43 6.2-5.43Zm15.81 12.63c.87.94 2.48 1.72 4.6 1.72 4.34 0 6.88-3 6.88-6.61 0-3.64-2.54-6.63-6.88-6.63-2.12 0-3.73.8-4.6 1.71V4.8h-3.86v17.3h3.86v-1.45Zm-.12-4.96c0-2 1.71-3.45 3.93-3.45 2.12 0 3.9 1.25 3.9 3.52s-1.78 3.5-3.9 3.5c-2.22 0-3.93-1.43-3.93-3.43v-.14ZM67.63 20c1.47 1.5 4.29 2.37 7.23 2.37 3.98 0 6.97-1.45 6.97-4.42 0-2.89-2.85-3.44-6.1-3.83-2.75-.31-3.6-.39-3.6-1.08 0-.66.87-1.07 2.51-1.07 1.98 0 3.7.6 4.85 1.67l2-2.32c-1.28-1.23-3.66-2.2-6.65-2.2-4.03 0-6.51 1.75-6.51 4.35 0 2.72 2.53 3.33 5.57 3.71 2.84.34 4.05.34 4.05 1.18 0 .8-1.06 1.14-2.8 1.14a8.24 8.24 0 0 1-5.7-2.08L67.64 20ZM83.22 8.1h3.93V4.78h-3.93v3.3Zm3.88 1.3h-3.86v12.7h3.86V9.4Zm13.18 11.25v1.45h3.86V4.8h-3.86v6.05a6.35 6.35 0 0 0-4.6-1.71c-4.34 0-6.87 2.99-6.87 6.63 0 3.62 2.53 6.6 6.87 6.6 2.12 0 3.74-.77 4.6-1.7Zm.13-4.96v.14c0 2-1.72 3.43-3.94 3.43-2.12 0-3.9-1.23-3.9-3.5s1.78-3.52 3.9-3.52c2.22 0 3.94 1.45 3.94 3.45Zm6.07-7.59h3.93V4.78h-3.93v3.3Zm3.88 1.3h-3.85v12.7h3.85V9.4Zm7.04 12.97c2.24 0 4.07-.66 5.23-1.67.65 1.2 2.2 1.93 5.02 1.4v-2.84c-1.36.29-1.64-.03-1.64-.7v-4.63c0-3.19-2.4-4.8-6.44-4.8-3.5 0-6.3 1.52-7.09 3.8l3.47.95c.39-.99 1.71-1.71 3.45-1.71 2.05 0 2.87.77 2.87 1.73v.08l-5.06.45c-3 .3-5.19 1.52-5.19 4 0 2.51 2.24 3.94 5.38 3.94Zm4.87-5.14c0 1.47-2.2 2.32-4.17 2.32-1.5 0-2.34-.44-2.34-1.26 0-.84.67-1.16 2-1.28l4.5-.45v.67Zm6.7 4.87h3.86v-6.08c0-2.19 1.2-3.47 3.3-3.47 1.98 0 3.01 1.3 3.01 3.45v6.1H143v-7.23c0-3.52-2.24-5.74-5.54-5.74a6.3 6.3 0 0 0-4.63 1.8V9.4h-3.86v12.7Z";
const WM = { x0: 29.63, x1: 143, y0: 4.52, y1: 22.37 };

// The house typeface is licensed, so it is read from a local folder and never committed.
const fonts = process.env.HOUSE_FONTS ?? join(process.env.LOCALAPPDATA ?? tmpdir(), "halleluja-fonts");
const bree = opentype.parse(readFileSync(join(fonts, "bree-light.ttf")).buffer);

// The mark's own markup, nested as an <svg> so its gradients keep their ids.
const mark = readFileSync(join(__dir, "icon.svg"), "utf8")
  .replace(/^<svg\b/, `<svg x="${startX}" y="${(H - LH) / 2}" width="${LH}" height="${LH}"`);

const scale = wordH / (WM.y1 - WM.y0);
const textX = startX + LH + gap;
const em = (f, s) => s / f.unitsPerEm;
const claimAsc = bree.ascender * em(bree, claimSize);
const claimDesc = -bree.descender * em(bree, claimSize);
const blockH = wordH + lineGap + claimAsc + claimDesc;
const top = (H - blockH) / 2;
const claimBaseline = top + wordH + lineGap + claimAsc;
const wordTransform = `translate(${(textX - WM.x0 * scale).toFixed(2)} ${(top - WM.y0 * scale).toFixed(2)}) scale(${scale.toFixed(4)})`;
// One <path> per glyph: resvg's tessellator can silently abort a merged
// multi-subpath path partway through, and per-glyph paths sidestep that.
const claimD = bree.getPaths(CLAIM, textX, claimBaseline, claimSize).map((p) => p.toPathData(2)).filter(Boolean);
const paths = (ds, fill) => ds.map((d) => `<path d="${d}" fill="${fill}"/>`).join("");

for (const t of THEMES) {
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" role="img" aria-label="${NAME}">
  <rect width="${W}" height="${H}" fill="${t.bg}"/>
  ${mark.trim()}
  <path transform="${wordTransform}" d="${WORDMARK}" fill="${t.name}"/>
  ${paths(claimD, t.claim)}
</svg>
`;
  writeFileSync(join(__dir, `obsidian-banner${t.suffix}.svg`), svg);
  const png = new Resvg(svg, { fitTo: { mode: "width", value: W }, background: t.bg }).render().asPng();
  writeFileSync(join(__dir, `obsidian-banner${t.suffix}.png`), png);
  console.log(`wrote obsidian-banner${t.suffix}.svg + .png`);
}
console.log(`claim: "${CLAIM}"`);
