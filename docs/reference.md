# Reference

Every flag, every piece of Markdown and every rule. To learn `mdpdf`, start with the [tutorial](tutorial.md). To do one thing, see [How do I…?](how-to.md). This page is for looking something up, and the rare cases are folded.

**On this page:** [command line](#command-line) · [front matter](#front-matter) · [title and headings](#title-and-headings) · [output](#output-formats) · [Markdown](#markdown) · [page orientation](#page-orientation) · [contents, cover, logo and signature](#contents-cover-watermark-logo-and-signature) · [lessons](#lesson-structure) · [where pages break](#pagination) · [design tokens](#design-tokens)

## Command line

```
mdpdf <note.md> [-o out.pdf|out.png|out.svg] [options]
```

One input file, ending in `.md` or `.markdown`. Zero, several or another type is a usage error.

There are two types of page. `note` sets a plain Obsidian note in one column. `cornell` is a lesson: questions and `:::margin` notes go in a column beside the text (see [Lesson structure](#lesson-structure)).

| Flag | Values | Default | Front matter key |
|---|---|---|---|
| `--type` | `note`, `cornell` | `note` | `type` |
| `--paper-bg` | `snow`, `linen`, `coffee` | `snow` | `paper-bg` |
| `--accent` | `both`, `blue`, `espresso`, `none` | `both` | `accent` |
| `--font` | `anek`, `atkinson` | `anek` | `font` |
| `--spacing` | `normal`, `tight` | `normal` | `spacing` |
| `--headings` | `written`, `numbers`, `mark`, `fills` | `written` | `headings` |
| `--logo` | `mark`, `rain`, `cube`, `capitals`, `name`, `none`, or an image path | `mark` | `logo` |
| `--layout` | `open`, `rail` | `open` | `layout` |
| `--sign` | image path | none | `sign` |
| `--page-size` | `A4`, `A5` (any case) | `A4` | `page-size` |
| `--cue-side` | `left`, `right` (lessons) | `left` | `cue-side` |
| `--no-toc`, `--no-cover` | switch, CLI only | none | none |
| `--author` | text | none | `author` |
| `--lang` | `en`, `hi`, `kn` | `en` | `lang` |
| `--orientation` | `portrait`, `landscape` | `portrait` | `orientation` |
| `--toc` | switch | off | `toc` |
| `--cover` | switch | off | `cover` |
| `--watermark` | text | none | `watermark` |
| `-o`, `--output` | path ending `.pdf`, `.png` or `.svg` | input name + `.pdf`, beside the input | none |
| `--typst` | switch | off | none |
| `--no-mermaid` | switch | off | none |
| `-h`, `--help` | switch | | none |
| `-v`, `--version` | switch | | none |

<details>
<summary>What each flag does exactly</summary>

- `--type cornell` on a note with nothing for its left column (no `##` heading, no `:::margin` note and no knowledge-check question) prints it as a note.
- `--paper-bg` sets every colour. `--font` sets the faces, the print sizes, the corner radius and the small mark in the header.
- `--accent` keeps both accent colours, one of them or neither:

  | Value | Blue: highlights, links, underlines, text inside code, the main bar or line | Espresso: the title, numbers, code keywords |
  |---|---|---|
  | `both` | yes | yes |
  | `blue` | yes | no |
  | `espresso` | no | yes |
  | `none` | no | no |

  Without blue, highlights are grey, links are in black with a grey underline, and the main bar or line of a chart is in black. Without espresso, the title is black and numbers and code keywords are grey. The small mark in the header follows the same choice. So does the dark `danger` callout, which is in black without blue.
- `--spacing tight` makes the gaps 70% as large, and takes about a quarter off the space between lines. Text sizes and page margins stay.
- `--layout rail` draws a heavy line across the column above each `##` of a note.
- `--toc` and `--cover` take no value. Each has a `--no-` form that forces it off, even when front matter turns it on.
- `--typst` writes the generated Typst source to `<input name>.typ`, or to `-o`, which must then end in `.typ`.
- Values can be in any case, such as `Snow` or `a4`.
- Boolean front matter accepts `true`, `false`, `on`, `off`, `yes`, `no`, `1`, `0`. An empty value (`toc:` with nothing after it) counts as on.

</details>

## Precedence

For each option: an explicit CLI flag, then front matter, then the default.

<details>
<summary>What happens with a wrong value</summary>

A front matter `type` that `mdpdf` doesn't know is ignored, because Obsidian notes use `type` for their own purposes. An unknown `paper-bg`, `accent`, `font`, `spacing`, `headings`, `layout` or `logo` in front matter warns, and the default applies. A list where text is expected (Obsidian's multi-value properties) is joined with commas; any other list or map there is ignored with a warning. Every other bad front matter value is an error. So is a bad value on the command line, and the message names the possible ones.

</details>

## Front matter

Settings between `---` lines at the very top of the note, written in YAML.

| Key | Effect |
|---|---|
| `type`, `paper-bg`, `accent`, `font`, `spacing`, `headings`, `logo`, `layout`, `sign`, `page-size`, `cue-side`, `author`, `lang`, `orientation`, `toc`, `cover`, `watermark` | Same as the flag of the same name. |
| `title` | The title, when the note has no leading `#` heading. |
| `subtitle` | Line under the title. |
| `date` | Printed under the title. A date such as `2026-11-02`, alone, prints as `2 November 2026`. Anything else, including a date with more after it, prints as written. |
| `locator` | Header text, top left. Default: the note's parent folder name. |
| `series` | Footer text, bottom left. Default: the vault name. Outside a vault it is left out unless `locator` is set, so the folder name doesn't print twice. |

The vault is the nearest parent folder that holds `.obsidian`. With none, it is the note's own folder. An empty block is fine. Invalid YAML stops the run, except in an embedded note, where it warns.

## Title and headings

- A leading `#` heading is the title; without one, front matter `title` is. Later `#` headings act as `##`.
- `##` is a section. `###` is a sub-section. `####` is a small grey label. `#####` is a medium-weight line. `######` is an italic grey line. Deeper levels fold into level 6.
- A word wider than three quarters of the line, in a title, heading or text, breaks after `_`, `.`, `/`, `:` or `-`, or anywhere if it has none.
- `## 3. Name` and `### 3. Name`: the `3.` becomes a numeral. In a lesson, the number of a `##` prints only with `--headings numbers`.
- In a note, content under a numbered `###` hangs at the numeral column.
- `--headings` sets what stands beside each `##`:

  | Value | Beside a `##` |
  |---|---|
  | `written` | The number written in the heading, if it has one. |
  | `numbers` | A number on every section: the written one, else its place in the note. |
  | `mark` | The small mark, in colour. It takes the place of a written number, also in the contents list. |
  | `fills` | The small mark with only as much in colour as the note has come: a little at the first section, all of it at the last. The rest is pale. |

  The mark is the one that goes with the font, or the one `--logo rain` or `--logo cube` asks for.

## Output formats

| Extension | Result |
|---|---|
| `.pdf` | One file. |
| `.png` | One file per page, `out.png` becomes `out-1.png`, `out-2.png`. 144 ppi. |
| `.svg` | One file per page, same naming. |

An export with fewer pages than the last one leaves the extra files in place and warns, naming them.

Output is deterministic: same input, same bytes, given the same Typst version (and mermaid-cli and Chrome versions for diagrams). See [Explanation](explanation.md).

## Exit codes

| Code | Meaning |
|---|---|
| 0 | Success, or help or version printed. |
| 1 | Other failure: invalid front matter YAML, unexpected error. |
| 2 | Usage error: unknown flag, bad value, wrong number of inputs, missing input file, input that is a directory or not Markdown, bad output extension, output that cannot be written. |
| 3 | Typst failed, or Typst was not found. |

Warnings go to stderr, prefixed `mdpdf: warning:` or `typst:`. They do not change the exit code.

## Environment variables

| Variable | Effect |
|---|---|
| `MDPDF_TYPST` | Typst binary. Default `typst` on PATH. |
| `MDPDF_MMDC` | Path to `mmdc`. Default: first `mmdc` on PATH. If it isn't found, diagrams print as code with a warning. |
| `PUPPETEER_EXECUTABLE_PATH` | Chrome for diagrams. Default: Puppeteer's chrome-headless-shell if installed, else Google Chrome in `/Applications` on macOS, else whatever Puppeteer finds. |
| `SOURCE_DATE_EPOCH` | PDF creation timestamp. Default `0`. |

## Markdown

### Text

| Syntax | Renders as |
|---|---|
| Paragraphs | Ragged right, no hyphenation. A number stays on the line with its unit (`10 GB`, `5 ms`, `40 mm`, `₹4.9 Cr`, `₹52 L`). |
| `**bold**` | Heavier weight. |
| `*italic*` | Italic. For `hi` and `kn`, weight 500. |
| `~~strike~~` | Struck, grey. Two tildes only. |
| `` `code` `` | Mono, on a tone darker than the surface. No background in margin notes, answers, captions, tables and the summary. |
| `<br>` | Line break. |
| `<sup>`, `<sub>` | Superscript, subscript. |
| `<u>` | Underlined, like a link's underline. |
| `<kbd>` | Mono, in a hairline box. |
| Other HTML | Inline: the tag is dropped and its text kept, with a warning naming the tag. A block of HTML on lines of its own (`<details>`, `<center>…</center>`) is dropped with its text, with a warning. Closing tags and `<!-- comments -->` drop without one. |
| `---` | Short centred rule. |
| `> quote` | Indented and slanted. When the last of several paragraphs is all in `*emphasis*`, it prints small and upright under the quote, as the source. |

### Lists and tasks

- `-` bullets print as an en dash. Ordered lists print small numerals; the start number is kept. Nested ordered lists use letters.
- `- [ ]` and `- [x]` print checkboxes; done items turn grey. A plain item in a task list keeps its dash.

### Tables

GFM tables with column alignment. A heavy rule runs above and below, a thin one under the head, and none between rows. Heads print as written, and a long one wraps at its spaces rather than widening its column. Column widths follow content length, and a short column gets its whole width first, so its cells stay on one line beside a long text. When that leaves one column with most of the text and little room, it gets more, if the table becomes clearly shorter. A picture alone in a cell gets the width of the cell. Tables with more than five columns use a smaller size.

### Code

Fenced blocks. The info string takes these forms:

````
```py
```py title="app.py"
```{.py filename="app.py" lang-label="Python"}
````

<details>
<summary>How code prints</summary>

- The block prints in an outlined panel. `title` or `filename` prints in the strip above the code.
- The language label is the language with a capital, such as Python, JavaScript or YAML. `lang-label` overrides it.
- Highlighting marks strings, keywords and comments (in italic).
- Tabs become four spaces. Lines wrap to the panel width, at a space where one is near the end, else after `,` `(` `[` `{` or before `.`. A wrapped line hangs two columns past its indent and shows `↪`.
- Fences inside callouts and quotes work.

</details>

### Figures

A paragraph that holds only an image, `![caption](path)` or `![[path]]`, becomes a numbered figure: `Fig. 1`, `Fig. 2`. Mermaid diagrams share the numbering.

<details>
<summary>Size, formats, and pictures that can't be read</summary>

- The alt text is the caption. Inline Markdown in it renders: code, emphasis, links, maths.
- `![caption|360](x.png)` and `![[x.png|360]]` set the width to 360 px, at 96 px per inch, capped at the column width. `|360x200` reads only the width.
- Without a width, a raster image uses its own pixel width at 96 px per inch (the same rate as `|n`), capped at the column. Small images are not enlarged.
- A figure never exceeds the page height. It scales down to fit.
- Formats: PNG, JPEG, GIF, SVG, WebP.
- An image in a line of text sets 1 em tall, with no caption. Alone in a table cell, it prints at its own width or the cell's, whichever is smaller, and up to a third of the page tall.
- Not found: `↳ target` in grey, plus a warning. Remote URL, or a damaged or truncated image file (PNG, GIF and WebP are checked block by block and JPEG up to its image data; an SVG must be well-formed XML with an `svg` root in the SVG namespace): same. So is an image that passes those checks but that Typst still can't decode, such as an SVG with an unquoted attribute or no size: each image is drawn once before the note builds.

</details>

### Maths

`$x^2$` inline and `$$x^2$$` display, in LaTeX through the vendored mitex package. Display maths is centred and numbered `(1)`, `(2)`. A formula wider than its column shrinks to fit beside its number, down to 75%. A longer one breaks into lines instead, unless it can't, like a matrix. `$$` on one line, alone in its paragraph, is display maths. A single `$$` in the middle of a line prints as text.

<details>
<summary>When a dollar sign is money, and formulas that fail</summary>

A `$` is not maths when whitespace follows the opening one, whitespace precedes the closing one, or a digit follows the closing one. `$5 and $10` prints as text.

A `%` starts a LaTeX comment to the end of its line; `\%` prints a percent sign. A formula that mitex fails on (an unknown command or environment, unbalanced braces) prints as code with a warning, and the others still print as maths; comments are not checked. On Typst 0.14, `\trianglelefteq`, `\unlhd` and the other triangle relations print as code too: mitex uses their Typst 0.15 names.

</details>

### Mermaid

A fence with the language `mermaid` is drawn with mermaid-cli, in the document's colours and fonts, and set as a numbered figure. A diagram too wide to read is drawn again with tighter spacing.

<details>
<summary>Captions, charts and diagram types</summary>

- A `title:` in the diagram's own `---` header becomes the caption.
- Without mermaid-cli, with `--no-mermaid`, or when a diagram fails or uses HTML labels, the source prints as a code block labelled Mermaid.
- Bar and line charts (`xychart-beta`, upright or `horizontal`) print across the column with thin lines. The longest bar or the first line is picked out. A chart's own `title "…"` prints above it. A bar chart's scale starts at zero. A ruler marks the scale, and with one series of bars each bar's value stands at its end.
- A name after `line`, such as `line "Monday" [21, 38]`, prints at the end of its line, with its last value. Named bars, and bars of more than one series, get a key under the chart, with `Series 1`, `Series 2` for bars without a name.
- Styled types: flowchart, sequence, class, gantt, pie, timeline, mindmap, gitGraph and xychart. Other types go through mermaid-cli with the same base theme, but their look is not tuned.
- `:::accent` on a flowchart node picks it out.

</details>

### Callouts

```md
> [!tip] Optional title
> Body text.
```

The text after the marker on the first line is the title. The label stands left of the text: the type, with a capital first letter. For `hi` and `kn`, these types have script labels: note, tip, warning, danger, summary, answer, question, example, info.

| Look | Types | Appearance |
|---|---|---|
| neutral | note, info, abstract, summary, tldr, todo, example, quote, cite | No box, grey label. |
| accent | tip, hint, important, success, check, done, question, help, faq | No box, darker label. |
| warning | warning, caution, attention | The fill of a panel. |
| failure | failure, fail, missing, bug | A darker fill and an outline. |
| inverted | danger, error | A dark fill, with everything on it light. |

<details>
<summary>Folded, nested and unknown callouts</summary>

- Unknown types take the neutral look and print their own name as the label.
- `[!type]-` folds the callout to one line: the label and the title (or the label alone). The body is not printed. `[!type]+` prints open.
- Callouts nest two levels. A deeper one prints at the second level's depth.
- Inside a callout, code and inline code step one tone off the callout's fill.

</details>

### Directives

```md
:::name[Optional title]
Body.
:::
```

A space after `:::` is accepted. Directive names:

- Any callout type, such as `:::tip` or `:::warning`, makes that callout. The bracket text is the title.
- `:::margin` is a side note in a lesson, and a quiet aside in a note. `:::margin[Term]` leads the note with **Term**, as writing `**Term**` first would.
- `:::summary` is the summary of a lesson.
- `:::signature` is a sign-off. Its last line is the name, set apart like a signature; any lines before it (`Warm regards,`) print as body text above it. Formatting on the name is dropped. It stays whole on one page.
- `:::landscape` and `:::portrait` print their body on pages of that orientation; see [Page orientation](#page-orientation).
- Any other name prints its body with no wrapper.

Inline and one-line forms such as `5:45` stay plain text.

### Obsidian syntax

| Syntax | Result |
|---|---|
| `[[Note]]`, `[[Note\|alias]]` | The alias, or the target, as plain text. `Note#Heading` shows as `Note › Heading`. No link. |
| `[[#Heading]]`, `[[#Heading\|alias]]` | The same plain text, linked to that heading in this note. |
| `![[image.png]]`, `![[image.png\|300]]` | Image. A paragraph holding only an embed is a figure. |
| `![[Note]]`, `![[Note#Heading]]` | Note embed, see below. |
| `![[file.pdf]]`, audio, video and any other file that is not a note or a supported image | The file name in grey. Types mdpdf does not know, such as `.canvas` and `.heic`, also give a warning. |
| `#tag` | Mono, in a softer ink. Needs a start of text, space or `(` before it, and at least one letter. |
| `==text==` | Highlight. The markers cannot touch space inside. May wrap bold or italic. |
| `%%comment%%` | Removed, on one line or across lines. Not inside code. A `%%` that is never closed prints as text, with a warning. One that opens in a `$$` formula never reaches outside it. |
| `^block-id` at the end of a line | Removed. |
| `{#id .class}` after a heading, image or display maths | Removed (Pandoc attributes from older notes). |

<details>
<summary>How files are found, and what an embedded note prints</summary>

Files resolve relative to the note, then from the vault root, then by file name anywhere in the vault (shortest path wins). `.obsidian`, `.trash`, `.git` and `node_modules` are skipped. Nothing outside the vault root is read: a symlink whose target lies outside it counts as not found.

A note embed prints between two rules, with the note's name (and heading) above it. Its front matter is dropped. Its headings move one level deeper. Pictures inside it print. A note inside it does not open. `#Heading` takes the section up to the next heading of the same or higher level, with the note's footnote definitions. Its headings never take a section number. Inside the section, a link to its own heading leads to the embed. Block-id embeds (`#^id`) are not supported.

</details>

### Footnotes and links

- `[^1]` with `[^1]: text` prints a page footnote, numbered by position, with the number raised before the note. It can hold several paragraphs, lists, code and tables. One cited in a table header prints once, even when the header repeats on later pages or the table sets as cards. A second reference to the same note points back to the first. Two markers side by side get a comma between them, so notes 1 and 2 never read as 12. An undefined reference prints as written.
- `[text](url)` prints coloured, underlined text and the URL as a footnote, without `https://` or a trailing `/`. `[text]()` prints the text alone.
- `[text](#heading)` prints underlined text that jumps to that heading, with no footnote. The name can be GitHub's (`#my-heading`; a repeated heading adds `-1`, `-2`) or Obsidian's (`#My%20Heading`). A name that no heading has prints the text and warns. Inside an embedded note, links reach only that note's headings.
<details>
<summary>Reference links, bare URLs and email addresses</summary>

- Reference links and images, `[text][ref]`, `[ref][]`, `[ref]` and `![alt][ref]`, use the note's `[ref]: url` definitions and print as their inline forms.
- A bare URL, or a link whose text is its URL (or its address, for `mailto:`), prints in mono, with no footnote, and can be clicked. Other `mailto:` links get the address as their footnote.

</details>

### Cross-references

- `{#fig:name}` after an image (`![Cap](x.png){#fig:name}`, `![[x.png]]{#fig:name}` or the reference form `![Cap][ref]{#fig:name}`) or `{#eq:name}` after display maths (`$$…$$ {#eq:name}`) names it. Ids work inside callouts, quotes and lists too.
- `[@fig:name]` prints `Fig. 1`; `[@eq:name]` prints `(1)`. The reference may come before or after its target.
- A reference to a name that doesn't exist prints as written, `[@fig:name]`, with a warning. A name used twice keeps the first, with a warning.

### Page breaks

- `\newpage` as a paragraph of its own, with an empty line above and below, or `<div style="page-break-after: always"></div>`, starts a new page.
- `{.pagebreak}` after a `##` to `######` heading (`## Checklist {.pagebreak}`) starts that section on a new page. On the title it is ignored.
- Inside a callout, list, quote, embed, margin note, summary or a numbered step's body, a page break is ignored.

### Symbols

<details>
<summary>Which symbols print, and in which font</summary>

Symbols such as ❗ ✓ ✗ ⚠ ★ ☐ ☑ and emoji such as 🚩 ✅ ❌ print in the text's own ink colour. Each fallback list ends with Typst's built-in DejaVu Sans Mono and New Computer Modern Math, then the bundled Noto Sans Symbols 2 and Noto Emoji, so a symbol prints from the first of these that has it (✓ ✗ ⚠ come from DejaVu). Colour emoji are not supported. A character that prints but that no bundled font has gets a warning, wherever it comes from: the text, the front matter or an embedded note.

</details>

## Page orientation

- `--orientation landscape` sets every page landscape. Margins stay the same and the text column takes the extra width; a lesson keeps its side columns, and the text column widens.
- `{.landscape}` (or `{.portrait}`) after a top-level `##` to `######` heading prints that section, up to the next heading of the same or higher level, on pages of that orientation. A `---` just before the section is dropped, since the section starts a page.
- A `:::landscape … :::` (or `:::portrait`) container does the same for any content.
<details>
<summary>What happens around a turned page</summary>

- That content starts a new page. The page after it returns to the document's orientation. A run longer than a page continues on pages of the same orientation.
- The header, footer and folio follow each page's orientation, and page numbers run on in sequence.
- Tables, code and diagrams fit the width of the page they sit on, and figures and kept-whole blocks fit its height. A wide table that doesn't fit in portrait gets a landscape page automatically (see [Pagination](#pagination)). Inside a callout, list or other container, `:::landscape` prints its content in place.

</details>

## Contents, cover, watermark, logo and signature

- `--toc` prints a contents list after the title: each `##`, and indented beneath it each `###`, with its page number. Headings inside callouts, lists and embeds are left out. In a lesson the contents sit before the first row.
- `--cover` prints the title, subtitle, date and author alone on a first page, with no header or footer. Numbering starts at 1 on the page after it. Without a title it is ignored, with a warning.
- `--watermark Draft` prints large, light text diagonally across every page, the cover included, under the text.
- `--logo` sets what prints top right, on the header line:

  | Value | Prints |
  |---|---|
  | `mark` | The small mark of the font: the rain with `anek`, the cube with `atkinson`. |
  | `rain`, `cube` | That mark. The rain's drops and the cube's top row are blue, the rest espresso, as far as `--accent` keeps them. |
  | `capitals`, `name` | One of the two name logos, in its own greys. |
  | `none` | Nothing. |
  | a path | Your image, 7 mm tall. |

- `--sign signature.svg` prints the image after the last line of a note, about 62 px tall. It stays on the page of the last paragraph. Lessons are not signed. There is no built-in signature.
- A `--logo` or `--sign` path is read from anywhere, relative to the working folder. In front matter it resolves like an embed: next to the note, then from the vault root, then by name. A missing file, or one Typst can't draw, warns and prints nothing. A single word that is neither a value above nor a file is an error for `--logo`, and a warning in front matter.

## Lesson structure

Set `type: cornell`. The page has a side column beside the text, and `--cue-side` picks the side. The column is 104 pt wide, 17 pt from the text.

One row is made for:

- each `##`;
- each `###`;
- each knowledge-check question;
- the content before the first heading, in a row with no heading.

The rest is body text of the row above it, `####` included. A `##` with no text of its own, followed straight by a `###`, shares that row. A `##` or `###` inside a callout, list or embed sets as a body heading.

| Source | Where it goes |
|---|---|
| The first `:::margin` under a `##` or `###` that has no `[Term]`, is one paragraph and ends with `?` | The section's question, large in the side column. |
| Any other `:::margin` | Under the question of the nearest earlier `##` or `###`. Several stack. |
| `##` | Above its text, or large in the side column when it has no question. |
| `###` | Above its text. |
| An ordered list of one item, then a folded callout | A question row. The question is in the text column, with its list number. The answer is beside it, labelled by the callout title, else Answer. |
| `> [!summary]` or `:::summary` at the top level | The summary, with its label beside it. |

<details>
<summary>Small rules of a lesson page</summary>

In a lesson:

- The date stands left of the title.
- A left side column sets flush right; a list keeps its markers beside its text and sits against the right edge as one block.
- There are no lines between sections, and no section numbers unless `--headings numbers` asks for them. A step number on a `###` stays. With `--headings mark` or `fills`, the mark stands before the section's heading.

A word wider than its column breaks after `_`, `.`, `/`, `:` or `-`, or anywhere if it has none. Footnotes start at the text column, with no rule above them.

A side note belongs to a row, so it cannot overlap the text of another row. If the side column is taller than the text, the row grows. A row starts on a new page when its whole side column would not fit.

Running head: from page 2, the text of the latest earlier `##`, without its footnotes, prints beside the text at the top of the page, unless a row begins within 12 mm of the top or the previous row's side column continues onto the page.

In a note there are no rows: `:::margin` is an aside and a summary is a callout.

</details>

## Pagination

Headings stay with their text, and pictures, callouts and short tables stay whole. The exact rules:

<details>
<summary>Every rule for page breaks</summary>

- Headings keep with the next block. So does a paragraph that is only bold text (`**hogu**`), or a line of up to 300 characters ending in a colon. If under 64 pt remain (51 pt on A5), the heading moves to the next page. Inside callouts, embeds and lists, a heading does not move.
- A lesson row needs room for its whole side column; a question row stays whole.
- A `---` just before a heading moves with it and is dropped when the heading starts a page. Any other `---` that lands at a page top is not drawn. In a lesson, a `---` closing a section is not drawn: the next section marks the break.
- Callouts, figures, summaries and code blocks under 12 lines move whole to the next page rather than split. A block taller than a page splits where it starts, since moving it would only leave a gap.
- Code of 12 lines or more splits across pages, and starts only where at least 4 lines fit. Each new page repeats the strip, with `continued` (or `· continued` after a title).
- A figure taller than a page scales down.
- Footnotes sit at the foot of the page that cites them. A block of up to 400 characters after a heading, or a short table of up to 1,500, moves to the next page together with its footnotes. Around the end of a page, a footnote can still land on the page before or after its line in four cases: a longer paragraph right after a heading, text further down a lesson section, the last rows of a long table, and the second of two footnotes that don't both fit.
- A table's longest words may take at most 80% of the width; past that its text shrinks, down to 6.5 pt, so the wordiest columns get the rest.
- A table that can't be read in portrait (its words don't fit even at 6.5 pt, or a row would be taller than 90% of a page) moves to a landscape page of its own if it fits there, taking the heading and intro line just before it. The page after it returns to portrait. Inside callouts, lists and lessons no page can start, so this step is skipped.
- A table that doesn't fit in landscape either prints as one card per row: the row's name in bold, then each header beside its cell. A single row taller than a page prints as a card on its own, and the table resumes after it with its header.
- A paragraph of up to 300 characters straight before a table introduces it and stays on the table's page.
- A table with fewer than 9 body rows moves whole to the next page. A longer one starts only where its header and first 3 rows fit, then breaks between rows, and the header repeats. A table with pictures starts as soon as its first row fits, and a row is never split.

</details>

## Design tokens

Design values come from two places.

| Source | Holds |
|---|---|
| The library `rv-design-tokens` | The three papers and their colours, fonts, print sizes, margins, header and footer positions, corner radius, rules, the small marks and the name logos. |
| `assets/tokens.json` | What the package doesn't have: spacing, the page sizes and margins of a note, table rules, callout groups, Mermaid sizes and font metrics. Also the narrower side column of a lesson, until the package has it. |

`src/look.ts` joins them for each document, and adds the few lesson spacings that are shares of the type size. The result goes to the Typst theme (`src/theme.ts`) and to the Mermaid colours and sizes (`src/convert.ts`). The syntax theme for code is made there too.

The template, `assets/typst/local/mdpdf/0.1.0/lib.typ`, hard-codes no colour. A test enforces that.

Fonts are bundled in `assets/fonts/`, as static TTFs built by `scripts/build-fonts.py`. Typst runs with system fonts off.
