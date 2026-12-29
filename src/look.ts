/**
 * The design of one document: tokens.json joined with rv-design-tokens. Colours
 * follow `paper-bg` and `accent`; fonts, sizes and shapes follow `font`, and so
 * does the face of the header, the footer and the numbers. A Cornell lesson takes its
 * large sizes from the main look, and its narrower left side from tokens.json.
 * Lengths that aren't in the package are the design system's paper page.
 */
import { readFileSync } from "node:fs";
import { createRequire } from "node:module";
import { main, papers, second, type Colours, type Paper, type TextStyle } from "rv-design-tokens";
import type { Options } from "./options.js";
import { mm, pt, type Raw, type TokenFile } from "./theme.js";

const MM_PER_PT = 25.4 / 72;
/** A CSS px, in pt. */
const PX = 0.75;
/** `--spacing tight`: what is left of a gap, and of the leading above the font size. */
const TIGHT = { gap: 0.7, leading: 0.74 };

/** A colour job of the package → the template's name for that colour. */
const INK: Partial<Record<keyof Colours, string>> = { ink: "k0", soft: "k2", label: "k2", codeText: "k0", title: "title", number: "number" };

/** One kind of text, as the theme reads it. */
export interface Role {
  size: number;
  leading: number;
  weight: number;
  tracking: number;
  ink: string;
  italic: boolean;
  face?: "serif" | "mono";
}

type LookName = "main" | "second";

/** The package's look that goes with the fonts. */
const fontLook = (o: Options): LookName => (o.font === "anek" ? "main" : "second");

/**
 * The paper's colours, with one rule for the accents on every paper: blue for what
 * to notice, espresso for titles, numbers and code keywords. Without blue, the one
 * thing to notice is in ink, and so is the dark callout, which some papers fill in blue.
 */
function accented({ light: c, sky, coffee }: Paper, accent: Options["accent"]): Colours {
  const blue = accent === "both" || accent === "blue";
  const brown = accent === "both" || accent === "espresso";
  return {
    ...c,
    ...(blue
      ? { mark: sky[2]!, mainBar: sky[5]!, codeString: sky[6]!, link: sky[6]!, underline: sky[5]! }
      : { mark: c.panel, mainBar: c.ink, codeString: c.soft, link: c.ink, underline: c.quiet, button: c.ink }),
    ...(brown ? { title: coffee[5]!, number: coffee[5]!, codeKeyword: coffee[5]! } : { title: c.ink, number: c.soft, codeKeyword: c.quiet }),
  };
}

/** The syntax theme: comments, strings and keywords in the paper's own tones. */
function codeTheme(colour: Colours): string {
  const rule = (fill: string, scope?: string, style?: string) =>
    `<dict>${scope ? `<key>scope</key><string>${scope}</string>` : ""}<key>settings</key><dict><key>foreground</key><string>${fill}</string>${style ? `<key>fontStyle</key><string>${style}</string>` : ""}</dict></dict>`;
  return `<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict><key>settings</key><array>
${rule(colour.codeText)}
${rule(colour.codeString, "string, string.quoted, punctuation.definition.string")}
${rule(colour.codeComment, "comment, punctuation.definition.comment", "italic")}
${rule(colour.codeKeyword, "keyword, storage, keyword.operator.logical, keyword.operator.word")}
${rule(colour.codeText, "keyword.operator")}
</array></dict></plist>`;
}

/** One of the package's logo files. */
const logoFile = (look: LookName, file: "mark" | "name"): string =>
  readFileSync(createRequire(import.meta.url).resolve(`rv-design-tokens/logo/${look}/${file}.svg`), "utf8");

/**
 * A small mark in its single pieces, in the order they fill up: the rain column by
 * column, the cube row by row. A `spark` is a drop of the rain, or a brick of the
 * cube's top row.
 */
function pieces(look: LookName): { svg: string; spark: boolean }[] {
  const svg = logoFile(look, "mark");
  const bars = [...svg.matchAll(/d='([^']*)'/g)].flatMap((m) => m[1]!.split(/(?=M)/)).map((d) => {
    const [, x, y] = /M([\d.]+) ([\d.]+)/.exec(d)!;
    return { x: Number(x), y: Number(y), svg: `<path d='${d}'/>`, drop: false };
  });
  const drops = [...svg.matchAll(/<circle cx='([\d.]+)' cy='([\d.]+)' r='([\d.]+)'\/>/g)]
    .map((m) => ({ x: Number(m[1]) - Number(m[3]), y: Number(m[2]), svg: m[0], drop: true }));
  const all = [...bars, ...drops].sort((a, b) => (look === "main" ? Math.round(a.x - b.x) || a.y - b.y : a.y - b.y || a.x - b.x));
  const top = Math.min(...all.map((p) => p.y));
  return all.map((p) => ({ svg: p.svg, spark: drops.length ? p.drop : p.y === top }));
}

/**
 * A small mark with none, one, … all of its pieces in colour and the rest pale:
 * what `--headings fills` steps through. `whole` gives only the last, the whole mark.
 */
function markSteps(look: LookName, colours: Tokens["colours"], accent: Options["accent"], whole = false): string[] {
  const { acc: blue, number: brown, k2: grey, p21: pale } = colours;
  const spark = accent === "none" ? grey : accent === "espresso" ? brown : blue;
  const body = accent === "none" ? grey : accent === "blue" ? blue : brown;
  const all = pieces(look);
  const draw = (lit: number) => `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">${all.map((p, i) => `<g fill="${i >= lit ? pale : p.spark ? spark : body}">${p.svg}</g>`).join("")}</svg>`;
  return whole ? [draw(all.length)] : Array.from({ length: all.length + 1 }, (_, lit) => draw(lit));
}

/** A name logo in its own greys, without the text cursor that belongs on a screen. */
function wordmark(look: LookName): string {
  const svg = logoFile(look, "name").replace(/<path[^>]*stroke=[^>]*>/g, "");
  // The view box was drawn around the cursor too: end it where the letters do.
  const across = [...svg.matchAll(/ d="([^"]*)"/g)].flatMap((d) => [...d[1]!.matchAll(/[MLQ ](-?[\d.]+) -?[\d.]+|H(-?[\d.]+)/g)].map((m) => Number(m[1] ?? m[2])));
  return svg.replace(/viewBox="([\d.]+) ([\d.]+) [\d.]+/, (_, x: string, y: string) => `viewBox="${x} ${y} ${Math.max(...across) - Number(x)}`);
}

/** The names `--logo` takes for the package's own logos, and for none at all. */
export const LOGOS = ["mark", "rain", "cube", "capitals", "name", "none"];

/** The look whose small mark `--logo` asks for: the rain, the cube, or the one that goes with the fonts. */
function markLook(o: Options): LookName {
  const logo = o.logo.toLowerCase();
  return logo === "rain" ? "main" : logo === "cube" ? "second" : fontLook(o);
}

/** The header logo from the package that `--logo` names; undefined for `none`. */
export function lookMark(tokens: Tokens, o: Options): { data: string; format: string; kind: "mark" | "name" } | undefined {
  const logo = o.logo.toLowerCase();
  if (logo === "none") return undefined;
  const kind = logo === "capitals" || logo === "name" ? "name" : "mark";
  const svg = kind === "name" ? wordmark(logo === "capitals" ? "main" : "second") : markSteps(markLook(o), tokens.colours, o.accent, true)[0]!;
  return { data: Buffer.from(svg).toString("base64"), format: "svg", kind };
}

/** The tokens of a regular note, which a lesson then changes. */
function noteTokens(base: TokenFile, o: Options) {
  const look = fontLook(o) === "main" ? main : second;
  const colour = accented(papers[o.paperBg], o.accent);
  const P = look.print;
  // A lesson brings its large sizes from the main look, with a smaller question.
  const large = o.type === "note" ? P : { ...main.print, question: { ...main.print.question, ...base.lesson.question } };
  const sized = (k: "title" | "question" | "heading" | "summary"): TextStyle => {
    const { size, leading, tracking } = large[k];
    return { ...P[k], size, leading, tracking };
  };
  const ss = o.pageSize === "A5" ? base.page.a5SpaceScale : 1;
  const air = o.spacing === "tight" ? TIGHT.gap : 1;
  const C = base.component;
  const em = (n: number, size = P.body.size) => n * size * MM_PER_PT;

  // Anek is slanted at 400 and 600 only, Atkinson at 400.
  const role = (s: TextStyle, over: Partial<Role> = {}): Role => {
    const r: Role = { size: s.size, leading: s.leading, weight: s.weight, tracking: s.tracking, ink: INK[s.colour] ?? "k0", italic: s.italic, ...over };
    return r.italic ? { ...r, weight: r.weight >= 600 ? 600 : 400 } : r;
  };
  // The small face (header, footer and numbers), at its one weight.
  const { italic, weight } = P.running;
  const small = (s: TextStyle, over: Partial<Role> = {}): Role => ({ ...role(s, { face: "serif", italic, ...over }), weight });
  const body = P.body.size;

  const type: Record<string, Role> = {
    title: role(sized("title")),
    subtitle: role(P.subtitle),
    date: role(P.date),
    h2: role(P.section),
    h2Cue: role(sized("heading"), { weight: P.bold.weight }),
    h3: role(P.subsection),
    h4: role(P.body, { size: body * 0.82, leading: body * 1.1, weight: P.subsection.weight, ink: "k3" }),
    h5: role(P.body, { weight: 500 }),
    h6: role(P.body, { italic: true, ink: "k3" }),
    body: role(P.body),
    callout: role(P.body),
    quote: role(P.quote),
    calloutTitle: role(P.body, { weight: P.bold.weight }),
    tableText: role(P.table),
    tableHead: role(P.tableHead),
    tableData: role(P.table, { size: P.table.size * 0.88, face: "mono" }),
    caption: role(P.caption),
    cue: role(P.note),
    cueTerm: role(P.term),
    footnote: role(P.footnote),
    label: role(P.label),
    code: role(P.code, { face: "mono" }),
    codeTitle: role(P.code, { size: P.code.size * 0.92, face: "mono" }),
    codeLang: role(P.caption, { size: body * 0.76 }),
    header: small(P.running),
    footerSeries: small(P.running),
    footerAuthor: small(P.running, { ink: "k0" }),
    folio: small(P.running),
    figLabel: small(P.figureNumber),
    eqNumber: role(P.body, { size: body * 0.9, ink: "k3" }),
    listNumeral: small(P.number, { size: body, leading: P.body.leading }),
    h2Numeral: small(P.number, { leading: P.section.leading }),
    h3Numeral: small(P.number, { size: Math.min(P.number.size, P.subsection.size), leading: P.subsection.leading }),
    answer: role(P.note),
    summaryText: role(sized("summary")),
    runHead: role(P.note),
    mathDisplay: role(P.body, { size: body * 1.12 }),
    signature: role(P.note),
    // Large, it is as light as the title.
    question: role(sized("question"), { weight: P.title.weight }),
  };

  const page = (size: "A4" | "A5") => {
    const scale = MM_PER_PT * (size === "A5" ? base.page.a5SpaceScale : 1);
    const p = {
      ...base.page[size],
      bottom: base.page[size].side,
      headerTop: look.page.top * scale,
      footerBottom: look.page.bottom * scale,
      cue: base.lesson.column * scale,
      gutter: base.lesson.gap * scale,
    };
    if (o.type === "note") return p;
    // The margins are around the header and footer; the text keeps clear of both.
    const side = look.page.side * scale;
    return {
      ...p,
      side,
      top: (look.page.top + P.running.leading + 2.2 * body) * scale,
      bottom: (look.page.bottom + P.running.leading + 1.2 * P.running.size) * scale,
      textWidth: p.width - 2 * side,
    };
  };
  const px = (n: number) => n * PX * MM_PER_PT;
  const rule = look.rule * PX;

  const colours = {
    paper: colour.sheet, p7: colour.panel, p11: colour.panel, p21: colour.line,
    k0: colour.ink, k1: colour.soft, k2: colour.soft, k3: colour.soft, k4: colour.field,
    acc: colour.mainBar, accText: colour.soft, cont: colour.mark, onCont: colour.ink,
    title: colour.title,
    number: colour.number,
    mark: colour.mark,
    link: colour.link,
    underline: colour.underline,
    codeFill: colour.codeBackground,
    failureFill: colour.failureFill,
    failure: colour.failure,
    danger: colour.button,
    onDanger: colour.buttonText,
  };

  const form: Record<string, Raw | string | string[]> = {
    codeTheme: codeTheme(colour),
    rule: pt(rule),
    heavyRule: pt(2 * PX),
    radius: pt(look.radius * PX),
    markHeight: mm(px(17) * ss),
    nameHeight: mm(px(32) * ss),
    signHeight: mm(px(62) * ss),
    titleBelow: mm(px(30) * ss * air),
    railBelow: pt(8 * PX * ss * air),
    // The column a section number hangs in, left of the text.
    hang: mm(px(27) * ss),
    calloutColumn: mm(px(14) * ss),
    embedInset: mm(px(10) * ss),
    tableHeadTop: pt(7 * PX * ss * air),
    tableHeadBottom: pt(6 * PX * ss * air),
    tableCell: pt(4 * PX * ss * air),
    // Added above the first row and below the last one, on every page of a long table.
    tableEdge: pt(4 * PX * ss * air),
  };
  if (o.headings === "mark" || o.headings === "fills") form.marks = markSteps(markLook(o), colours, o.accent);

  return {
    ...base,
    colours,
    fonts: {
      ...base.fonts,
      ...base.fonts.metrics[o.font],
      text: look.fonts.text, mono: look.fonts.code, serif: look.fonts.small,
      indic: [look.fonts.hindi, look.fonts.kannada],
    },
    type,
    strongWeight: P.bold.weight,
    page: { ...base.page, A4: page("A4"), A5: page("A5") },
    lesson: { ...base.lesson, cueGap: em(0.9, P.note.size), cueStack: em(0.7, P.note.size), summaryAbove: em(2) },
    component: {
      ...C,
      callout: { ...C.callout, rule, inset: [px(9), px(12), px(10), px(12)] },
      code: { ...C.code, stripInset: [2, px(14)], panelInset: [px(10), px(14)] },
      table: { ...C.table, narrowSize: P.table.size * 0.85 },
      task: { ...C.task, box: px(12), stroke: rule },
      quote: { inset: px(28) },
      embed: { ...C.embed, rule },
      footnote: { ...C.footnote, rule, numberColumn: 2.5 },
      link: { underline: rule, offset: body * 0.2 },
      kbd: { stroke: rule, radius: look.radius * PX },
      inlineCodeScale: P.inlineCode.size / body,
    },
    form,
  };
}

export type Tokens = ReturnType<typeof noteTokens>;

/** The tokens for a document. */
export function lookTokens(base: TokenFile, o: Options): Tokens {
  let tokens = noteTokens(base, o);
  if (o.type === "cornell") tokens = lessonTokens(tokens, o);
  return o.spacing === "tight" ? tighten(tokens) : tokens;
}

/** A lesson's own spacing: the design's lesson page sets it in shares of the type beside it. */
function lessonTokens(t: Tokens, o: Options): Tokens {
  const P = (fontLook(o) === "main" ? main : second).print;
  const C = t.component;
  const em = (n: number, size = P.body.size) => n * size * MM_PER_PT;
  const box = C.task.box;
  const ss = o.pageSize === "A5" ? t.page.a5SpaceScale : 1;
  const air = o.spacing === "tight" ? TIGHT.gap : 1;
  return {
    ...t,
    space: {
      ...t.space,
      paragraph: em(0.85), block: em(0.85), figureAbove: em(0.85), captionAbove: em(0.4, P.caption.size),
      listAbove: em(0.85), listItem: em(0.2), bulletColumn: em(1.6), numeralColumn: em(1.6),
      subtitleAbove: em(0.3, P.subtitle.size), rowGap: em(2), rowGapH3: em(1.3),
    },
    component: {
      ...C,
      callout: { ...C.callout, inset: [em(0.7), em(0.9), em(0.7), em(0.9)], titleGap: 0 },
      code: { ...C.code, stripInset: [em(0.4), em(0.9, P.code.size)], panelInset: [em(0.9, P.code.size), em(0.9, P.code.size)] },
      task: { ...C.task, gap: em(1.6) - box, apart: em(0.2) },
      footnote: { ...C.footnote, numberColumn: 0, numberGap: em(0.1, P.footnote.size) },
      figure: { ...C.figure, labelColumn: em(3, P.caption.size) },
    },
    form: {
      ...t.form,
      // The label column of every callout, so their texts line up.
      labelColumn: pt(4.6 * P.body.size * ss),
      calloutColumn: mm(0),
      titleBelow: mm(em(2.2) * ss * air),
      textBelowHead: mm(em(0.2) * ss * air),
      datePad: mm(em(0.75, P.date.size) * ss),
      tableHeadTop: pt(0.45 * P.table.size * ss * air),
      tableHeadBottom: pt(0.4 * P.table.size * ss * air),
      tableCell: pt(0.2 * P.table.size * ss * air),
      tableEdge: pt(0.3 * P.table.size * ss * air),
    },
  };
}

/** `of` with the lengths under `keys`, single or in a list, at the tight gap. */
function closer<T>(of: T, ...keys: (keyof T)[]): T {
  const less = (v: unknown): unknown => (Array.isArray(v) ? v.map(less) : (v as number) * TIGHT.gap);
  return { ...of, ...Object.fromEntries(keys.map((k) => [k, less(of[k])])) };
}

/**
 * The same page with less air: lines sit closer and gaps are smaller, while text
 * sizes and margins stay. The lengths in `form` are made tight where they are set.
 */
function tighten(t: Tokens): Tokens {
  const C = t.component;
  // Above and below only: the insets are [y, x] or [top, right, bottom, left].
  const upright = (inset: number[]) => inset.map((n, i) => (i % 2 ? n : n * TIGHT.gap));
  return {
    ...t,
    // Display type is already set close; only looser lines close up.
    type: Object.fromEntries(Object.entries(t.type).map(([k, r]) => [k, r.leading > r.size * 1.2 ? { ...r, leading: r.size + (r.leading - r.size) * TIGHT.leading } : r])),
    space: closer(t.space, "paragraph", "block", "figureAbove", "captionAbove", "h2", "h3", "h4", "h5", "h6", "subtitleAbove", "dateAbove", "listItem", "listAbove", "rowGap", "rowGapH3", "signatureAbove"),
    lesson: closer(t.lesson, "cueGap", "cueStack", "summaryAbove"),
    component: {
      ...C,
      callout: { ...C.callout, inset: upright(C.callout.inset) },
      code: { ...C.code, stripInset: upright(C.code.stripInset), panelInset: upright(C.code.panelInset) },
    },
  };
}
