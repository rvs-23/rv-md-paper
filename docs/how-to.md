# How do I…?

Find your question in the table. Most answers are one line. The sections below say more, and the folded parts hold the exceptions.

| I want to… | Write |
|---|---|
| print a note | `mdpdf note.md` |
| [print a lesson](#print-a-lesson) | `--type cornell` |
| [change the paper, font or accent](#change-the-look) | `--paper-bg linen --font atkinson --accent blue` |
| [fit more on a page](#fit-more-on-a-page) | `--spacing tight` or `--page-size A5` |
| [number or mark the sections](#number-or-mark-the-sections) | `--headings numbers` or `--headings mark` |
| [change the header and footer](#change-the-header-and-footer) | `locator:`, `series:` and `author:` in the note |
| [add a logo](#add-a-logo) or [sign a letter](#sign-a-letter) | `--logo brand.png`, `--sign sign.svg` |
| [add a cover, contents or a watermark](#add-a-cover-contents-or-a-watermark) | `--cover --toc --watermark Draft` |
| [start a new page](#start-a-new-page) | `\newpage` |
| [print a wide table](#print-a-wide-table) | `## Heading {.landscape}` |
| [add a picture or another note](#add-a-picture-or-another-note) | `![[chart.png]]`, `![[Other note]]` |
| [refer to a figure or a heading](#refer-to-a-figure-or-a-heading) | `[@fig:skew]`, `[[#Setup]]` |
| [write Hindi or Kannada](#write-hindi-or-kannada) | `lang: hi` or `lang: kn` |
| [get diagrams drawn](#get-diagrams-drawn) | Install mermaid-cli once |
| [get pictures instead of a PDF](#get-pictures-instead-of-a-pdf) | `-o pages.png` |
| [change mdpdf itself](#change-mdpdf-itself) | |

**A flag counts for one print.** To keep a setting, write it at the top of the note, without the dashes:

```yaml
---
type: cornell
paper-bg: linen
---
```

A flag wins over the note. The [reference](reference.md) lists every flag and value.

## Print a lesson

```sh
mdpdf lesson.md --type cornell
```

The questions stand in a column on the left. `--cue-side right` puts it on the right. A question is a margin note that ends with a question mark:

```md
## Every object needs a key

:::margin
How do you tell two Neos apart?
:::

:::margin[Primary key]
Unique for every object, and the same after every build.
:::

Two students are called Neo.
```

The [tutorial](tutorial.md) builds a lesson step by step.

<details>
<summary>What happens without a question</summary>

The section shows its heading in the large place. If a note has nothing at all for the left column, it prints as a normal note.

A section has one question: its first margin note that is a single paragraph, has no `[Term]` and ends with a question mark. The section needs a `##` or `###` heading.

</details>

## Change the look

```sh
mdpdf note.md --paper-bg linen     # snow (cool white), linen (warm white), coffee (brown)
mdpdf note.md --font atkinson      # anek, atkinson
mdpdf note.md --accent espresso    # both, blue, espresso, none
```

- **Paper** changes every colour, not only the background.
- **Font** also brings its own sizes and small mark in the header.
- **Accent:** blue is for what to notice, such as a highlight, a link or the longest bar. Espresso is for the title, the numbers and keywords in code.

## Fit more on a page

```sh
mdpdf note.md --spacing tight      # smaller gaps, same letters
mdpdf note.md --page-size A5       # half the paper, letters at 90%
```

## Number or mark the sections

```sh
mdpdf note.md --headings numbers   # 1, 2, 3
mdpdf note.md --headings mark      # the small mark
mdpdf note.md --headings fills     # the mark fills up as the note goes on
```

For a heavy line above each section of a note, add `--layout rail`.

<details>
<summary>If a heading already has a number</summary>

`## 3. Name` keeps its 3 with `numbers`. With `mark` and `fills`, the mark takes its place.

</details>

## Change the header and footer

At the top of the note:

```yaml
locator: Lesson 05              # top left
series: Developer Foundations   # bottom left
author: Neo                     # bottom right, before the page number
```

<details>
<summary>What prints if you write nothing</summary>

Top left is the folder the note is in, and bottom left is the name of the vault. Outside a vault, the bottom left stays empty.

Several authors can be a list: `author: [Neo, Mia]`. For one print, `--author "Neo"` works too.

</details>

## Add a logo

```sh
mdpdf note.md --logo ~/Downloads/brand.png
mdpdf note.md --logo none
```

It prints top right on every page. PNG, JPEG, GIF, WebP and SVG work. There are [built-in ones](reference.md#contents-cover-watermark-logo-and-signature) too, such as `capitals`.

A white logo made for a dark website disappears on paper, so take the dark version.

## Sign a letter

```sh
mdpdf letter.md --sign ~/Documents/signature.svg
```

The picture prints after the last line. Keep it out of any folder you share. Outside the vault it works only as a flag, because a note can't reach files out there.

## Add a cover, contents or a watermark

```sh
mdpdf note.md --cover --toc --watermark Draft
```

The watermark can be any text. In the note itself, write `cover: true`, `toc: true` and `watermark: Draft`.

## Start a new page

Write `\newpage` with an empty line above and below it, or mark the heading that should start the page:

```md
## Checklist {.pagebreak}
```

## Print a wide table

Do nothing first: in a note, a table that's too wide moves to a landscape page by itself. In a lesson it gets smaller letters, or prints as cards. To choose landscape yourself, mark the section:

```md
## Leaderboard {.landscape}
```

The next section is upright again. To turn the whole note, use `--orientation landscape`.

<details>
<summary>If it isn't a whole section, or the table still doesn't fit</summary>

Put anything between `:::landscape` and `:::` to turn just that part.

A table that doesn't fit on a landscape page either prints as cards, one for each row.

</details>

## Add a picture or another note

```md
![Rows per partition](skew.png)
![[chart.png|300]]
![[Spark shuffle basics]]
![[Spark shuffle basics#Partitions]]
```

The text in the first one is the caption. `|300` is the width in pixels. The last one adds only that section of the other note.

<details>
<summary>Where mdpdf looks, and what it skips</summary>

It looks next to your note, then from the top of the vault, then by name anywhere in the vault. Outside a vault, it looks only two folders deep below the note. It doesn't follow linked folders, and never leaves the vault.

A broken or unknown picture file and a picture from the internet are skipped with a warning. Pictures inside an embedded note print, but a note inside it doesn't open.

</details>

## Refer to a figure or a heading

Give the figure or formula a name, then use it anywhere:

```md
The skew is plain in [@fig:skew], and [@eq:ratio] measures it.

![Rows per partition](skew.png){#fig:skew}

$$S = \frac{\max n_i}{\bar n}$$ {#eq:ratio}
```

It prints "Fig. 1" and "(1)", and the numbers follow when you move things around.

To jump to a heading, write `[[#Setup]]` or `[the setup](#setup)`.

## Write Hindi or Kannada

```yaml
lang: hi    # or kn
```

The letters always print. `lang` adds what the script needs: more space between lines, bold instead of slanted words, and callout labels in the language. If a note mixes both, choose the main one. An example is `examples/essay-scripts.md`.

## Get diagrams drawn

A Mermaid diagram is drawn by mermaid-cli in a hidden Chrome. Install both once, with Node 22.13 or later:

```sh
npm install -g @mermaid-js/mermaid-cli@12 puppeteer@25
puppeteer browsers install chrome-headless-shell
```

Then try it, from the `rv-md-paper` folder:

```sh
mdpdf tests/fixtures/mermaid-all.md -o /tmp/mermaid.pdf
```

Without them, the diagram prints as code, with a warning. If you prefer the code, add `--no-mermaid`.

<details>
<summary>If it doesn't find them</summary>

- With an older Node, install mermaid-cli 11. It works too.
- With Google Chrome on a Mac, you can skip the second command.
- `export MDPDF_MMDC=/path/to/mmdc` if `mmdc` is somewhere unusual.
- `export PUPPETEER_EXECUTABLE_PATH=/path/to/chrome` if Chrome is.

</details>

## Get pictures instead of a PDF

```sh
mdpdf note.md -o pages.png    # pages-1.png, pages-2.png, …
mdpdf note.md -o pages.svg
```

If an earlier export had more pages, the extra files stay, and a warning names them.

## Change mdpdf itself

Everything here runs in the `rv-md-paper` folder. After a change to the code, `npm run build` brings it to the `mdpdf` command.

### See what mdpdf hands to Typst

```sh
mdpdf note.md --typst    # writes note.typ
```

[How it works](explanation.md) explains what's in it.

### Look at 20 sample PDFs

```sh
npm run samples
```

They land in `samples/`: notes and lessons on every paper, with every kind of content. Look through them after a change to the design.

### Update the pictures in the docs

```sh
npm run pictures
```

It prints the pictures of the README and the tutorial again, with the code as it is now. Run it in every pull request that changes how a page looks. If nothing changed, the files stay the same. The pictures show diagrams, so it needs mermaid-cli.

### Run the tests

```sh
npm test               # everything except diagrams
npm run test:browser   # the diagrams, with Chrome
```

GitHub runs both on every pull request, and `main` takes a change only when all three checks pass.

<details>
<summary>The three checks, and what they need</summary>

| Check | Runs |
|---|---|
| `Typst 0.14.2`, `Typst 0.15.1` | The type check and `npm test`, on the oldest supported Typst and the current one |
| `Diagrams` | `npm run test:browser`, with fixed versions of mermaid-cli, Puppeteer and Chrome |

- The rule on `main` knows the checks by name. If you change a Typst version in `.github/workflows/test.yml`, change the name in the rule too, or nothing can be merged.
- The tests need Node 22.12 or later, and Typst. Without Poppler, some layout tests skip themselves. Without `mmdc`, the diagram tests do.
- The diagram tests are written for mermaid-cli 12.2.0 with chrome-headless-shell.
- `MDPDF_TYPST=/path/to/typst npm test` runs them on another Typst.
- `npm run typecheck` checks only the types.

</details>

### Update design tokens

Colours, font names and print sizes come from my design system, as a packed file in `vendor/`. To bring in a new version, replace that file, then:

```sh
npm install ./vendor/rv-design-tokens-<version>.tgz
npm test
```

The values that only `mdpdf` needs, such as the space between blocks, are in `assets/tokens.json`.

### Update the maths package

It's a copy in `assets/typst/preview/mitex/<version>`, so Typst never has to download it.

<details>
<summary>The steps</summary>

1. Put the folder of the new version there, in place of the old one.
2. Change the version in `lib.typ`, `src/render.ts` and `src/generate/latex.ts`.
3. Run `npm test` on both Typst versions. A new version can use symbols that the older Typst doesn't have.

</details>
