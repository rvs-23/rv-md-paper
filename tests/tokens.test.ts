import { describe, expect, it } from "vitest";
import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { resolveTheme, toTypst } from "../src/theme.js";
import { resolveOptions } from "../src/options.js";
import { tokensFor } from "./samples.js";

const root = new URL("..", import.meta.url);

describe("tokens", () => {
  // The type-check covers fixed paths; these cover lookups by a name held in a token.
  it("names that tokens look up by string resolve", () => {
    for (const font of ["anek", "atkinson"]) {
      const t = tokensFor({ font });
      expect((t.fonts.monoAdvanceEm as Record<string, number>)[t.fonts.mono], font).toBeGreaterThan(0);
    }
    const t = tokensFor();
    const names = [
      ...Object.values(t.calloutLooks).flatMap((lk) => Object.values(lk)),
      ...t.mermaid.pie.palette, ...t.mermaid.gitGraph.lanes, ...t.mermaid.gitGraph.laneCycle, ...t.mermaid.gitGraph.labels, ...t.mermaid.gitGraph.labelCycle,
      t.component.watermark.tone,
    ];
    for (const name of names) if (name !== null) expect(t.colours).toHaveProperty(name);
    expect(["short", "hide"]).toContain(t.mermaid.gitGraph.autoIds);
  });

  it("the template hard-codes no colour", () => {
    const lib = readFileSync(fileURLToPath(new URL("typst/packages/local/mdpdf/0.1.0/lib.typ", root)), "utf8");
    // Any colour constructor, a hex literal, or one of Typst's named colours.
    const code = lib.replace(/\/\/.*$/gm, "");
    expect(code).not.toMatch(/\b(?:rgb|luma|cmyk|oklab|oklch|color\.(?:linear-rgb|hsl|hsv))\(|#[0-9A-Fa-f]{3,8}\b/);
    expect(code).not.toMatch(/(?<![\w.-])(?:black|gray|silver|white|navy|blue|aqua|teal|eastern|purple|fuchsia|maroon|red|orange|yellow|olive|green|lime)(?![\w-])(?!\s*:)/);
  });

  it("scales type and space for A5", () => {
    const theme = (flags: Record<string, string>) => toTypst(resolveTheme(tokensFor(flags), resolveOptions(flags, {})));
    expect(theme({})).toMatch(/body: \(\n\s+size: 11pt/);
    expect(theme({ "page-size": "A5" })).toMatch(/body: \(\n\s+size: 9\.9pt/);
  });
});
