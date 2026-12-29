/**
 * Prints the 20 sample PDFs into samples/: `npm run samples`. Between them they show
 * every flag, both kinds of page and every kind of content, to look through after a
 * change to the design.
 */
import { mkdirSync } from "node:fs";
import { prepare } from "../src/convert.js";
import type { CliLayer } from "../src/options.js";
import { closeMermaidBrowser, mermaidRenderer } from "../src/prepare/mmdc.js";
import { compile } from "../src/render.js";

const note = (name: string): string => `examples/${name}.md`;
const fixture = (name: string): string => `tests/fixtures/${name}.md`;

const SAMPLES: [name: string, note: string, flags: CliLayer][] = [
  ["01-note", note("guitar-app"), {}],
  ["02-note-linen-atkinson", note("guitar-app"), { "paper-bg": "linen", font: "atkinson" }],
  ["03-note-coffee-marks", note("guitar-app"), { "paper-bg": "coffee", headings: "mark" }],
  ["04-note-rail-tight", note("guitar-app"), { layout: "rail", spacing: "tight", headings: "fills" }],
  ["05-note-without-accents", note("guitar-app"), { accent: "none", logo: "capitals" }],
  ["06-note-a5", note("guitar-app"), { "page-size": "A5" }],
  ["07-note-landscape", note("guitar-app"), { orientation: "landscape", accent: "blue" }],
  ["08-cover-contents-watermark", note("spark-skew"), { cover: true, toc: true, watermark: "Draft", headings: "numbers" }],
  ["09-lesson", fixture("ontology"), { type: "cornell" }],
  ["10-lesson-coffee-right", fixture("ontology"), { type: "cornell", "paper-bg": "coffee", "cue-side": "right" }],
  ["11-lesson-linen-marks", fixture("ontology"), { type: "cornell", "paper-bg": "linen", headings: "mark", logo: "cube" }],
  ["12-lesson-pictures-maths", note("guitar-201"), { type: "cornell" }],
  ["13-lesson-code", note("word-counter"), { type: "cornell", font: "atkinson", accent: "espresso" }],
  ["14-lesson-knowledge-check", note("tmux-101"), { type: "cornell", headings: "fills" }],
  ["15-lesson-a5", note("tmux-101"), { type: "cornell", "page-size": "A5" }],
  ["16-hindi-kannada", note("essay-scripts"), { lang: "hi" }],
  ["17-every-obsidian-element", fixture("vault/notes/components"), { type: "note" }],
  ["18-page-features", fixture("features"), { type: "note", logo: "name" }],
  ["19-every-diagram", fixture("mermaid-all"), { type: "note" }],
  ["20-difficult-diagrams", fixture("mermaid-hostile"), { type: "note", "paper-bg": "linen" }],
];

mkdirSync("samples", { recursive: true });
const draw = mermaidRenderer();
if (!draw) console.error("mermaid-cli not found: diagrams print as code");
const results = await Promise.allSettled(SAMPLES.map(async ([name, path, flags]) => {
  const p = await prepare(path, flags, draw, true);
  const { warnings } = await compile(p.typst, p.root, `samples/${name}.pdf`);
  for (const w of [...p.warnings, ...warnings]) console.error(`${name}: ${w}`);
}));
await closeMermaidBrowser();
results.forEach((r, i) => { if (r.status === "rejected") console.error(`${SAMPLES[i]![0]} failed: ${(r.reason as Error).message}`); });
console.log(`${results.filter((r) => r.status === "fulfilled").length} of ${SAMPLES.length} PDFs in samples/`);
process.exitCode = results.some((r) => r.status === "rejected") ? 1 : 0;
