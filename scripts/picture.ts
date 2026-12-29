/**
 * Prints the picture at the top of the README, docs/pages.png: `npm run picture`. It
 * shows three pages side by side, printed by the code as it is now. Run it after a
 * change to how a page looks.
 */
import { copyFileSync, mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { prepare } from "../src/convert.js";
import type { CliLayer } from "../src/options.js";
import { closeMermaidBrowser, mermaidRenderer } from "../src/prepare/mmdc.js";
import { compile } from "../src/render.js";

const PAGES: [note: string, page: number, flags: CliLayer][] = [
  ["examples/guitar-app.md", 1, {}],
  ["tests/fixtures/ontology.md", 1, { type: "cornell" }],
  ["examples/guitar-app.md", 2, { "paper-bg": "coffee", headings: "mark" }],
];

const PPI = 96;
const draw = mermaidRenderer();
if (!draw) throw new Error("The picture shows diagrams, so it needs mermaid-cli: npm install -g @mermaid-js/mermaid-cli");
const dir = mkdtempSync(join(tmpdir(), "mdpdf-picture-"));
try {
  await Promise.all(PAGES.map(async ([note, , flags], i) => {
    const p = await prepare(note, flags, draw, true);
    await compile(p.typst, p.root, join(dir, `${i}.png`), { ppi: PPI });
  }));
  // One pixel is 0.75 pt at 96 ppi. In whole pixels no page is scaled, so no text loses a row.
  // Typst rounds a size up, so a hair less keeps it from adding a pixel.
  const images = PAGES.map(([, page], i) => {
    const file = `${i}-${page}.png`;
    return `image("/${file}", width: ${readFileSync(join(dir, file)).readUInt32BE(16) * 0.75 - 0.001}pt)`;
  }).join(", ");
  await compile(
    `#set page(width: auto, height: auto, margin: 30pt, fill: rgb("#C9D2DA"))\n#stack(dir: ltr, spacing: 30pt, ${images})\n`,
    dir, join(dir, "picture.png"), { ppi: PPI },
  );
  // A PNG gets its page number in its name.
  copyFileSync(join(dir, "picture-1.png"), "docs/pages.png");
} finally {
  await closeMermaidBrowser();
  rmSync(dir, { recursive: true, force: true });
}
console.log("docs/pages.png is up to date");
