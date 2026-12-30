// Pagination promises, checked from positions the template records in debug mode.
import { describe, expect, it } from "vitest";
import { execFileSync } from "node:child_process";
import { mkdtempSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { prepare } from "../src/convert.js";
import { compile, queryPositions, type Position } from "../src/render.js";
import { SAMPLES, tokensFor } from "./samples.js";

const tokens = tokensFor();
const dir = mkdtempSync(join(tmpdir(), "mdpdf-layout-"));

/** A long lesson: sections with tall cues, code, tables and questions. */
function longLesson(): string {
  const parts = ["---\ntype: cornell\nlocator: Long\nseries: Test\n---\n# A long lesson\n"];
  for (let i = 1; i <= 14; i++) {
    parts.push(`## Section ${i}: ${"word ".repeat(i % 4)}title`);
    for (let c = 0; c < (i % 3) + 1; c++) {
      parts.push(`:::margin\n**Term ${i}.${c}** ${"A cue that runs over several lines in the narrow column. ".repeat((i % 4) + 1)}\n:::`);
    }
    parts.push("Body text. ".repeat(20 + (i % 5) * 25));
    if (i % 3 === 0) parts.push("```python\n" + Array.from({ length: 8 }, (_, k) => `x${k} = ${k}`).join("\n") + "\n```");
    if (i % 4 === 0) parts.push("| Stage | Tasks | Time |\n| --- | ---: | ---: |\n| map | 200 | 2.5 s |\n| reduce | 16 | 41 min |");
    if (i % 5 === 0) parts.push(`### Step ${i}\n\nMore text. `.repeat(3));
  }
  parts.push("## Knowledge check");
  for (let q = 1; q <= 6; q++) parts.push(`${q}. Question ${q}?\n\n> [!check]- Answer\n> ${"An answer that is several lines long in the cue. ".repeat(3)}`);
  parts.push("> [!summary]\n> A closing summary.");
  return parts.join("\n\n") + "\n";
}

async function positions(path: string, flags: Record<string, string> = {}): Promise<Position[]> {
  const p = await prepare(path, flags, null);
  return queryPositions(p.typst, p.root);
}

function bottomLimit(size: "A4" | "A5"): number {
  const pg = tokens.page[size];
  const ptPerMm = 72 / 25.4;
  return (pg.height - pg.side) * ptPerMm;
}

describe("pagination", () => {
  const long = join(dir, "long.md");
  writeFileSync(long, longLesson());

  for (const size of ["A4", "A5"] as const) {
    it(`every cue ends on its row's page (${size})`, async () => {
      const pos = await positions(long, { "page-size": size });
      const rows = pos.filter((p) => p.kind === "row");
      expect(rows.length).toBeGreaterThan(20);
      for (const r of rows) {
        const end = pos.find((p) => p.kind === "cue-end" && p.id === r.id);
        expect(end, `row ${r.id}`).toBeDefined();
        expect(end!.page, `row ${r.id} cue runs on`).toBe(r.page);
      }
    });
  }

  for (const [name, path] of Object.entries(SAMPLES)) {
    it(`no heading is stranded at a page bottom: ${name}`, async () => {
      const pos = await positions(path);
      const keep = tokens.component.keepWithNext;
      for (const h of pos.filter((p) => p.kind === "heading")) {
        expect(h.y + keep, `heading on page ${h.page} at ${h.y.toFixed(0)} pt`).toBeLessThanOrEqual(bottomLimit("A4") + 1);
      }
    });
  }
});

describe("short tables", () => {
  it("move whole instead of leaving a row on the next page", async () => {
    const table = "| When | Amount |\n|---|---|\n" + Array.from({ length: 6 }, (_, i) => `| Row ${i} | ${i} |`).join("\n");
    // With 24–26 filler lines a splittable table breaks across the page; sweep around that.
    for (let lines = 20; lines <= 30; lines += 2) {
      const file = join(dir, `table-${lines}.md`);
      writeFileSync(file, `# T\n\n${Array.from({ length: lines }, (_, i) => `Filler line ${i}.`).join("\n\n")}\n\n${table}\n`);
      const pos = await positions(file);
      const start = pos.find((p) => p.kind === "table")!;
      const end = pos.find((p) => p.kind === "table-end")!;
      expect(end.page, `${lines} filler lines`).toBe(start.page);
    }
  });
});

describe("lead-ins and long tables", () => {
  const rows = (n: number) => "| A | B |\n|---|---|\n" + Array.from({ length: n }, (_, i) => `| Row ${i} | ${i} |`).join("\n");
  const filler = (n: number) => Array.from({ length: n }, (_, i) => `Filler line ${i}.`).join("\n\n");

  it("a bold label or a colon line stays on the page of the block it introduces", async () => {
    for (const lead of ["**hogu**", "They are built the same way:"]) {
      for (let lines = 20; lines <= 30; lines++) {
        const file = join(dir, `lead-${lines}.md`);
        writeFileSync(file, `# T\n\n${filler(lines)}\n\n${lead}\n\n${rows(12)}\n`);
        const pos = await positions(file);
        const label = pos.find((p) => p.kind === "lead-in")!;
        const table = pos.find((p) => p.kind === "table")!;
        expect(table.page, `${lead} after ${lines} lines`).toBe(label.page);
      }
    }
  });

  it("a long table never starts with fewer than its first rows on the page", async () => {
    const rowPt = 18;
    for (let lines = 20; lines <= 30; lines++) {
      const file = join(dir, `long-${lines}.md`);
      writeFileSync(file, `# T\n\n${filler(lines)}\n\n${rows(15)}\n`);
      const pos = await positions(file);
      const table = pos.find((p) => p.kind === "table")!;
      // Room for the header and 3 rows below the table's start (tokens: table.keepRows).
      expect(table.y + rowPt * 4, `${lines} filler lines`).toBeLessThanOrEqual(bottomLimit("A4"));
    }
  });
});


/** Words on the same line whose boxes overlap, read from the PDF with poppler's pdftotext. */
function overlaps(pdf: string): string[] {
  const html = execFileSync("pdftotext", ["-bbox", pdf, "-"], { encoding: "utf8" });
  const bad: string[] = [];
  // Page by page: words on different pages can share a line position.
  for (const page of html.split("</page>")) {
    const words = [...page.matchAll(/<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="[\d.]+">([^<]*)<\/word>/g)]
      .map((m) => ({ x0: +m[1]!, y: +m[2]!, x1: +m[3]!, w: m[4]! }));
    for (const a of words) {
      for (const b of words) {
        if (a === b || Math.abs(a.y - b.y) > 1 || b.x0 <= a.x0) continue;
        if (b.x0 < a.x1 - 0.5) bad.push(`${a.w} / ${b.w}`);
      }
    }
  }
  return bad;
}

const hasPoppler = (() => {
  try {
    execFileSync("pdftotext", ["-v"], { stdio: "ignore" });
    return true;
  } catch {
    return false;
  }
})();

describe.skipIf(!hasPoppler)("wide tables", () => {
  it("a long word with underscores breaks inside its column", async () => {
    const note = join(dir, "long-word.md");
    writeFileSync(note, "| A | B |\n|---|---|\n| Averyveryverylongwordthatcannotbreakanywhere_and_goes_on_and_on_for_a_while | A short text beside it |\n");
    const { typst, root } = await prepare(note, {}, null);
    const pdf = join(dir, "long-word.pdf");
    await compile(typst, root, pdf);
    expect(overlaps(pdf)).toEqual([]);
  });

  const table = (cols: number, word: (i: number) => string) =>
    `| ${Array.from({ length: cols }, (_, i) => `Head ${i}`).join(" | ")} |\n|${"---|".repeat(cols)}\n` +
    Array.from({ length: 3 }, () => `| ${Array.from({ length: cols }, (_, i) => word(i)).join(" | ")} |`).join("\n");

  for (const [name, md] of [
    ["14 columns of real words", table(14, (i) => ["Godrej Florenne Premia", "Villa G+3, tier 1", "₹13,543", "1.05", "Discount"][i % 5]!)],
    ["20 columns of long words", table(20, (i) => `Valuation${i}`)],
  ] as const) {
    it(`keep every cell's text inside its column: ${name}`, async () => {
      const sub = mkdtempSync(join(dir, "wide-"));
      const file = join(sub, "note.md");
      writeFileSync(file, `# T\n\n${md}\n`);
      const p = await prepare(file, {}, null);
      await compile(p.typst, p.root, join(sub, "out.pdf"));
      expect(overlaps(join(sub, "out.pdf"))).toEqual([]);
    });
  }
});

describe.skipIf(!hasPoppler)("what fits on a page", () => {
  /** Every word of a note's PDF with its page and edges, in pt. */
  const words = async (md: string, flags: Record<string, string> = {}, sub = mkdtempSync(join(dir, "fit-"))) => {
    writeFileSync(join(sub, "note.md"), md);
    const p = await prepare(join(sub, "note.md"), flags, null);
    const out = join(sub, "out.pdf");
    await compile(p.typst, p.root, out);
    return execFileSync("pdftotext", ["-bbox", out, "-"], { encoding: "utf8" }).split("</page>").flatMap((page, i) =>
      [...page.matchAll(/<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="[\d.]+">([^<]*)<\/word>/g)]
        .map((m) => ({ page: i + 1, x0: +m[1]!, y: +m[2]!, x1: +m[3]!, w: m[4]! })));
  };
  const pt = 72 / 25.4;
  const left = tokens.page.A4.side * pt;
  const right = (tokens.page.A4.width - tokens.page.A4.side) * pt;

  it.each(["anek", "atkinson"])("every line has the same height, whatever script is in it (%s)", async (font) => {
    const all = await words("# T\n\nline one  \nline मराठी हिन्दी  \nline ಕೂತ್ಕೊಳ್ಳಿ ಕನ್ನಡ  \nline ❗ sign  \nline `code` here  \nline six\n", { font });
    const y = all.filter((x) => x.w === "line").map((x) => x.y);
    expect(y).toHaveLength(6);
    for (let i = 1; i < y.length; i++) expect(y[i]! - y[i - 1]!, `line ${i + 1}`).toBeCloseTo(y[1]! - y[0]!, 1);
  });

  it("a formula wider than the page shrinks to fit beside its number", async () => {
    const long = Array.from({ length: 14 }, (_, i) => `f_{${i}}`).join(" \\times ");
    const all = await words(`# T\n\n$$\\text{Start} = ${long} \\times \\text{End}$$\n`);
    const at = (w: string) => all.find((x) => x.w.includes(w))!;
    expect(at("Start").x0).toBeGreaterThanOrEqual(left - 1);
    expect(at("(1)").x1).toBeLessThanOrEqual(right + 1);
    expect(at("End").x1).toBeLessThan(at("(1)").x0);
  });

  it("a formula too long to shrink breaks into lines, and still counts", async () => {
    const sum = Array.from({ length: 80 }, (_, i) => `z_{${i}}`).join("+");
    const all = await words(`# T\n\n$$${sum}$$\n\n$$\\text{Next}$$ {#eq:n}\n\nSee [@eq:n].\n`);
    for (const x of all) expect(x.x1, x.w).toBeLessThanOrEqual(right + 1);
    const y = all.filter((x) => x.w.startsWith("𝑧")).map((x) => x.y);
    expect(Math.max(...y) - Math.min(...y)).toBeGreaterThan(40);
    const numbers = all.filter((x) => /^\(\d\)/.test(x.w));
    expect(numbers.map((x) => x.w.slice(0, 3))).toEqual(["(1)", "(2)", "(2)"]);
  });

  it("a wide matrix can't break, so it shrinks as far as it must", async () => {
    const cells = Array.from({ length: 9 }, (_, i) => `\\text{Column${i}abc}`).join(" & ");
    const all = await words(`# T\n\n$$\\begin{pmatrix} ${cells} \\end{pmatrix}$$\n`);
    const last = all.find((x) => x.w.includes("Column8"))!;
    expect(last.x1).toBeLessThan(all.find((x) => x.w.includes("(1)"))!.x0);
  });

  it("the column with the most text gets the most room", async () => {
    // Many points, each as short as the other cells: only together are they long.
    const notes = Array.from({ length: 12 }, (_, i) => `Point ${i} is about as long as a cell`).join("<br>");
    const row = `| Embassy Springs front parcel, row house | Devanahalli, off the airport road | From 4.60 all in, one listing | ${notes} |`;
    const all = await words(`# T\n\n| Project | Area | Price | Notes |\n|---|---|---|---|\n${row}\n${row}\n`);
    const x = ["Project", "Area", "Price", "Notes"].map((w) => all.find((a) => a.w === w)!.x0);
    const widths = [...x.slice(1), right].map((e, i) => e - x[i]!);
    for (const w of widths.slice(0, 3)) expect(widths[3]!).toBeGreaterThan(w * 1.5);
  });

  it("a long code block starts with several lines, never one at the foot of a page", async () => {
    const code = "```yaml\n" + Array.from({ length: 20 }, (_, i) => `key${i}: 1`).join("\n") + "\n```";
    for (let lines = 22; lines <= 30; lines++) {
      const all = await words(`# T\n\n${Array.from({ length: lines }, (_, i) => `Filler ${i}.`).join("\n\n")}\n\n${code}\n`);
      const keys = all.filter((x) => /^key\d/.test(x.w));
      expect(keys.filter((x) => x.page === keys[0]!.page).length, `${lines} filler lines`).toBeGreaterThanOrEqual(4);
    }
  });

  it.each([
    ["cornell", "CITE this.[^a] A second line of text follows here."],
    ["cornell", "> [!tip] Tip\n> A claim to CITE.[^a]"],
    ["cornell", "| A | B |\n|---|---|\n| CITE[^a] | 1 |\n| x | 2 |\n| y | 3 |"],
    ["note", "Text that has to CITE a [page](https://example.com/SOURCE)."],
    ["note", "- CITE[^a]\n- Another point"],
    ["cornell", `### Row\n\n'${"Plain words that go on and on. ".repeat(10)}' CITE[^a]`],
    ["note", "\u0060\u0060\u0060text\nCITE\n2\n3\n4\n5\n6\n\u0060\u0060\u0060"],
  ])("a footnote stays on the page of its line (%s: %s)", async (type, text) => {
    // Around the end of a page, one length in every few used to leave the footnote behind.
    const lengths = Array.from({ length: 9 }, (_, i) => 16 + i);
    const apart = await Promise.all(lengths.map(async (n) => {
      const filler = Array.from({ length: n }, (_, i) => `Filler ${i}.`).join("\n\n");
      const all = await words(`# T\n\n## One\n\n${filler}\n\n## Two${text.includes("[") ? "" : "[^a]"}\n\n${text}\n\n[^a]: SOURCE of it.\n`, { type });
      const page = (w: string) => all.find((x) => x.w.includes(w))!.page;
      return page("CITE") === page("SOURCE") ? null : n;
    }));
    expect(apart.filter((n) => n !== null)).toEqual([]);
  });

  it("the footnotes of something longer than a page stay near their lines", async () => {
    const ids = [..."abcdefghijkl"];
    const text = ids.map((id) => `${"Many words here. ".repeat(24)}CITE${id}[^${id}]`);
    const notes = ids.map((id) => `[^${id}]: SOURCE${id} of it.`).join("\n");
    const embed = mkdtempSync(join(dir, "embed-"));
    writeFileSync(join(embed, "long.md"), `${text.join("\n\n")}\n\n${notes}\n`);
    const cases: [string, string, string?][] = [
      ["note", "## Head\n\n![[long]]\n", embed],
      ["cornell", `## Head\n\nText.\n\n${["> [!summary]", ...text].join("\n>\n> ")}\n\n${notes}\n`],
      ["note", `| A | B |\n|---|---|\n${text.slice(0, 7).map((x) => `| ${x} | ${"More words. ".repeat(30)} |`).join("\n")}\n\n${notes}\n`],
    ];
    for (const [type, md, sub] of cases) {
      const all = await words(`# T\n\n${md}`, { type }, sub);
      const page = (w: string) => all.find((x) => x.w.startsWith(w))?.page;
      const pages = ids.map((id) => [page(`CITE${id}`), page(`SOURCE${id}`)]).filter(([cite]) => cite) as [number, number][];
      expect(Math.max(...pages.map(([cite]) => cite))).toBeGreaterThan(1);
      for (const [cite, source] of pages) expect(Math.abs(cite - source), `${type}: ${pages.join(" | ")}`).toBeLessThanOrEqual(1);
    }
  });

  it.each(["", "[^a]"])("two headings in a row stay with the text under them (note: '%s')", async (cite) => {
    const lengths = Array.from({ length: 12 }, (_, i) => 14 + i);
    const apart = await Promise.all(lengths.map(async (n) => {
      const filler = Array.from({ length: n }, (_, i) => `Filler ${i}.`).join("\n\n");
      const table = "| A | B |\n|---|---|\n| x | 1 |\n| y | 2 |\n| z | 3 |";
      const all = await words(`# T\n\n${filler}\n\n## Upper\n\n### Middle${cite}\n\n#### Lower\n\n${table}\n\n[^a]: Source.\n`);
      const page = (w: string) => all.find((x) => x.w.startsWith(w))!.page;
      return new Set(["Upper", "Middle", "Lower", "x"].map(page)).size === 1 ? null : n;
    }));
    expect(apart.filter((n) => n !== null)).toEqual([]);
  });

  it("a word longer than the line breaks: in the title, a heading, text and a list", async () => {
    const long = "Donaudampfschifffahrtsgesellschaft".repeat(4);
    const all = await words(`# ${long}\n\n## ${long}\n\nText ${long}\n\n- ${long}\n\n> [!note] ${long}\n> ${long}\n`);
    // Typst 0.14 counts the invisible break after the last letter: about 3 pt in a title.
    for (const x of all) expect(x.x1, x.w).toBeLessThanOrEqual(right + 4);
  });

  it("a row in a table with pictures never splits across two pages", async () => {
    const text = `${"One sentence about this screen that takes some room. ".repeat(10)}Lastword`;
    for (let lines = 19; lines <= 25; lines++) {
      const sub = mkdtempSync(join(dir, "row-"));
      writeFileSync(join(sub, "pic.png"), readFileSync(join(process.cwd(), "examples/images/circle-of-fifths.png")));
      const filler = Array.from({ length: lines }, (_, i) => `Filler ${i}.`).join("\n\n");
      const all = await words(`# T\n\n${filler}\n\n| A | B |\n|---|---|\n| ![\\|24](pic.png) | ok |\n| Second | ${text} |\n`, {}, sub);
      const page = (w: string) => all.find((x) => x.w === w)!.page;
      expect(page("Lastword"), `${lines} filler lines`).toBe(page("Second"));
    }
  });

  it("a picture alone in a table cell is as wide as the cell; one in a sentence stays small", async () => {
    const pic = join(process.cwd(), "examples/images/circle-of-fifths.png");
    const sub = mkdtempSync(join(dir, "pic-"));
    writeFileSync(join(sub, "pic.png"), readFileSync(pic));
    writeFileSync(join(sub, "note.md"), "# T\n\n| One | Two |\n|---|---|\n| ![](pic.png) | some ![](pic.png) text |\n");
    const p = await prepare(join(sub, "note.md"), {}, null);
    const out = join(sub, "out.pdf");
    await compile(p.typst, p.root, out);
    // Printed width in pt: pixels over the resolution pdfimages reports.
    const sizes = execFileSync("pdfimages", ["-list", out], { encoding: "utf8" }).split("\n").slice(2).filter((l) => / image /.test(l))
      .map((l) => l.trim().split(/\s+/)).map((c) => (Number(c[3]) / Number(c[12])) * 72);
    expect(Math.max(...sizes)).toBeGreaterThan((right - left) * 0.3);
    expect(Math.min(...sizes)).toBeLessThan(20);
  });
});

describe.skipIf(!hasPoppler)("lists in cues", () => {
  const lesson = [
    "---\ntype: cornell\n---\n# T\n\n## Part\n",
    ":::margin\n- alpha\n- longest item\n\n:::\n\n:::margin\n1. gamma\n:::\n\nBody text.\n",
    "1. Question?\n\n> [!check]- Answer\n> - delta\n",
  ].join("\n");
  /** The words of a PDF with their left and right edges, in pt. */
  const words = async (flags: Record<string, string>, md = lesson) => {
    const vault = mkdtempSync(join(tmpdir(), "mdpdf-cue-"));
    writeFileSync(join(vault, "note.md"), md);
    const p = await prepare(join(vault, "note.md"), flags, null);
    const out = join(vault, "out.pdf");
    await compile(p.typst, p.root, out);
    const html = execFileSync("pdftotext", ["-bbox", out, "-"], { encoding: "utf8" });
    return [...html.matchAll(/<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="[\d.]+">([^<]*)<\/word>/g)]
      .map((m) => ({ x0: +m[1]!, y: +m[2]!, x1: +m[3]!, w: m[4]! }));
  };

  it.each(["left", "right"])("a %s cue keeps each marker beside its text", async (side) => {
    const all = await words({ "cue-side": side });
    // The side option took effect: the heading sits on that side of the body.
    expect(all.find((x) => x.w === "Part")!.x0 < all.find((x) => x.w === "Body")!.x0).toBe(side === "left");
    const at = (w: string) => all.find((x) => x.w === w)!;
    for (const w of ["alpha", "longest", "gamma", "delta"]) {
      const text = at(w);
      const marker = all.filter((x) => Math.abs(x.y - text.y) < 6 && x.x1 <= text.x0).sort((a, b) => b.x1 - a.x1)[0]!;
      expect(text.x0 - marker.x1, w).toBeLessThan(20);
    }
    // Items share one left edge.
    expect(at("alpha").x0).toBeCloseTo(at("longest").x0, 1);
    // In a left cue, the longest line reaches the column's right edge, as the heading does.
    if (side === "left") expect(Math.abs(at("item").x1 - at("Part").x1)).toBeLessThan(1.5);
  });

  it.each(["left", "right"])("a word wider than a %s cue breaks instead of running out of it", async (side) => {
    const long = "a_very_long_unbroken_identifier_name_here_ok";
    const md = `---\ntype: cornell\n---\n# T\n\n## ${"heading".repeat(6)}\n\n:::margin\n${long}\n\n- ${long}\n- \`${long}\`\n:::\n\nBody.\n\n1. Q?\n\n> [!check]- Answer\n> ${"answer".repeat(8)}\n`;
    const all = await words({ "cue-side": side }, md);
    const cue = tokensFor({ type: "cornell" }).page.A4.cue * (72 / 25.4);
    for (const w of all.filter((x) => /heading|very|identifier|answer/.test(x.w))) expect(w.x1 - w.x0, w.w).toBeLessThan(cue + 1);
  });
});
