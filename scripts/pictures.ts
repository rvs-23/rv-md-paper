/**
 * Prints the pictures in the docs with the code as it is now: `npm run pictures`. Each
 * shows a few pages side by side. Run it after a change to how a page looks.
 */
import { copyFileSync, mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { prepare } from "../src/convert.js";
import type { CliLayer } from "../src/options.js";
import { closeMermaidBrowser, mermaidRenderer } from "../src/prepare/mmdc.js";
import { compile } from "../src/render.js";

interface Picture {
  file: string;
  pages: [note: string, page: number, flags: CliLayer][];
  /** Pixels to show from the top of each page. Without it, the whole page. */
  height?: number;
}

const PICTURES: Picture[] = [
  {
    file: "docs/pages.png",
    pages: [
      ["examples/guitar-app.md", 1, {}],
      ["tests/fixtures/ontology.md", 1, { type: "cornell" }],
      ["examples/guitar-app.md", 2, { "paper-bg": "coffee", headings: "mark" }],
    ],
  },
  { file: "docs/first-pdfs.png", pages: [["examples/stop.md", 1, {}], ["examples/stop-lesson.md", 1, {}]], height: 600 },
];

const PPI = 96;
const draw = mermaidRenderer();
if (!draw) throw new Error("The pictures show diagrams, so they need mermaid-cli: npm install -g @mermaid-js/mermaid-cli");

async function print({ file, pages, height }: Picture): Promise<void> {
  const dir = mkdtempSync(join(tmpdir(), "mdpdf-pictures-"));
  try {
    await Promise.all(pages.map(async ([note, , flags], i) => {
      const p = await prepare(note, flags, draw, true);
      await compile(p.typst, p.root, join(dir, `${i}.png`), { ppi: PPI });
    }));
    // One pixel is 0.75 pt at 96 ppi. In whole pixels no page is scaled, so no text loses a row.
    // Typst rounds a size up, so a hair less keeps it from adding a pixel.
    const images = pages.map(([, page], i) => {
      const name = `${i}-${page}.png`;
      const png = readFileSync(join(dir, name));
      const [w, h] = [16, 20].map((at) => `${png.readUInt32BE(at) * 0.75 - 0.001}pt`);
      const image = `image("/${name}", width: ${w}, height: ${h})`;
      return height ? `block(clip: true, height: ${height * 0.75}pt, ${image})` : image;
    }).join(", ");
    await compile(
      `#set page(width: auto, height: auto, margin: 30pt, fill: rgb("#C9D2DA"))\n#stack(dir: ltr, spacing: 30pt, ${images})\n`,
      dir, join(dir, "picture.png"), { ppi: PPI },
    );
    // A PNG gets its page number in its name.
    copyFileSync(join(dir, "picture-1.png"), file);
    console.log(`${file} is up to date`);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
}

try {
  await Promise.all(PICTURES.map(print));
} finally {
  await closeMermaidBrowser();
}
