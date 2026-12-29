import { describe, expect, it } from "vitest";
import { OptionError, resolveOptions } from "../src/options.js";

describe("resolveOptions", () => {
  it("uses the defaults", () => {
    expect(resolveOptions({}, {})).toEqual({
      type: "note", paperBg: "snow", accent: "both", font: "anek", pageSize: "A4",
      cueSide: "left", headings: "written", author: undefined, lang: "en",
      orientation: "portrait", toc: false, cover: false, watermark: undefined, logo: "mark",
      spacing: "normal", layout: "open", sign: undefined,
    });
  });

  it("lets an explicit flag win over front matter", () => {
    const o = resolveOptions({ type: "note", font: "atkinson" }, { type: "cornell", font: "anek", "page-size": "a5" });
    expect(o.type).toBe("note");
    expect(o.font).toBe("atkinson");
    expect(o.pageSize).toBe("A5");
  });

  it("ignores an Obsidian type it doesn't know", () => {
    expect(resolveOptions({}, { type: "meeting-note" }).type).toBe("note");
    expect(resolveOptions({}, { type: "Cornell" }).type).toBe("cornell");
  });

  it("rejects other bad values, naming the layer", () => {
    expect(() => resolveOptions({}, { lang: "fr" })).toThrow(/front matter lang/);
    expect(() => resolveOptions({ accent: "teal" }, {})).toThrow(OptionError);
    expect(() => resolveOptions({ accent: "teal" }, {})).toThrow(/--accent/);
  });

  it("reads booleans and text", () => {
    expect(resolveOptions({}, { headings: "numbers" }).headings).toBe("numbers");
    expect(resolveOptions({}, { toc: "off" }).toc).toBe(false);
    expect(resolveOptions({}, { toc: "yes" }).toc).toBe(true);
    expect(resolveOptions({ toc: false }, { toc: true }).toc).toBe(false);
    expect(resolveOptions({}, { author: "Neo" }).author).toBe("Neo");
    expect(resolveOptions({ author: "Someone" }, { author: "Neo" }).author).toBe("Someone");
  });
});
