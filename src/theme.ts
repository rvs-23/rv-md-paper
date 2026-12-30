/**
 * Flattens one document's tokens (src/look.ts) into a theme and serialises it as
 * a Typst dictionary. A5 scaling and the Indic adjustments happen here, so the
 * Typst template only reads values.
 */
import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import type { Tokens } from "./look.js";
import type { Options } from "./options.js";

export const TOKENS_PATH = fileURLToPath(new URL("../assets/tokens.json", import.meta.url));

// The token file is the design contract: its type is the file's own shape, so a
// renamed or missing token fails the type-check wherever it is read.
export type TokenFile = typeof import("../assets/tokens.json", { with: { type: "json" } });
export type { Tokens };

export function loadTokens(): TokenFile {
  return JSON.parse(readFileSync(TOKENS_PATH, "utf8"));
}

/** A value emitted verbatim into Typst (lengths, colours, raw expressions). */
export class Raw {
  constructor(readonly code: string) {}
}
export const pt = (n: number) => new Raw(`${round(n)}pt`);
export const mm = (n: number) => new Raw(`${round(n)}mm`);
const em = (n: number) => new Raw(`${round(n)}em`);
const rgb = (hex: string) => new Raw(`rgb("${hex}")`);
const round = (n: number) => Math.round(n * 1000) / 1000;

export interface Theme {
  [k: string]: unknown;
}

/** Build the resolved theme for one document. */
export function resolveTheme(tokens: Tokens, o: Options): Theme {
  const fonts = tokens.fonts;
  const a5 = o.pageSize === "A5";
  const ts = a5 ? tokens.page.a5TypeScale : 1;
  const ss = a5 ? tokens.page.a5SpaceScale : 1;
  const indic = o.lang === "hi" || o.lang === "kn";
  const lead = indic ? tokens.indic.leadingScale : 1;

  const c: Record<string, Raw> = {};
  for (const [k, v] of Object.entries(tokens.colours)) c[k] = rgb(v);

  const indicFonts = [...fonts.indic, ...fonts.symbolFallback];
  const f = {
    text: [fonts.text, ...indicFonts],
    mono: [fonts.mono, ...indicFonts],
    serif: [fonts.serif, fonts.text, ...indicFonts],
    monoAdvance: (fonts.monoAdvanceEm as Record<string, number>)[fonts.mono]!,
    ascender: fonts.ascender,
    descender: fonts.descender,
  };

  // Each type role becomes a dict the template feeds straight into text()/par().
  const t: Record<string, unknown> = {};
  for (const [name, r] of Object.entries(tokens.type)) {
    t[name] = {
      size: pt(r.size * ts),
      leading: pt(r.leading * ts * lead),
      weight: r.weight,
      tracking: em(r.tracking),
      fill: c[r.ink],
      font: r.face ?? "text",
      italic: r.italic,
    };
  }

  const page = tokens.page[o.pageSize];
  const sp = tokens.space;
  const s = {
    paragraph: mm(sp.paragraph * ss), block: mm(sp.block * ss), figureAbove: mm(sp.figureAbove * ss),
    captionAbove: mm(sp.captionAbove * ss),
    h2: sp.h2.map((n: number) => mm(n * ss)), h3: sp.h3.map((n: number) => mm(n * ss)),
    h4: sp.h4.map((n: number) => mm(n * ss)), h5: sp.h5.map((n: number) => mm(n * ss)),
    h6: sp.h6.map((n: number) => mm(n * ss)),
    signatureAbove: mm(sp.signatureAbove * ss), signatureGap: mm(sp.signatureGap * ss),
    subtitleAbove: mm(sp.subtitleAbove * ss), dateAbove: mm(sp.dateAbove * ss),
    listItem: mm(sp.listItem * ss), listAbove: mm(sp.listAbove * ss),
    rowGap: mm(sp.rowGap * ss), rowGapH3: mm(sp.rowGapH3 * ss),
    h3NumeralGap: mm(sp.h3NumeralGap * ss),
    bulletColumn: mm(sp.bulletColumn * ss), numeralColumn: mm(sp.numeralColumn * ss),
    hrWidth: mm(sp.hr.width * ss), hrStroke: pt(sp.hr.stroke), hrAround: mm(sp.hr.around * ss),
  };

  const L = tokens.lesson;
  const C = tokens.component;
  const lessonT = {
    cue: mm(page.cue), gutter: mm(page.gutter),
    cueGap: mm(L.cueGap * ss), cueStack: mm(L.cueStack * ss), runHeadZone: mm(L.runHeadZone * ss),
    summaryAbove: mm(L.summaryAbove * ss),
  };
  const comp = {
    calloutRule: pt(C.callout.rule), calloutInset: C.callout.inset.map((n: number) => mm(n * ss)),
    calloutLabelGap: mm(C.callout.labelGap * ss), calloutTitleGap: mm(C.callout.titleGap * ss),
    codeStripInset: C.code.stripInset.map((n: number) => mm(n * ss)),
    codePanelInset: C.code.panelInset.map((n: number) => mm(n * ss)),
    codeWholeBelow: C.code.wholeBelowLines, codeKeepLines: C.code.keepLines,
    tableColumnGap: mm(C.table.columnGap * ss), tableNarrowSize: pt(C.table.narrowSize * ts),
    taskBox: mm(C.task.box * ts), taskStroke: pt(C.task.stroke), taskGap: mm(C.task.gap * ss),
    taskApart: mm(C.task.apart * ss), taskTick: pt(C.task.tick),
    taskTickPath: C.task.tickPath,
    inlineImageHeight: em(C.inlineImageHeight), captionLinesReserved: C.figure.captionLinesReserved,
    tableNarrowFrom: C.table.narrowFrom, tableWholeBelow: C.table.wholeBelowRows, tableKeepRows: C.table.keepRows, tableFloorSize: pt(C.table.floorSize), tableCardRow: C.table.cardRowShare, tableShrinkTo: C.table.shrinkTo, tableShareSteps: C.table.shareSteps, tableShareGain: C.table.shareGain, cellImageMost: C.table.pictureMost, tableParagraphGap: mm(C.table.paragraphGap * ss),
    footnoteNumberGap: mm(C.footnote.numberGap * ss),
    quoteInset: mm(C.quote.inset * ss),
    embedRule: pt(C.embed.rule), embedLabelGap: mm(C.embed.labelGap * ss),
    footnoteRule: pt(C.footnote.rule),
    footnoteNumberColumn: mm(C.footnote.numberColumn * ss), footnoteUrlSize: pt(C.footnote.urlSize * ts),
    footnoteClearance: mm(C.footnote.clearance * ss), footnoteApart: mm(C.footnote.apart * ss),
    figureLabelColumn: mm(C.figure.labelColumn * ss), pxPerInch: C.figure.pxPerInch,
    linkUnderline: pt(C.link.underline), linkOffset: pt(C.link.offset),
    markPadX: mm(C.mark.padX), inlineCodePadX: mm(C.inlineCodePadX), inlineCodeScale: em(C.inlineCodeScale),
    inlineMathScale: em(C.inlineMathScale), mathShrinkTo: C.mathShrinkTo,
    keepWithNext: pt(C.keepWithNext * ss),
    logoHeight: mm(C.logo.height * ss),
    watermarkSize: pt(C.watermark.size * ts), watermarkAngle: new Raw(`${C.watermark.angle}deg`), watermarkFill: c[C.watermark.tone],
    kbdStroke: pt(C.kbd.stroke), kbdRadius: pt(C.kbd.radius),
    tocIndent: mm(C.toc.indent * ss), tocBelow: mm(C.toc.below * ss), coverTitleAt: C.cover.titleAt,
  };

  // Callout looks resolve to colours here; `code` none means inline code sets plain.
  const looks: Record<string, Record<string, Raw | null>> = {};
  for (const [look, roles] of Object.entries(tokens.calloutLooks as Record<string, Record<string, string | null>>)) {
    looks[look] = Object.fromEntries(Object.entries(roles).map(([k, v]) => [k, v === null ? null : c[v] ?? null]));
  }
  const label = (k: string) => labelFor(tokens, o.lang, k, true);
  const land = o.orientation === "landscape";

  return {
    type: o.type,
    cueSide: o.cueSide,
    headings: o.headings,
    rail: o.layout === "rail",
    orientation: o.orientation,
    lang: o.lang,
    strongWeight: tokens.strongWeight,
    // Indic scripts have no italic: emphasis prints heavier instead.
    emphasisWeight: indic ? tokens.indic.emphasisWeight : null,
    c,
    f,
    t,
    s,
    page: {
      // A landscape document swaps the sheet's sides; margins stay the same.
      width: mm(land ? page.height : page.width), height: mm(land ? page.width : page.height),
      top: mm(page.top), side: mm(page.side),
      bottom: mm(page.bottom),
      headerTop: mm(page.headerTop), footerBottom: mm(page.footerBottom), footerGap: mm(page.footerGap),
      textWidth: mm(textWidthMm(tokens, o.pageSize, o.orientation)),
      // Body column width, used to measure blocks for keep-whole decisions.
      bodyWidth: mm(bodyWidthMm(tokens, o, o.orientation)),
    },
    lesson: lessonT,
    comp,
    looks,
    glyphs: tokens.glyphs,
    labels: { figure: label("figure"), continued: label("continued"), contents: labelFor(tokens, o.lang, "contents") },
    form: tokens.form,
  };
}

/** Width of the body column in mm: the text width, less the cue column and gutter in a lesson. */
export function bodyWidthMm(tokens: Tokens, o: Pick<Options, "type" | "pageSize">, orient: "portrait" | "landscape" = "portrait"): number {
  const page = tokens.page[o.pageSize];
  const text = orient === "landscape" ? textWidthMm(tokens, o.pageSize, orient) : page.textWidth;
  return o.type === "note" ? text : text - page.cue - page.gutter;
}

/** Text width in mm: the token value in portrait; in landscape, the page height less both side margins. */
export function textWidthMm(tokens: Tokens, size: Options["pageSize"], orient: "portrait" | "landscape"): number {
  const page = tokens.page[size];
  return orient === "landscape" ? page.height - 2 * page.side : page.textWidth;
}

/**
 * Labels for callouts and lesson parts, in the document's script. An English one
 * starts with a capital; `asWritten` keeps its own case ("continued").
 */
export function labelFor(tokens: Tokens, lang: string, key: string, asWritten = false): string {
  const table = (tokens.indic.labels as Record<string, Record<string, string>>)[lang];
  const local = table?.[key.toLowerCase()];
  if (local) return local;
  const english = (tokens.labels as Record<string, string>)[key] ?? key;
  if (asWritten) return english;
  const lower = english === english.toUpperCase() ? english.toLowerCase() : english;
  return lower.charAt(0).toUpperCase() + lower.slice(1);
}

function esc(s: string): string {
  return s.replace(/\\/g, "\\\\").replace(/"/g, '\\"');
}

/** Serialise a JS value as a Typst expression. Dict keys must be valid identifiers. */
export function toTypst(v: unknown, indent = ""): string {
  if (v instanceof Raw) return v.code;
  if (v === null || v === undefined) return "none";
  if (typeof v === "boolean") return v ? "true" : "false";
  if (typeof v === "number") return String(v);
  if (typeof v === "string") return `"${esc(v)}"`;
  if (Array.isArray(v)) return `(${v.map((x) => toTypst(x, indent)).join(", ")}${v.length === 1 ? "," : ""})`;
  const inner = indent + "  ";
  const entries = Object.entries(v as Record<string, unknown>).map(([k, x]) => `${inner}${k}: ${toTypst(x, inner)}`);
  return entries.length ? `(\n${entries.join(",\n")},\n${indent})` : "(:)";
}
