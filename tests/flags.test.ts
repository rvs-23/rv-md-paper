// The flags added to the look: every value prints, and what `--type`, `--logo` and `--sign` do to a note.
import { afterAll, describe, expect, it } from "vitest";
import { copyFileSync, mkdirSync, mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { prepare } from "../src/convert.js";
import { LOGOS } from "../src/look.js";
import { FLAGS, OptionError, type CliLayer, type Flag } from "../src/options.js";
import { closeMermaidBrowser, mermaidRenderer } from "../src/prepare/mmdc.js";
import { compile } from "../src/render.js";

const PNG = fileURLToPath(new URL("fixtures/vault/attachments/spark-ui.png", import.meta.url));
const dir = mkdtempSync(join(tmpdir(), "mdpdf-flags-"));
const picture = join(dir, "sign.png");
copyFileSync(PNG, picture);
const mermaid = mermaidRenderer();
afterAll(closeMermaidBrowser);

let n = 0;
/** A note written beside `sign.png`, prepared and compiled; `warnings` holds both steps'. */
async function print(source: string, flags: CliLayer = {}) {
  const note = join(dir, `${++n}.md`);
  writeFileSync(note, source);
  const p = await prepare(note, flags, mermaid);
  const { warnings } = await compile(p.typst, p.root, join(dir, `${n}.pdf`));
  return { ...p, warnings: [...p.warnings, ...warnings] };
}

const NOTE = `# Keys

## 1. Press

Text with a [link](https://example.com) and ==a mark==.

:::margin
Beside it.
:::

> [!tip]
> A tip.

\`\`\`ts
const a = "b"; // c
\`\`\`

## Count

\`\`\`mermaid
xychart-beta
  x-axis [a, b]
  bar [1, 2]
\`\`\`
`;

/** Values to try for the flags that take any text. */
const TEXTS: Partial<Record<Flag, readonly string[]>> = { logo: [...LOGOS, picture], sign: [picture], author: ["Neo"], watermark: ["Draft"] };
const EVERY = Object.entries(FLAGS).flatMap(([flag, spec]) =>
  (spec.kind === "enum" ? spec.values : spec.kind === "bool" ? [true, false] : TEXTS[flag as Flag]!).map((value) => [flag as Flag, value] as const));

describe.each(["note", "cornell"])("a short %s", (type) => {
  it.concurrent.each(EVERY)("prints with --%s %s, without warnings", async (flag, value) => {
    // A lesson isn't signed, and says so.
    const said = type === "cornell" && flag === "sign" ? [expect.stringMatching(/^sign: a Cornell lesson isn't signed/)] : [];
    expect((await print(NOTE, { type, [flag]: value })).warnings).toEqual(said);
  });
});

describe("a Cornell note", () => {
  it("prints as a note when it has nothing for the left column", async () => {
    const plain = "# T\n\nText.\n\n### Small\n\nMore.\n";
    const asked = await print(plain, { type: "cornell" });
    expect(asked.options.type).toBe("note");
    expect(asked.typst).toBe((await print(plain, { type: "note" })).typst);
  });

  it.each([["a ## heading", "## A\n\nText.\n"], ["a margin note", ":::margin\nAside.\n:::\n\nText.\n"]])("stays one with %s", async (_, source) => {
    expect((await print(source, { type: "cornell" })).options.type).toBe("cornell");
  });
});

describe("--logo", () => {
  const logo = async (flags: CliLayer, front = "") => {
    const p = await print(`${front}# T\n`, flags);
    return { warnings: p.warnings, printed: /\blogo: .*?logo-format: [^,\n]+(, logo-kind: "\w+")?/s.exec(p.typst)![0] };
  };

  it("prints the small mark of the font, unless a mark or a name is asked for", async () => {
    const [mark, rain, cube, capitals, name, none] = await Promise.all(LOGOS.map(async (l) => (await logo({ logo: l })).printed));
    expect(mark).toBe(rain);
    expect((await logo({ logo: "mark", font: "atkinson" })).printed).toBe((await logo({ logo: "cube", font: "atkinson" })).printed);
    expect(new Set([rain, cube, capitals, name, none]).size).toBe(5);
    for (const m of [rain, cube]) expect(m).toContain('logo-kind: "mark"');
    for (const w of [capitals, name]) expect(w).toContain('logo-kind: "name"');
    expect(none).toContain("logo: none");
  });

  it("takes a picture's path, and prints nothing for one that is missing", async () => {
    expect((await logo({ logo: picture })).printed).toContain('logo-format: "png"');
    const missing = await logo({ logo: join(dir, "nope.png") });
    expect(missing.printed).toContain("logo: none");
    expect(missing.warnings).toEqual([expect.stringMatching(/^logo not found .*mark, rain, cube, capitals, name, none/)]);
  });

  it("warns about a folder where a picture should be", async () => {
    const folder = join(dir, "logo.png");
    mkdirSync(folder, { recursive: true });
    const p = await logo({ logo: folder });
    expect(p.printed).toContain("logo: none");
    expect(p.warnings).toEqual([expect.stringMatching(/^logo not found/)]);
  });

  it("refuses a word it doesn't know when typed, and warns about one in front matter", async () => {
    await expect(logo({ logo: "rian" })).rejects.toThrow(OptionError);
    await expect(logo({ logo: "rian" })).rejects.toThrow("mark, rain, cube, capitals, name, none");
    const old = await logo({}, "---\nlogo: rian\n---\n");
    expect(old.printed).toBe((await logo({})).printed);
    expect(old.warnings).toEqual([expect.stringMatching(/^front matter logo: .*using mark$/)]);
  });
});

describe("--sign", () => {
  const note = "# T\n\nThe last line.\n";

  it("prints the picture in a note, from the flag or from front matter", async () => {
    for (const p of [await print(note, { sign: picture }), await print(`---\nsign: sign.png\n---\n${note}`)]) {
      expect(p.typst).toContain('sign-format: "png"');
      expect(p.warnings).toEqual([]);
    }
  });

  it("prints nothing and warns when the file is missing", async () => {
    const p = await print(note, { sign: join(dir, "nope.png") });
    expect(p.typst).not.toContain("sign-format");
    expect(p.warnings).toEqual([expect.stringMatching(/^sign not found .*nope\.png$/)]);
  });

  it("signs a note only, and says so about a lesson", async () => {
    const lesson = await print(`## A\n\n${note}`, { type: "cornell", sign: picture });
    expect(lesson.typst).not.toContain("sign-format");
    expect(lesson.warnings).toEqual([expect.stringMatching(/^sign: a Cornell lesson isn't signed/)]);
  });
});
