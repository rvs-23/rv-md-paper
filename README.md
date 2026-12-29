# rv-md-paper

I write my notes and lessons in Obsidian, and I want them to look good on paper. `mdpdf` turns a Markdown note into a PDF in my own design system, with Typst doing the typesetting.

![A note, a Cornell lesson and a page of charts on brown paper](docs/pages.png)

Two types of page:

- **note**: a regular Obsidian note, in one column. This is the default.
- **cornell**: a lesson. Each section's question stands large beside its text, with terms under it.

## Flags

The first value is the default. Every flag also works in front matter, such as `type: cornell`.

| Flag | Values | What it does |
|---|---|---|
| `--type` | `note`, `cornell` | A regular note, or a lesson with questions beside the text. |
| `--paper-bg` | `snow`, `linen`, `coffee` | The paper, and with it every colour: cool white, warm white or brown. |
| `--accent` | `both`, `blue`, `espresso`, `none` | Which of the two accent colours to use. |
| `--font` | `anek`, `atkinson` | Anek Latin or Atkinson Hyperlegible, with their sizes and margins. |
| `--spacing` | `normal`, `tight` | Tight has smaller gaps and closer lines, at the same text size. |
| `--headings` | `written`, `numbers`, `mark`, `fills` | What stands before each `##`: your number, a counted one, or a small mark. |
| `--logo` | `mark`, `rain`, `cube`, `capitals`, `name`, `none`, a picture | What prints top right. |
| `--layout` | `open`, `rail` | Rail draws a heavy line above each `##` of a note. |
| `--sign` | a picture | Your signature, after the last line of a note. |
| `--page-size` | `A4`, `A5` | The paper size. |
| `--orientation` | `portrait`, `landscape` | Which way the page stands. |
| `--cue-side` | `left`, `right` | The side of a lesson's questions. |
| `--lang` | `en`, `hi`, `kn` | Script settings. |
| `--author` | text | A name in the footer. |
| `--toc` | switch | A contents list. |
| `--cover` | switch | A cover page. |
| `--watermark` | text | Large light text across every page. |

The colours, sizes and marks come from my design system. Its library, `rv-design-tokens`, is packed in `vendor/`, and `npm install` installs it from there. The fonts are in `assets/fonts/`.

Also: landscape pages for wide tables, page breaks, cross-references to figures and equations, and symbols and emoji (in one ink colour). See the [how-to guides](docs/how-to.md).

## Install

You need:

- Node 20 or later (22.12 or later to run the tests)
- Typst 0.14 or later, on your PATH
- Optional, for diagrams: mermaid-cli 11 or 12 (`mmdc`) and Chrome

```sh
npm install && npm run build
node bin/mdpdf.js --help
```

To use `mdpdf` as a command from any folder:

```sh
npm link
```

It runs the code in this folder, so after a change run `npm run build`. To install a separate copy instead:

```sh
npm pack --pack-destination /tmp && npm install -g /tmp/rv-md-paper-0.1.0.tgz
```

Run that again after changing the code.

## Use

```sh
mdpdf note.md                                  # writes note.pdf beside note.md
mdpdf lesson.md --type cornell --cue-side right
mdpdf note.md --paper-bg linen --font atkinson
mdpdf note.md --headings mark --layout rail --sign ~/sign.svg
mdpdf note.md --page-size A5 -o note-a5.pdf
mdpdf plan.md --logo brand.png --toc --watermark Draft
```

## Docs

- [Tutorial](docs/tutorial.md): render a note, then a lesson.
- [How-to guides](docs/how-to.md): paper, accent, font, headings, signature, print sizes, diagrams, embeds, export.
- [Reference](docs/reference.md): flags, front matter, Markdown support, layout rules.
- [Explanation](docs/explanation.md): how the pipeline works and why.
