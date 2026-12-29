/** Flag schema and option resolution: explicit CLI flag, then front matter, then default. */
import { papers } from "rv-design-tokens";

/** A regular note, or the lesson with large questions beside the text. */
export type DocType = "note" | "cornell";
/** The paper, and with it every colour. */
export type Paper = keyof typeof papers;
/** The faces, and with them the print sizes, the page margins, the corner radius and the small mark. */
export type FontSet = "anek" | "atkinson";
/** Which of blue and espresso the colours keep. */
export type Accent = "both" | "blue" | "espresso" | "none";
export type Spacing = "normal" | "tight";
/** What stands beside a `##`: the number the note has, a counted one, or the small mark. */
export type Headings = "written" | "numbers" | "mark" | "fills";
export type Layout = "open" | "rail";
export type PageSize = "A4" | "A5";
export type CueSide = "left" | "right";
export type Lang = "en" | "hi" | "kn";
export type Orientation = "portrait" | "landscape";

export interface Options {
  type: DocType;
  paperBg: Paper;
  accent: Accent;
  font: FontSet;
  spacing: Spacing;
  headings: Headings;
  /** One of the package's logos by name, `none`, or an image file. */
  logo: string;
  layout: Layout;
  /** An image file printed after the last line of a note. */
  sign: string | undefined;
  pageSize: PageSize;
  cueSide: CueSide;
  author: string | undefined;
  lang: Lang;
  orientation: Orientation;
  toc: boolean;
  cover: boolean;
  watermark: string | undefined;
}

type Spec =
  | { kind: "enum"; key: string; values: readonly string[]; def: string }
  | { kind: "bool"; key: string; def: boolean }
  | { kind: "text"; key: string; def?: string };

/** Flag name (kebab case, as typed on the CLI and in front matter) to its spec. */
export const FLAGS = {
  type: { kind: "enum", key: "type", values: ["note", "cornell"], def: "note" },
  "paper-bg": { kind: "enum", key: "paperBg", values: Object.keys(papers), def: "snow" },
  accent: { kind: "enum", key: "accent", values: ["both", "blue", "espresso", "none"], def: "both" },
  font: { kind: "enum", key: "font", values: ["anek", "atkinson"], def: "anek" },
  spacing: { kind: "enum", key: "spacing", values: ["normal", "tight"], def: "normal" },
  headings: { kind: "enum", key: "headings", values: ["written", "numbers", "mark", "fills"], def: "written" },
  logo: { kind: "text", key: "logo", def: "mark" },
  layout: { kind: "enum", key: "layout", values: ["open", "rail"], def: "open" },
  sign: { kind: "text", key: "sign" },
  "page-size": { kind: "enum", key: "pageSize", values: ["A4", "A5"], def: "A4" },
  "cue-side": { kind: "enum", key: "cueSide", values: ["left", "right"], def: "left" },
  author: { kind: "text", key: "author" },
  lang: { kind: "enum", key: "lang", values: ["en", "hi", "kn"], def: "en" },
  orientation: { kind: "enum", key: "orientation", values: ["portrait", "landscape"], def: "portrait" },
  toc: { kind: "bool", key: "toc", def: false },
  cover: { kind: "bool", key: "cover", def: false },
  watermark: { kind: "text", key: "watermark" },
} satisfies Record<string, Spec>;

/** A flag name, as typed on the CLI and in front matter. */
export type Flag = keyof typeof FLAGS;

/** Flags that only set the look: a value they don't know warns in front matter, and the note still prints. */
const LENIENT: ReadonlySet<string> = new Set<Flag>(["paper-bg", "accent", "font", "spacing", "headings", "layout"]);

export class OptionError extends Error {}

/** A raw layer: flag name → value as given (string from the CLI, any YAML scalar from front matter). */
export type Layer = Record<string, unknown>;

/** The CLI layer: only real flag names, so a misspelt key fails the typecheck instead of being ignored. */
export type CliLayer = Partial<Record<Flag, unknown>>;

const scalar = (v: unknown): v is string | number | boolean => ["string", "number", "boolean"].includes(typeof v);

/** `warn` is set only for front matter, where a stray list or map is skipped instead of failing the run. */
function coerce(spec: Spec, raw: unknown, name: string, warn?: string[]): unknown {
  if (spec.kind === "text") {
    if (typeof raw === "string" || typeof raw === "number") return String(raw).trim() || spec.def;
    if (warn) {
      // Obsidian writes multi-value properties as lists.
      if (Array.isArray(raw) && raw.length && raw.every(scalar)) return raw.map((x) => String(x).trim()).filter(Boolean).join(", ") || spec.def;
      warn.push(`${name}: expected text, ignored`);
      return spec.def;
    }
    throw new OptionError(`${name}: expected text, got ${JSON.stringify(raw)}`);
  }
  if (spec.kind === "bool") {
    if (typeof raw === "boolean") return raw;
    const s = String(raw).toLowerCase();
    if (["true", "on", "yes", "1", ""].includes(s)) return true;
    if (["false", "off", "no", "0"].includes(s)) return false;
    throw new OptionError(`${name}: expected on or off, got ${JSON.stringify(raw)}`);
  }
  const s = String(raw);
  // A4/A5 are case-insensitive; every other value is lower case.
  const v = spec.key === "pageSize" ? s.toUpperCase() : s.toLowerCase();
  if (spec.values.includes(v)) return v;
  throw new OptionError(`${name}: expected ${spec.values.join(", ")}, got ${JSON.stringify(raw)}`);
}

/**
 * Merge layers per flag. Front matter `type:` is silent about a value it doesn't
 * know, because Obsidian notes use it for their own purposes; an unknown value of
 * a flag that sets the look warns. Any other bad value is an error naming its layer.
 */
export function resolveOptions(cli: CliLayer, frontMatter: Layer, warnings?: string[]): Options {
  const out: Record<string, unknown> = {};
  for (const [flag, spec] of Object.entries(FLAGS) as [Flag, Spec][]) {
    let value: unknown = spec.def;
    let fm = frontMatter[flag];
    // YAML reads an empty `toc:` as null; for a switch, empty means on.
    if (fm === null && spec.kind === "bool") fm = "";
    if (fm !== undefined && fm !== null) {
      if (flag === "type") {
        const t = String(fm).toLowerCase();
        if ((spec as { values: readonly string[] }).values.includes(t)) value = t;
      } else {
        try {
          value = coerce(spec, fm, `front matter ${flag}`, warnings ?? []);
        } catch (e) {
          if (!LENIENT.has(flag)) throw e;
          warnings?.push(`${(e as Error).message}; using ${value}`);
        }
      }
    }
    const c = cli[flag];
    if (c !== undefined) value = coerce(spec, c, `--${flag}`);
    out[spec.key] = value;
  }
  return out as unknown as Options;
}
