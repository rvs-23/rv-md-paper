/** Folders the tool ships with, found from this file's location (src/ or dist/). */
import { join } from "node:path";
import { fileURLToPath } from "node:url";

const REPO = fileURLToPath(new URL("..", import.meta.url));
export const FONTS_DIR = join(REPO, "assets", "fonts");
export const PACKAGES_DIR = join(REPO, "assets", "typst");
