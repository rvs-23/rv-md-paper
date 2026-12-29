/**
 * Mermaid's bar and line charts (`xychart`), redrawn as a fine instrument: thin
 * lines, a ruler for the scale and each value at its end. Mermaid still reads the
 * source and places everything; only the drawing is replaced.
 */
import type { MermaidLook } from "./mermaid.js";
import { mm, sizes } from "./mermaid-theme.js";

interface Label { text: string; x: number; y: number }
interface Series { kind: "bar" | "line"; name: string; values: number[]; at: number[] }

const r = (n: number): number => Math.round(n * 100) / 100;
const escapeXml = (s: string): string => s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");

/** The part of the SVG inside `<g class="name">`, up to the next axis or the end. */
function part(svg: string, name: string): string {
  const from = svg.indexOf(`<g class="${name}">`);
  if (from < 0) return "";
  const rest = svg.slice(from + 1);
  const to = rest.search(/<g class="(?:left|bottom|top)-axis">/);
  return to < 0 ? rest : rest.slice(0, to);
}

/** Printed texts of a group with their places. */
function labels(svg: string): Label[] {
  return [...svg.matchAll(/<text\b[^>]*transform="translate\(([-\d.]+),\s*([-\d.]+)\)[^>]*>([^<]*)<\/text>/g)]
    .map((m) => ({ x: Number(m[1]), y: Number(m[2]), text: m[3]! }));
}

/** An axis without its title. */
function axis(svg: string, name: string): { marks: Label[]; title: string } {
  const all = part(svg, name);
  const cut = all.indexOf('<g class="title">');
  return { marks: labels(cut < 0 ? all : all.slice(0, cut)), title: cut < 0 ? "" : (labels(all.slice(cut))[0]?.text ?? "") };
}

/** A scale from `lo` to `hi` in steps of 1, 2 or 5, with the short ticks between two numbers. */
function ruler(lo: number, hi: number): { lo: number; hi: number; step: number; parts: number } {
  const raw = (hi - lo || 1) / 5;
  const ten = 10 ** Math.floor(Math.log10(raw));
  const [step, parts] = ([[1, 5], [2, 4], [5, 5], [10, 5]] as const).map(([m, p]) => [m * ten, p] as const).find(([s]) => s >= raw * 0.999)!;
  return { lo: Math.floor(lo / step + 1e-9) * step, hi: Math.ceil(hi / step - 1e-9) * step, step, parts };
}

/** Redraws a chart; undefined when Mermaid's markup isn't the one read here. */
export function drawChart(svg: string, source: string, look: MermaidLook): string | undefined {
  const flat = part(svg, "top-axis") !== "";
  const cats = axis(svg, flat ? "left-axis" : "bottom-axis");
  const nums = axis(svg, flat ? "top-axis" : "left-axis");
  const written = [...source.matchAll(/^\s*(bar|line)\s*("[^"]*"|[^"[\n]*)\s*\[([^\]]*)\]/gm)];
  const series: Series[] = written.map((m) => ({
    kind: m[1] as "bar" | "line", name: m[2]!.trim().replace(/^"|"$/g, ""),
    values: m[3]!.split(",").map((v) => Number(v.trim().replace(/^\+/, ""))), at: [],
  }));
  if (!series.length || cats.marks.length < 1 || nums.marks.length < 2 || series.some((s) => s.values.some(Number.isNaN))) return undefined;

  // Where Mermaid put each value along the category axis, as shares of its length.
  const along = (l: Label): number => (flat ? l.y : l.x);
  const first = along(cats.marks[0]!);
  const span = along(cats.marks.at(-1)!) - first || 1;
  series.forEach((s, i) => {
    const plot = new RegExp(`<g class="${s.kind}-plot-${i}">([\\s\\S]*?)</g>`).exec(svg)?.[1] ?? "";
    const px = s.kind === "bar"
      ? [...plot.matchAll(/<rect x="([-\d.]+)" y="([-\d.]+)" width="([-\d.]+)" height="([-\d.]+)"/g)].map((m) => (flat ? Number(m[2]) + Number(m[4]) / 2 : Number(m[1]) + Number(m[3]) / 2))
      : [...plot.matchAll(/([-\d.]+),([-\d.]+)/g)].map((m) => Number(flat ? m[2] : m[1]));
    s.at = px.map((p) => (p - first) / span);
  });
  if (series.some((s) => s.at.length !== s.values.length)) return undefined;

  const z = sizes(look);
  const fs = z.label;
  const wide = (t: string): number => t.length * fs * 0.56;
  // A bar stands on zero, so a scale with bars starts there.
  const all = [...series.flatMap((s) => s.values), ...nums.marks.map((l) => Number(l.text)).filter(Number.isFinite), ...(series.some((s) => s.kind === "bar") ? [0] : [])];
  const scale = ruler(Math.min(...all), Math.max(...all));
  const ticks = Array.from({ length: Math.round((scale.hi - scale.lo) / scale.step) * scale.parts + 1 }, (_, i) => ({
    value: Number((scale.lo + (i * scale.step) / scale.parts).toPrecision(12)), long: i % scale.parts === 0,
  }));
  const share = (v: number): number => (v - scale.lo) / (scale.hi - scale.lo);
  const lines = series.filter((s) => s.kind === "line");
  const bars = series.filter((s) => s.kind === "bar");
  // The one thing to notice: the first line, or the longest bar.
  const strokes = [`stroke="${look.acc}" stroke-width="2.2"`, `stroke="${look.k2}" stroke-width="1.7" stroke-dasharray="6 4"`, `stroke="${look.k4}" stroke-width="1.7" stroke-dasharray="1 4"`];
  const longest = bars.length ? Math.max(...bars.flatMap((s) => s.values)) : NaN;
  const bar = (b: number, v: number): string => (bars.length > 1 ? [look.acc, look.k2, look.k4][b % 3]! : v === longest ? look.acc : look.k4);
  const heading = labels(part(svg, "chart-title"))[0]?.text ?? "";
  // Each line's name and last value, printed at its end.
  const ends = lines.map((s) => `${s.name ? `${s.name} ` : ""}${s.values.at(-1)}`);

  const out: string[] = [];
  const line = (x1: number, y1: number, x2: number, y2: number, stroke: string, width = 1): void =>
    void out.push(`<line x1="${r(x1)}" y1="${r(y1)}" x2="${r(x2)}" y2="${r(y2)}" stroke="${stroke}" stroke-width="${width}"/>`);
  const text = (x: number, y: number, t: string, fill: string, anchor = "middle", weight = 400): void =>
    void out.push(`<text x="${r(x)}" y="${r(y)}" fill="${fill}" font-family="'${look.textFont}'" font-size="${r(fs)}" font-weight="${weight}" text-anchor="${anchor}">${t}</text>`);

  // A multiple of 4 px is a whole number of points, so the picture's size is never rounded up past the column.
  const W = Math.floor(mm(look.columnWidth) / 4) * 4;
  // The chart's own title, as Mermaid prints it: above everything else.
  if (heading) text(0, fs * 1.1, heading, look.k0, "start", 600);
  const lift = heading ? fs * 2.2 : 0;
  let H: number;
  if (flat) {
    const left = Math.max(...cats.marks.map((l) => wide(l.text))) + 14;
    const right = W - Math.max(bars.length ? wide(String(longest)) : 0, ...ends.map(wide)) - 8;
    const x = (v: number): number => left + share(v) * (right - left);
    const top = lift + (nums.title ? fs * 1.6 : 0);
    if (nums.title) text(left, lift + fs, nums.title, look.k2, "start");
    // The ruler stands above the bars.
    const base = top + fs * 1.2 + 18;
    for (const t of ticks) {
      line(x(t.value), base - (t.long ? 14 : 6), x(t.value), base, look.k4);
      if (t.long) text(x(t.value), base - 18, String(t.value), look.k2);
    }
    const pitch = fs * 2.5;
    const y0 = base + pitch * 0.9;
    const n = cats.marks.length;
    const row = (at: number): number => y0 + at * (n - 1) * pitch;
    cats.marks.forEach((l, i) => {
      text(0, row(n > 1 ? i / (n - 1) : 0) + 2, l.text, look.k2, "start", 600);
      line(left, row(n > 1 ? i / (n - 1) : 0), right, row(n > 1 ? i / (n - 1) : 0), look.p21);
    });
    bars.forEach((s, b) => s.values.forEach((v, i) => {
      const y = row(s.at[i]!) + (b - (bars.length - 1) / 2) * 7;
      const ink = bar(b, v);
      line(x(Math.max(scale.lo, 0)), y, x(v), y, ink, 1.4);
      line(x(v), y - 7, x(v), y + 7, ink, 1.4);
      if (bars.length === 1) text(x(v) + 5, y - 5, String(v), look.k0, "start");
    }));
    // A line runs down the rows, its name and last value under its end.
    lines.forEach((s, i) => {
      out.push(`<path d="M${s.values.map((v, k) => `${r(x(v))},${r(row(s.at[k]!))}`).join("L")}" fill="none" ${strokes[i % 3]} stroke-linejoin="round" stroke-linecap="round"/>`);
      text(x(s.values.at(-1)!) + 6, row(s.at.at(-1)!) + fs * 1.3 + i * fs * 1.25, escapeXml(ends[i]!), look.k0, "start");
    });
    H = row(1) + 14 + (lines.length ? fs * 1.25 * lines.length : 0);
  } else {
    const marks = ticks.filter((t) => t.long).map((t) => t.value);
    const left = Math.max(...marks.map((v) => wide(String(v)))) + 8;
    const right = W - (lines.length ? Math.max(...ends.map(wide)) + 12 : 0);
    // Room above the scale for the number of a value that reaches its top.
    const top = lift + (nums.title ? fs * 1.9 : 0) + (bars.length ? fs * 1.4 : 4);
    const base = top + mm(42);
    const y = (v: number): number => base - share(v) * (base - top);
    if (nums.title) text(0, lift + fs, nums.title, look.k2, "start");
    line(left, top, left, base, look.k4);
    line(left, base, right, base, look.k4);
    for (const t of ticks) {
      line(left, y(t.value), left + (t.long ? 10 : 5), y(t.value), look.k4);
      if (t.long) text(left - 7, y(t.value) + fs * 0.35, String(t.value), look.k2, "end");
    }
    // Bars keep clear of the ruler and the edge; a line starts on the ruler.
    const pad = bars.length ? (right - left) / (cats.marks.length + 0.6) / 1.5 : 0;
    const from = left + pad + (bars.length ? 8 : 0);
    const x = (at: number): number => from + at * (right - pad - from);
    const every = Math.ceil((Math.max(...cats.marks.map((l) => wide(l.text))) + 8) / ((x(1) - x(0)) / Math.max(cats.marks.length - 1, 1)));
    cats.marks.forEach((l, i) => {
      const at = (along(l) - first) / span;
      if (!bars.length) line(x(at), base, x(at), base + (i % every ? 4 : 8), look.k4);
      if (i % every === 0) text(x(at), base + fs + 9, l.text, look.k2);
    });
    if (cats.title) text(right, base + fs * 2.4 + 9, cats.title, look.k2, "end");
    bars.forEach((s, b) => s.values.forEach((v, i) => {
      const cx = x(s.at[i]!) + (b - (bars.length - 1) / 2) * 12;
      const ink = bar(b, v);
      // The light track stops short of the number.
      if (bars.length === 1 && v >= 0) line(cx, top, cx, Math.max(top, y(v) - fs - 8), look.p21);
      line(cx, y(Math.max(scale.lo, 0)), cx, y(v), ink, 1.4);
      line(cx - (bars.length > 1 ? 5 : 9), y(v), cx + (bars.length > 1 ? 5 : 9), y(v), ink, 1.4);
      if (bars.length === 1) text(cx, v < 0 ? y(v) + fs + 3 : y(v) - 6, String(v), look.k0, "middle");
    }));
    lines.forEach((s, i) => out.push(`<path d="M${s.values.map((v, k) => `${r(x(s.at[k]!))},${r(y(v))}`).join("L")}" fill="none" ${strokes[i % 3]} stroke-linejoin="round" stroke-linecap="round"/>`));
    // Each line's name and last value stand at its end, pushed apart where lines meet.
    let last = -Infinity;
    for (const { i, at } of lines.map((s, i) => ({ i, at: y(s.values.at(-1)!) })).sort((a, b) => a.at - b.at)) {
      last = Math.max(at, last + fs * 1.25);
      text(x(Math.max(...lines.map((s) => s.at.at(-1)!))) + 10 + (bars.length ? 8 : 0), last + fs * 0.35, escapeXml(ends[i]!), look.k0, "start");
    }
    H = base + fs * (cats.title ? 2.7 : 1.3) + 9;
  }
  // Named bars, and bars of more than one series, get a key under the chart.
  const keyed = bars.length > 1 || bars.some((s) => s.name) ? bars.map((s, b) => ({ name: s.name || `Series ${b + 1}`, ink: bar(b, longest) })) : [];
  if (keyed.length) {
    let at = 0;
    H += fs * 0.8;
    for (const k of keyed) {
      line(at, H, at + 14, H, k.ink, bars.length > 1 ? 2 : 1.4);
      text(at + 19, H + fs * 0.35, escapeXml(k.name), look.k2, "start");
      at += 19 + wide(k.name) + 16;
    }
    H += fs;
  }
  const open = /<svg\b[^>]*>/.exec(svg)![0].replace(/\sviewBox="[^"]*"/, "").replace(/>$/, ` viewBox="0 0 ${r(W)} ${r(H)}">`);
  return `${open}${out.join("")}</svg>`;
}
