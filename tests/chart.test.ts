// Bar and line charts: Mermaid reads the source, and the fine instrument is drawn in its place.
import { afterAll, describe, expect, it } from "vitest";
import { mermaidLook } from "../src/convert.js";
import { lookTokens } from "../src/look.js";
import { resolveOptions } from "../src/options.js";
import { closeMermaidBrowser, mermaidRenderer } from "../src/prepare/mmdc.js";
import { svgWidth } from "../src/prepare/mermaid-theme.js";
import { loadTokens } from "../src/theme.js";

const o = resolveOptions({}, {});
const look = mermaidLook(lookTokens(loadTokens(), o), o);
const render = mermaidRenderer();
afterAll(closeMermaidBrowser);

const texts = (svg: string): string[] => [...svg.matchAll(/<text\b[^>]*>([^<]*)<\/text>/g)].map((m) => m[1]!);
const draw = async (body: string): Promise<string> => (await render!([`xychart-beta${body}`], look))[0]!.svg;

describe.skipIf(!render)("charts", () => {
  it("prints every value, and only the document's own colours", async () => {
    const svg = await draw('\n  x-axis [a, b, c]\n  y-axis "Wrong" 0 --> 14\n  bar [3, 2, 13]');
    expect(texts(svg)).toEqual(expect.arrayContaining(["a", "b", "c", "Wrong", "3", "2", "13", "0", "15"]));
    const own = Object.values(look).filter((v) => typeof v === "string").map((v) => (v as string).toLowerCase());
    const used = [...svg.matchAll(/(?:fill|stroke)="(#[0-9a-f]{3,6})"/gi)].map((m) => m[1]!.toLowerCase());
    expect(used.length).toBeGreaterThan(10);
    for (const c of used) expect(own).toContain(c);
  });

  it("gives only the longest bar the accent", async () => {
    const svg = await draw("\n  x-axis [a, b, c]\n  bar [3, 2, 13]");
    // Its line and its end.
    expect(svg.split(`stroke="${look.acc}"`).length - 1).toBe(2);
  });

  it("names each line at its end, with the names kept apart", async () => {
    const svg = await draw('\n  x-axis [1, 2]\n  y-axis 0 --> 40\n  line "R & D" [21, 30]\n  line "Two" [26, 30]');
    expect(texts(svg)).toEqual(expect.arrayContaining(["R &amp; D 30", "Two 30"]));
    const at = ["R &amp; D 30", "Two 30"].map((t) => Number(new RegExp(`y="([\\d.]+)"[^>]*>${t}<`).exec(svg)![1]));
    expect(Math.abs(at[0]! - at[1]!)).toBeGreaterThan(8);
  });

  it("puts a longer value further along, upright and lying down", async () => {
    const place = (svg: string, value: string): { x: number; y: number } => {
      const m = new RegExp(`<text x="([-\\d.]+)" y="([-\\d.]+)" fill="${look.k0}"[^>]*>${value}<`).exec(svg)!;
      return { x: Number(m[1]), y: Number(m[2]) };
    };
    const upright = await draw("\n  x-axis [a, b]\n  bar [3, 9]");
    expect(place(upright, "9").y).toBeLessThan(place(upright, "3").y);
    const flat = await draw(" horizontal\n  x-axis [a, b]\n  bar [3, 9]");
    expect(place(flat, "9").x).toBeGreaterThan(place(flat, "3").x);
  });

  it("fits the column, also with thirty long names", async () => {
    const names = Array.from({ length: 30 }, (_, i) => `"Month ${i + 1}"`).join(", ");
    const svg = await draw(`\n  x-axis [${names}]\n  line [${names.split(",").map((_, i) => i).join(", ")}]`);
    expect(svgWidth(svg)).toBeLessThanOrEqual((look.columnWidth * 96) / 25.4);
    const shown = texts(svg).filter((t) => t.startsWith("Month"));
    expect(shown.length).toBeGreaterThan(3);
    expect(shown.length).toBeLessThan(15);
  });

  it("draws a line lying down, with its name and last value", async () => {
    const svg = await draw(' horizontal\n  x-axis [a, b, c]\n  line "Neo" [3, 7, 13]');
    expect(svg).toMatch(/<path d="M[\d.]+,[\d.]+L[\d.]+,[\d.]+L/);
    expect(texts(svg)).toContain("Neo 13");
    expect(svg).not.toContain("Infinity");
  });

  it("prints the chart's own title, and a key for named bars and for several series", async () => {
    const titled = await draw('\n  title "Sales per month"\n  x-axis [a, b]\n  bar "Sales" [3, 7]');
    expect(texts(titled)).toEqual(expect.arrayContaining(["Sales per month", "Sales"]));
    const two = await draw("\n  x-axis [a, b]\n  bar [3, 7]\n  bar [4, 6]");
    expect(texts(two)).toEqual(expect.arrayContaining(["Series 1", "Series 2"]));
    expect(texts(await draw("\n  x-axis [a, b]\n  bar [3, 7]"))).not.toContain("Series 1");
  });

  it("starts the scale of bars at zero", async () => {
    const svg = await draw("\n  x-axis [a, b]\n  y-axis 5 --> 10\n  bar [6, 9]");
    expect(texts(svg)).toContain("0");
  });
});
