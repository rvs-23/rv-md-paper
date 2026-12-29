// The flags that set the look: what each changes, that every paper and accent prints
// only its own colours and stays readable, and that each font prints in its faces.
import { describe, expect, it } from "vitest";
import { execFileSync } from "node:child_process";
import { existsSync, mkdtempSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { main, papers, second } from "rv-design-tokens";
import { mermaidLook, prepare } from "../src/convert.js";
import { lookMark } from "../src/look.js";
import { OptionError, resolveOptions } from "../src/options.js";
import { compile, queryPositions } from "../src/render.js";
import { resolveTheme, Raw } from "../src/theme.js";
import { SAMPLES, tokensFor } from "./samples.js";

const dir = mkdtempSync(join(tmpdir(), "mdpdf-look-"));
/** The two designs the package draws, as flags. */
const LOOKS = [["Snow and Anek", {}], ["Linen and Atkinson", { "paper-bg": "linen", font: "atkinson" }]] as const;
const PAPERS = Object.entries(papers);
const ACCENTS = ["both", "blue", "espresso", "none"] as const;

const hasPoppler = (() => {
  try {
    execFileSync("pdffonts", ["-v"], { stdio: "ignore" });
    return true;
  } catch {
    return false;
  }
})();

interface Word { text: string; left: number; right: number; top: number }

/** Every word of a printed note with its place on the page, in points. */
async function wordsOf(name: string, source: string, flags: Record<string, string>): Promise<Word[]> {
  const note = join(dir, `${name}.md`);
  writeFileSync(note, source);
  const p = await prepare(note, flags, null);
  const pdf = join(dir, `${name}.pdf`);
  await compile(p.typst, p.root, pdf);
  const html = execFileSync("pdftotext", ["-bbox", pdf, "-"], { encoding: "utf8" });
  return [...html.matchAll(/<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="[\d.]+">([^<]*)<\/word>/g)]
    // Without the invisible places where code may break.
    .map((m) => ({ text: m[4]!.replaceAll("\u200b", ""), left: Number(m[1]), top: Number(m[2]), right: Number(m[3]) }));
}

describe("the flags", () => {
  const DEFAULTS = {
    type: "note", paperBg: "snow", accent: "both", font: "anek", spacing: "normal",
    headings: "written", logo: "mark", layout: "open", sign: undefined,
  };

  it("default to a note on snow, in Anek, with both accents", () => {
    expect(resolveOptions({}, {})).toMatchObject(DEFAULTS);
  });

  it("each change one thing, from a flag or front matter", () => {
    expect(resolveOptions({ font: "atkinson" }, {})).toMatchObject({ paperBg: "snow", font: "atkinson" });
    expect(resolveOptions({}, { "paper-bg": "linen", accent: "Blue" })).toMatchObject({ paperBg: "linen", font: "anek", accent: "blue" });
    for (const [given, type] of [["cornell", "cornell"], ["Cornell", "cornell"], ["note", "note"]] as const) {
      expect(resolveOptions({ type: given }, {}).type).toBe(type);
      expect(resolveOptions({}, { type: given }).type).toBe(type);
    }
  });

  it("refuses a typed value that doesn't exist, naming the ones that do", () => {
    const bad = [
      [{ type: "essay" }, "note, cornell"], [{ "paper-bg": "marble" }, "snow, linen, coffee"],
      [{ font: "comic" }, "anek, atkinson"], [{ accent: "red" }, "both, blue, espresso, none"],
      [{ spacing: "loose" }, "normal, tight"], [{ headings: "roman" }, "written, numbers, mark, fills"],
      [{ layout: "grid" }, "open, rail"],
    ] as const;
    for (const [flags, names] of bad) {
      expect(() => resolveOptions(flags, {}), JSON.stringify(flags)).toThrow(OptionError);
      expect(() => resolveOptions(flags, {})).toThrow(names);
    }
  });

  it("only warns about an unknown name in front matter, and uses the default", () => {
    const warnings: string[] = [];
    const unknown = {
      type: "meeting", "paper-bg": "marble", font: "comic", accent: ["red"],
      spacing: "loose", headings: "roman", layout: "grid",
    };
    expect(resolveOptions({}, unknown, warnings)).toMatchObject(DEFAULTS);
    expect(warnings).toEqual(["paper-bg.*using snow", "accent", "font.*using anek", "spacing.*using normal",
      "headings.*using written", "layout.*using open"].map((w) => expect.stringMatching(`front matter ${w}`)));
  });


  it("leaves a note alone that uses `lesson` or `look` for something of its own", () => {
    const warnings: string[] = [];
    expect(resolveOptions({}, { lesson: 3, look: "tired" }, warnings).type).toBe("note");
    expect(warnings).toEqual([]);
  });

  it("let the questions of a lesson stand on either side", () => {
    for (const type of ["note", "cornell"]) expect(resolveOptions({ type, "cue-side": "right" }, {}).cueSide).toBe("right");
  });

  it("close up gaps and leading when tight, and leave text sizes and margins alone", () => {
    const normal = tokensFor();
    const tight = tokensFor({ spacing: "tight" });
    const body = normal.type.body!;
    expect(tight.page).toEqual(normal.page);
    expect(tight.type.body!.size).toBe(body.size);
    expect(tight.type.body!.leading).toBeCloseTo(body.size + 0.74 * (body.leading - body.size));
    expect(tight.space.paragraph).toBeCloseTo(0.7 * normal.space.paragraph!);
  });

  it("take colours from the paper, and fonts, sizes, corners and mark from the font", () => {
    const snow = tokensFor();
    const linen = tokensFor({ "paper-bg": "linen" });
    const atkinson = tokensFor({ font: "atkinson" });
    expect(linen.colours.paper).toBe(second.light.sheet);
    expect([linen.fonts, linen.type, linen.page]).toEqual([snow.fonts, snow.type, snow.page]);
    expect(atkinson.colours).toEqual(snow.colours);
    expect(atkinson.fonts.text).toBe(second.fonts.text);
    expect(atkinson.type.title!.size).toBe(second.print.title.size);
    expect(atkinson.page.A4.headerTop).toBeCloseTo(snow.page.A4.headerTop * (second.page.top / main.page.top));
    expect([snow, atkinson].map((t) => (t.form.radius as Raw).code)).toEqual([`${main.radius * 0.75}pt`, `${second.radius * 0.75}pt`]);
    expect(lookMark(snow, resolveOptions({}, {}))!.data).not.toBe(lookMark(atkinson, resolveOptions({ font: "atkinson" }, {}))!.data);
  });
});

/** Every colour a rich note or lesson paints, read from its SVG pages. */
async function painted(name: string, flags: Record<string, string>): Promise<Set<string>> {
  const note = join(dir, `${name}.md`);
  writeFileSync(note, [
    "# Title", "## 1. Heading", "A ==marked== word, a [link](https://example.com), `code` and #tag.",
    '```py\n# comment\ndef f():\n    return "text"\n```', "> Quote", "| Head |\n|---|\n| Cell |",
    "> [!tip]\n> Tip.", "> [!warning]\n> Warning.", "> [!failure]\n> Failure.", "> [!danger]\n> Danger.", "- [x] Done\n- [ ] Open",
  ].join("\n\n") + "\n");
  const p = await prepare(note, { ...flags, headings: "numbers" }, null);
  await compile(p.typst, p.root, join(dir, `${name}.svg`));
  const out = new Set<string>();
  for (let page = 1; existsSync(join(dir, `${name}-${page}.svg`)); page++) {
    for (const [, c] of readFileSync(join(dir, `${name}-${page}.svg`), "utf8").matchAll(/(?:fill|stroke)="(#[0-9a-fA-F]{6})"/g)) out.add(c!.toUpperCase());
  }
  return out;
}

describe.each(PAPERS)("the accents on %s paper", (name, { light, sky, coffee }) => {
  /** Each accented job's colour, as the one rule for every paper has it. */
  const rule = (accent: (typeof ACCENTS)[number]) => {
    const blue = accent === "both" || accent === "blue";
    const brown = accent === "both" || accent === "espresso";
    return {
      mark: blue ? sky[2]! : light.panel,
      mainBar: blue ? sky[5]! : light.ink,
      codeString: blue ? sky[6]! : light.soft,
      link: blue ? sky[6]! : light.ink,
      underline: blue ? sky[5]! : light.quiet,
      title: brown ? coffee[5]! : light.ink,
      number: brown ? coffee[5]! : light.soft,
      codeKeyword: brown ? coffee[5]! : light.quiet,
    };
  };

  it.each(ACCENTS)("print only the paper's colours, less what %s leaves out", async (accent) => {
    const used = await painted(`accent-${name}-${accent}`, { "paper-bg": name, accent });
    const up = (colours: readonly string[]) => new Set(colours.map((c) => c.toUpperCase()));
    const own = up([...Object.values(light), ...sky, ...coffee]);
    expect([...used].filter((c) => !own.has(c))).toEqual([]);

    const jobs = rule(accent);
    // A step of blue or espresso that is left out may still be a colour the paper gives another job.
    const kept = up(Object.values({ ...light, ...jobs }));
    const gone = [...(accent === "espresso" || accent === "none" ? [sky[2]!, sky[5]!, sky[6]!] : []), ...(accent === "blue" || accent === "none" ? [coffee[5]!] : [])];
    for (const c of up(gone)) if (!kept.has(c)) expect(used, `${c} is left out`).not.toContain(c);
    // mainBar draws only in diagrams; the others paint on the page.
    for (const [job, colour] of Object.entries(jobs)) if (job !== "mainBar") expect(used, job).toContain(colour.toUpperCase());

    const flags = { "paper-bg": name, accent };
    expect(mermaidLook(tokensFor(flags), resolveOptions(flags, {})).acc).toBe(jobs.mainBar);
  });
});

describe("a counted lesson", () => {
  it("numbers each section as written, or by counting", async () => {
    const note = join(dir, "numbers.md");
    writeFileSync(note, "## Keys\n\nText.\n\n## 7. Links\n\nText.\n\n## Actions\n\n### 2. A step\n\nText.\n");
    const { typst } = await prepare(note, { type: "cornell", headings: "numbers" }, null);
    expect([...typst.matchAll(/num: ("\d+"|none), head|section-num: ("\d+")/g)].map((m) => m[1] ?? m[2])).toEqual(['"1"', '"7"', '"3"', '"2"']);
    expect(typst).not.toContain("7. Links], cues");
  });

  for (const paper of Object.keys(papers)) {
    for (const font of ["anek", "atkinson"]) {
      it(`prints the ontology lesson on two pages: ${paper}, ${font}`, async () => {
        const p = await prepare(fileURLToPath(new URL("fixtures/ontology.md", import.meta.url)), { type: "cornell", "paper-bg": paper, font }, null);
        const name = `cornell-${paper}-${font}`;
        const { warnings } = await compile(p.typst, p.root, join(dir, `${name}.svg`));
        expect(warnings).toEqual([]);
        expect([2, 3].map((n) => existsSync(join(dir, `${name}-${n}.svg`)))).toEqual([true, false]);
      });
    }
  }
});

describe.skipIf(!hasPoppler).each(LOOKS)("where things stand on %s", (look, flags) => {
  const section = "# Title\n\n## Heading\n\n:::margin\nWhy?\n:::\n\nText here.\n";
  const at = (words: Word[], text: string): Word => words.find((w) => w.text === text)!;

  it("puts a large question left of its heading and text", async () => {
    const w = await wordsOf(`large-${look}`, section, { ...flags, type: "cornell" });
    const [title, question, heading, text] = ["Title", "Why?", "Heading", "Text"].map((x) => at(w, x)) as [Word, Word, Word, Word];
    expect(question.right).toBeLessThan(heading.left);
    expect(heading.left).toBeCloseTo(text.left, 0);
    expect(title.left - text.left).toBeLessThan(3);
    expect(heading.top).toBeLessThan(text.top);
  });

  it("puts the question in a column 104 pt wide, 17 pt from the text", async () => {
    const w = await wordsOf(`narrow-${look}`, section, { ...flags, type: "cornell" });
    // The question is set flush right, so it ends where its column does.
    expect(at(w, "Text").left - at(w, "Why?").right).toBeCloseTo(17, 0);
    expect(at(w, "Text").left - main.page.side).toBeCloseTo(104 + 17, 0);
  });

  it("keeps a long callout label clear of the text", async () => {
    const w = await wordsOf(`label-${look}`, "## A\n\n> [!acknowledgement]\n> Beside it.\n\n> [!tip]\n> Under it.\n", { ...flags, type: "cornell" });
    expect(at(w, "Acknowledgement").right).toBeLessThan(at(w, "Beside").left);
    expect(at(w, "Tip").right).toBeLessThan(at(w, "Under").left);
  });

  it("gives short columns their width before a long text", async () => {
    const long = "word ".repeat(60);
    const w = await wordsOf(`table-${look}`, `| On the label | Raise | Says |\n|---|---|---|\n| a | Second: \`1.4.3\` to \`1.5.0\` | ${long} |\n`, flags);
    expect(at(w, "On").top).toBeCloseTo(at(w, "label").top, 0);
    expect(w.map((x) => x.text)).toContain("1.5.0");
  });

  it("keeps a section's heading where its row starts when its first block is longer than a page", async () => {
    const code = "```py\n" + "x = 1\n".repeat(80) + "```\n";
    for (let lines = 18; lines < 26; lines++) {
      const note = join(dir, `line-${look}.md`);
      writeFileSync(note, `# T\n\n## One\n\n${"Line.\n\n".repeat(lines)}## Two\n\n${code}`);
      const p = await prepare(note, { ...flags, type: "cornell" }, null);
      const at = await queryPositions(p.typst, p.root);
      const row = at.filter((x) => x.kind === "row")[1]!;
      const pdf = join(dir, `line-${look}.pdf`);
      await compile(p.typst, p.root, pdf);
      const page = execFileSync("pdftotext", ["-f", String(row.page), "-l", String(row.page), pdf, "-"], { encoding: "utf8" });
      expect(page, `${lines} lines`).toContain("Two");
    }
  });
});

/** WCAG contrast between two `#rrggbb` colours. */
function contrast(a: string, b: string): number {
  const light = (h: string) => [1, 3, 5].map((i) => parseInt(h.slice(i, i + 2), 16) / 255)
    .map((c) => (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4))
    .reduce((sum, c, i) => sum + c * [0.2126, 0.7152, 0.0722][i]!, 0);
  const [hi, lo] = [light(a), light(b)].sort((x, y) => y - x);
  return (hi! + 0.05) / (lo! + 0.05);
}

describe.each(PAPERS)("readability on %s paper", (paper) => {
  it.each(ACCENTS)("sets every text colour at 4.5 to 1 or more on its background, with accent %s", (accent) => {
    const o = resolveOptions({ "paper-bg": paper, accent }, {});
    const theme = resolveTheme(tokensFor({ "paper-bg": paper, accent }), o);
    const c = theme.c as Record<string, Raw>;
    const hex = (name: string) => /#\w{6}/.exec(c[name]!.code)![0];
    const pairs: [string, string][] = [];
    for (const role of Object.values(theme.t as Record<string, { fill: Raw }>)) pairs.push([Object.keys(c).find((k) => c[k] === role.fill)!, "paper"]);
    for (const lk of Object.values(theme.looks as Record<string, Record<string, Raw | null>>)) {
      for (const fill of [lk.fill, lk.nestedFill]) {
        const on = fill ? Object.keys(c).find((k) => c[k] === fill)! : "paper";
        for (const text of [lk.ink, lk.label]) pairs.push([Object.keys(c).find((k) => c[k] === text)!, on]);
      }
    }
    pairs.push(["link", "paper"], ["k0", "mark"]);
    for (const [text, on] of pairs) expect(contrast(hex(text), hex(on)), `${text} on ${on}`).toBeGreaterThanOrEqual(4.5);
    const syntax = (theme.form as Record<string, string>).codeTheme!;
    for (const [colour] of syntax.matchAll(/#[0-9a-f]{6}/gi)) expect(contrast(colour, hex("codeFill")), `${colour} in code`).toBeGreaterThanOrEqual(4.5);
  });
});

describe.each(LOOKS)("%s", (look, flags) => {
  it("prints everything on the dark callout light", async () => {
    const { colours } = tokensFor(flags);
    const dark = [colours.k0, colours.k2, colours.title, colours.number].map((c) => c.toLowerCase());
    /** How often each dark colour is used as a fill in the first page. */
    const used = async (name: string, body: string): Promise<number[]> => {
      const note = join(dir, `${name}-${look}.md`);
      writeFileSync(note, `> [!danger]\n${body.split("\n").map((l) => `> ${l}`).join("\n")}\n`);
      const p = await prepare(note, flags, null);
      await compile(p.typst, p.root, join(dir, `${name}-${look}.svg`));
      const svg = readFileSync(join(dir, `${name}-${look}-1.svg`), "utf8").toLowerCase();
      return dark.map((c) => svg.split(`fill="${c}"`).length - 1);
    };
    const rich = "| Head |\n|---|\n| Cell |\n\n> Quote\n\n1. One\n\n- Bullet ~~struck~~ #tag\n\n- [x] Done\n- [ ] Open\n\n#### Heading";
    expect(await used("dark-rich", rich)).toEqual(await used("dark-text", "Text."));
  });

  for (const name of ["features", "components"]) {
    it(`compiles ${name} without a Typst warning`, async () => {
      const p = await prepare(SAMPLES[name]!, flags, null);
      const { warnings } = await compile(p.typst, p.root, join(dir, `${look}-${name}.pdf`));
      expect(warnings).toEqual([]);
    });
  }
});

describe.skipIf(!hasPoppler)("the fonts", () => {
  it("sets bold, slanted, Hindi, Kannada and ₹ in Anek", async () => {
    const note = join(dir, "fonts.md");
    writeFileSync(note, "Plain **bold** *slanted* ***both*** ₹4.9, दो पंक्तियाँ **मोटी**, ಎರಡು ಸಾಲುಗಳು.\n");
    const p = await prepare(note, {}, null);
    const pdf = join(dir, "fonts.pdf");
    await compile(p.typst, p.root, pdf);
    // Two header lines, then one font per line, its name after a six-letter subset tag.
    const fonts = execFileSync("pdffonts", [pdf], { encoding: "utf8" }).trim().split("\n").slice(2)
      .map((line) => line.split(/\s+/)[0]!.replace(/^\w{6}\+/, ""));
    for (const face of [/^AnekLatin-Regular/, /^AnekLatin-SemiBold$|^AnekLatin-SemiBold-/, /^AnekLatin-Italic/, /^AnekLatin-SemiBoldItalic/, /^AnekDevanagari-Regular/, /^AnekDevanagari-SemiBold/, /^AnekKannada-Regular/]) {
      expect(fonts, String(face)).toContainEqual(expect.stringMatching(face));
    }
    // The header's locator is in the small face; nothing else is outside Anek.
    expect(fonts.filter((f) => !/^(Anek|Spectral)/.test(f))).toEqual([]);
  });

  it("sets Latin in Atkinson, and Hindi and Kannada still in Anek", async () => {
    const note = join(dir, "atkinson.md");
    writeFileSync(note, "Plain **bold** *slanted* `code`, दो पंक्तियाँ, ಎರಡು ಸಾಲುಗಳು.\n");
    const p = await prepare(note, { font: "atkinson" }, null);
    const pdf = join(dir, "atkinson.pdf");
    await compile(p.typst, p.root, pdf);
    const fonts = execFileSync("pdffonts", [pdf], { encoding: "utf8" }).trim().split("\n").slice(2)
      .map((line) => line.split(/\s+/)[0]!.replace(/^\w{6}\+/, ""));
    expect(fonts.filter((f) => !/^(AtkinsonHyperlegible|AnekDevanagari|AnekKannada)/.test(f))).toEqual([]);
    for (const face of [/^AtkinsonHyperlegibleNext/, /^AtkinsonHyperlegibleMono/, /^AnekDevanagari/, /^AnekKannada/]) expect(fonts).toContainEqual(expect.stringMatching(face));
  });

  it("falls back to Noto for the letters Anek lacks", async () => {
    const note = join(dir, "rare.md");
    writeFileSync(note, "अ\u1CDA ꣲ ꠰ \u0CDD\n");
    const p = await prepare(note, {}, null);
    const pdf = join(dir, "rare.pdf");
    await compile(p.typst, p.root, pdf);
    const fonts = execFileSync("pdffonts", [pdf], { encoding: "utf8" });
    expect(fonts).toMatch(/NotoSansDevanagari/);
    expect(fonts).toMatch(/NotoSansKannada/);
    expect(p.warnings).toEqual([]);
  });
});

describe("the cornell lesson", () => {
  const lesson = async (name: string, source: string) => {
    const note = join(dir, `${name}.md`);
    writeFileSync(note, source);
    const { typst } = await prepare(note, { type: "cornell" }, null);
    // Without the theme, whose type roles share names with the calls.
    return typst.slice(typst.indexOf("#show: mdpdf"));
  };
  const margin = (body: string, term = "") => `:::margin${term}\n${body}\n:::\n\n`;

  it("sets large only the first margin note with no term that ends in a question mark", async () => {
    const typst = await lesson("question", `## Keys\n\n${margin("Is it unique?", "[Key]")}${margin("Not a question.")}${margin("How do you tell?")}${margin("And then?")}Text.\n`);
    expect(typst.match(/question: \[[^\]]*\]/g)).toEqual(["question: [How do you tell?]"]);
    for (const note of ["Is it unique?", "Not a question", "And then?"]) expect(typst).toContain(note);
  });

  it("prints a section without a question under its heading alone, unnumbered", async () => {
    const typst = await lesson("plain", `## 1. Keys\n\n${margin("A note.")}Text.\n`);
    expect(typst).not.toContain("question:");
    expect(typst).toContain("num: none, head: [");
    expect(typst).not.toContain("1. Keys");
  });
});
