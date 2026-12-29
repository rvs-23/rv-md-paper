# rv-md-paper

I write my notes and lessons in Obsidian, and I want them to look good on paper. `mdpdf` turns a Markdown note into a PDF in my own design.

![A note, a Cornell lesson and a page of charts on brown paper](docs/pages.png)

## Use

```sh
mdpdf note.md                       # writes note.pdf beside it
mdpdf lesson.md --type cornell      # questions on the left, to test yourself
mdpdf note.md --paper-bg coffee     # brown paper
```

That's all you need to start. The [tutorial](docs/tutorial.md) prints your first two PDFs in a few minutes.

## Install

You need [Node](https://nodejs.org) 20 or later and [Typst](https://typst.app) 0.14 or later.

```sh
npm install && npm run build && npm link
```

Then `mdpdf` works in any folder. It runs the code in this one, so after a change, run `npm run build` again. For diagrams, [install mermaid-cli](docs/how-to.md#get-diagrams-drawn) too.

## Flags

A flag counts for one print. To keep it, write it at the top of the note, such as `type: cornell`. The first value is what you get without asking.

**The look**

| Flag | Values | What it changes |
|---|---|---|
| `--type` | `note`, `cornell` | A regular note, or a lesson with questions beside the text |
| `--paper-bg` | `snow`, `linen`, `coffee` | Cool white, warm white or brown paper, with matching colours |
| `--font` | `anek`, `atkinson` | The font, with its own sizes |
| `--accent` | `both`, `blue`, `espresso`, `none` | Which of the two small accent colours to use |
| `--spacing` | `normal`, `tight` | Tight fits more on a page, at the same letter size |

<details>
<summary><b>The other twelve</b></summary>

| Flag | Values | What it changes |
|---|---|---|
| `--headings` | `written`, `numbers`, `mark`, `fills` | What stands before each section |
| `--layout` | `open`, `rail` | Rail draws a heavy line above each section of a note |
| `--logo` | `mark`, `rain`, `cube`, `capitals`, `name`, `none`, or a picture | What prints top right |
| `--sign` | a picture | Your signature, after the last line of a note |
| `--author` | text | A name in the footer |
| `--cover` | no value, off without it | A cover page |
| `--toc` | no value, off without it | A list of contents |
| `--watermark` | text | Large pale text across every page |
| `--page-size` | `A4`, `A5` | The size of the paper |
| `--orientation` | `portrait`, `landscape` | Which way it stands |
| `--cue-side` | `left`, `right` | The side of a lesson's questions |
| `--lang` | `en`, `hi`, `kn` | English, Hindi or Kannada |

</details>

## Learn more

| Page | Read it to |
|---|---|
| [Your first two PDFs](docs/tutorial.md) | get started |
| [How do I…?](docs/how-to.md) | do one specific thing |
| [How it works](docs/explanation.md) | follow one small note from Markdown to PDF |
| [Reference](docs/reference.md) | look up a flag or a rule |

The colours, fonts and sizes come from my design system, through its library in `vendor/`.
