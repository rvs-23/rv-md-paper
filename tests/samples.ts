/** Test documents: the example notes plus the fixtures. */
import { fileURLToPath } from "node:url";
import { join } from "node:path";
import { lookTokens } from "../src/look.js";
import { resolveOptions, type CliLayer } from "../src/options.js";
import { loadTokens, type Tokens } from "../src/theme.js";

/** The tokens of a document printed with these flags. */
export const tokensFor = (flags: CliLayer = {}): Tokens => lookTokens(loadTokens(), resolveOptions(flags, {}));

const ROOT = fileURLToPath(new URL("..", import.meta.url));
const DESIGN = join(ROOT, "examples");

export const SAMPLES: Record<string, string> = {
  "spark-skew": join(DESIGN, "spark-skew.md"),
  "word-counter": join(DESIGN, "word-counter.md"),
  "tmux-101": join(DESIGN, "tmux-101.md"),
  "guitar-201": join(DESIGN, "guitar-201.md"),
  "essay-scripts": join(DESIGN, "essay-scripts.md"),
  components: join(ROOT, "tests", "fixtures", "vault", "notes", "components.md"),
  "mermaid-all": join(ROOT, "tests", "fixtures", "mermaid-all.md"),
  "mermaid-hostile": join(ROOT, "tests", "fixtures", "mermaid-hostile.md"),
  features: join(ROOT, "tests", "fixtures", "features.md"),
};

/** Every flag value, each changed alone against the defaults. */
export const VARIANTS: Array<Record<string, string | boolean>> = [
  {},
  { type: "cornell" },
  { type: "note" },
  { "paper-bg": "linen" },
  { font: "atkinson" },
  { accent: "blue" },
  { accent: "espresso" },
  { accent: "none" },
  { "page-size": "A5" },
  { "cue-side": "right" },
  { headings: "numbers" },
  { spacing: "tight" },
  { headings: "numbers" },
  { headings: "mark" },
  { headings: "fills" },
  { logo: "capitals" },
  { logo: "none" },
  { layout: "rail" },
];
