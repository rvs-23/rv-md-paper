# How mdpdf works

**The short answer:** `mdpdf` finds out what each piece of your note is, fetches the pictures, and writes the note again in the language of a typesetting program. That program makes the pages.

```mermaid
flowchart LR
  note[Your note] --> parse[Read it] --> prepare[Fetch what's missing] --> generate[Write it as Typst] --> compile[Set the pages] --> pdf[PDF]
  design[(Design system)] --> generate
```

The rest of this page builds that up, one problem at a time. It follows the small note from the [tutorial](tutorial.md), and all output shown is what `mdpdf` really makes. The folded parts are for when you want to know more.

**On this page:** [1. A note has no pages](#1-a-note-has-no-pages) · [2. The computer sees only letters](#2-the-computer-sees-only-letters) · [3. Some things aren't in the note](#3-some-things-arent-in-the-note) · [4. The same blue in three places](#4-the-same-blue-in-three-places) · [5. A heading is left behind](#5-a-heading-is-left-behind) · [6. Two notes want the same spot](#6-two-notes-want-the-same-spot) · [7. The table is too wide](#7-the-table-is-too-wide) · [8. Yesterday's PDF looked different](#8-yesterdays-pdf-looked-different) · [the whole machine](#the-whole-machine) · [what it can't do](#what-it-cant-do)

## 1. A note has no pages

Here is the note:

```md
# When to stop practising

After 40 minutes I play **worse**, not better.

## What I do now

I stop when I make ==three mistakes in a row==.
```

**The problem:** it says what everything is, and nothing about where it goes. How wide is a line? Where does page two start? Markdown has no word for "page", because it was made for the web, where a page can be endless.

**The fix:** give the job to a program that has been taught all of that. `mdpdf` uses [Typst](https://typst.app). Its input is also a text file. This is what `mdpdf` writes for our note, below a long list of design values:

```typst
#title-block([When to stop practising], subtitle: none, date: none)

After 40 minutes I play #strong[worse], not better\.

#sec-heading(2, num: none, keep: true, toc: [What I do now])[What I do now]

I stop when I make #marked[three mistakes in a row]\.
```

You can still read your note in it. `**worse**` became `#strong[worse]`, and the heading became a call to `sec-heading`. See it for your own note with `mdpdf note.md --typst`.

So `mdpdf` is a **translator**. It turns Markdown into Typst, and Typst makes the PDF.

<details>
<summary>What does <code>sec-heading</code> do, and where is it?</summary>

It's one of more than 40 small functions in the template, `assets/typst/local/mdpdf/0.1.0/lib.typ`. The generated file says "here is a heading". The template says how a heading looks: its size, colour and the space around it. That split means a design change never touches the translator.

</details>

## 2. The computer sees only letters

**The problem:** to a program, `**worse**` is nine characters. It could search for two stars and replace them. That goes wrong soon: stars inside code must stay stars, and a list can hold a quote that holds a bold word.

**The fix:** first work out what's inside what, and only then translate. For our note the result is:

```text
root
  heading 1
    text "When to stop practising"
  paragraph
    text "After 40 minutes I play "
    strong
      text "worse"
    text ", not better."
  heading 2
    text "What I do now"
  paragraph
    text "I stop when I make "
    highlight
      text "three mistakes in a row"
    text "."
```

It branches like a tree turned upside down, so it's called a **syntax tree**, and making it is called **parsing**. A tested library, remark, does most of it. From here on, `mdpdf` never looks at stars again. It walks the tree and writes a piece of Typst for each branch.

<details>
<summary>Where Obsidian's own syntax goes</summary>

Markdown has no `==highlight==`, callouts, tags or embeds. Obsidian added them. `mdpdf` turns them into four extra kinds of branch: highlight, callout, tag and embed. The next steps don't need to know that Obsidian exists.

- **Comments** (`%%`), block ids (`^id`) and leftover Pandoc attributes (`{#id}`) go before parsing. Code is left alone, and so is `$$` maths, where `x ^2` is a superscript. A comment that opens in a `$$` formula can't reach outside it, or it could hide the text up to the next formula.
- **Callouts** are quotes whose first line is `[!type]`. The `-` for a folded one is kept, because a fold marks a lesson's answer.
- **A link to another note** keeps only its text, because a PDF has no vault to link into. `[[#Heading]]` points inside the note, so it becomes a real link.

</details>

## 3. Some things aren't in the note

**The problem:** a note can say `![[chart.png]]`, and the picture is somewhere else in the vault. It can describe a Mermaid diagram that nobody has drawn yet.

**The fix:** one step fetches everything from outside and hangs it on the tree. It finds pictures and embedded notes, and has Mermaid diagrams drawn in Chrome.

It's a step of its own for a reason. After it, writing the Typst needs nothing but the tree. The same tree always gives the same text, which makes that step easy to test.

<details>
<summary>How a file is found, and what is never read</summary>

`mdpdf` searches in Obsidian's order: next to the note, then from the top of the vault, then by name anywhere in it.

- An embedded note is read one level deep. Its pictures print, but a note inside it doesn't open. So two notes that embed each other can't go round forever.
- Nothing a note points to outside the vault is read. Only a `--logo` or `--sign` that you type yourself can come from anywhere. Typst can't open files above the vault's top folder, and `mdpdf` checks where a symlink really leads before it opens an embedded note.

</details>

## 4. The same blue in three places

**The problem:** a link in the text, an arrow in a diagram and a bar in a chart should all have the same blue. If that blue is typed in three places, one of them gets forgotten when it changes.

**The fix:** write it down once, give it a name, and let everyone ask for it by name. Such a named value is called a **design token**.

I drew the design in a project of its own, my design system. It gives out its values as a small library, `rv-design-tokens`. For example, it says that a title is 29.7 points large. `mdpdf` installs the library like any other, and `src/look.ts` picks the values for each note from the flags. The page, the diagrams and the charts all read the same result.

<details>
<summary>What isn't in the library</summary>

A Markdown note can hold more than my design system has drawn, such as footnotes or nested callouts. `assets/tokens.json` has the values for those: the space between blocks, table rules and Mermaid sizes. A test fails if anyone writes a colour straight into the template.

</details>

<details>
<summary>Why paper and font are two flags, and a lesson has no flags for its sizes</summary>

Colour and type are separate choices. There are three papers and two sets of fonts, and every pair works.

A lesson page is different. Its column width and its large questions were drawn together, so `cornell` keeps them on every paper and in every font.

</details>

## 5. A heading is left behind

Now Typst sets the pages, and new problems start.

**The problem:** a heading lands on the last line of a page, and its text starts on the next one.

**The obvious fix doesn't work:** ask where the heading landed, and move it if it's too low. But moving it changes the page, so the answer changes too. Then it moves back. The layout can flip like that forever.

**The fix:** never ask. In front of every heading goes an invisible block, 64 points tall, which can't be split. If there's no room for it, it moves to the next page and takes the heading along. If there is room, it gives its space back, and nobody knows it was there.

This is called **keep with next**.

<details>
<summary>What else uses this trick</summary>

- Callouts, figures, short tables and the summary use it with their own height, so they stay whole.
- A block taller than a page starts where it stands and splits. Moving it would only leave a gap.
- On A5 the invisible block is 51 points tall.
- Footnotes go into it too. Typst places a footnote before it knows that its heading has to move on, and then leaves it behind. But a block that can't be split takes its footnotes along. So the footnotes of a heading, and of a short block under it, are written inside the invisible block, and the text only shows their numbers.
- A label, or a line ending in a colon, uses Typst's own "sticky" blocks, which stay on the page of whatever follows.

</details>

## 6. Two notes want the same spot

**The problem:** in a lesson, questions and terms stand beside the text. The usual way is to let them float in the margin, each next to its line. When two of them want the same height, one has to move away from the text it explains.

**The fix:** don't let them float. Cut the lesson into rows, like a table with two columns. Each section is one row. Its question and terms are in one cell, and its text is in the other. A row is as tall as its taller cell, so a long side note makes room for itself.

Here is the first row of the lesson from the tutorial:

```typst
#lesson-row(…, head: [The rule], question: [When is it time to stop?], cues: ([
#strong[Mistake] A wrong note, or a right one played late\.
],))[
After 40 minutes I play #strong[worse], not better\. …
]
```

Two side notes can't collide, because rows never overlap. The price is that a side note can't reach into the next section. In a lesson, that's what I want.

<details>
<summary>What gets a row of its own</summary>

Each `##`, each `###` and each question of the knowledge check. The [reference](reference.md#lesson-structure) has all the rules.

</details>

## 7. The table is too wide

**The problem:** how wide should each column be? Counting letters seems fair. But "Florenne" is wider in one font than in another, and the word ran into the next column.

**The fix:** measure. `mdpdf` hands over the longest words of each column, and the template measures them in the font they'll print in. Every column gets at least its longest word. The rest of the width goes to the columns that need it most. A web browser does it the same way.

That still went wrong once. In one of my notes, a column held many short points in each cell. No single line looked long, so the column stayed narrow, and the table ran for 24 pages. So `mdpdf` also tries other widths, and takes them if the table gets clearly shorter.

And if even the longest words don't fit side by side? Then it tries, in this order:

1. Smaller text, down to 6.5 points.
2. A landscape page of its own. Only in a note, because a lesson stays upright.
3. One card for each row, with the column names beside the values.

<details>
<summary>How a landscape page gets its header</summary>

The header, footer, logo and watermark are drawn on the page's background, and Typst knows only one page size for the whole document. A landscape page therefore gets its own background, with the same parts drawn for the wider page.

</details>

## 8. Yesterday's PDF looked different

**The problem:** you print the same note twice, and the two files differ. Did you change something, or did the tool?

**The fix:** the same note and flags always give the same file, byte for byte. This is called being **deterministic**. It lets a test compare a page with yesterday's, so a design change shows up only where it was meant to.

For that, `mdpdf` can't depend on anything that changes behind its back:

- **Fonts** come with it, in `assets/fonts/`. The ones on your computer are ignored.
- **The maths package** comes with it too, in `assets/typst/`. Typst never goes online.
- **The time** written in the PDF is always the same.

<details>
<summary>The two things that can still change a page</summary>

- **Another version of Typst** can break a line elsewhere. The tests run on the oldest supported version and the current one.
- **Another version of mermaid-cli or Chrome** can measure a diagram's text differently.

If `mmdc` was installed with npm, Chrome loads the bundled fonts before it measures anything. If only the `mmdc` program is found, it uses the computer's fonts, and diagrams are less exact. Random ids in a diagram, such as commit hashes, are replaced with fixed ones.

To set the time yourself, use `SOURCE_DATE_EPOCH`.

</details>

## The whole machine

| Step | In | Out | Where |
|---|---|---|---|
| **Settings** | Flags and front matter | One set of options | `src/options.ts` |
| **Read** | Markdown | A syntax tree | `src/parse/` |
| **Fetch** | The tree | The tree with pictures, embeds and diagrams | `src/prepare/` |
| **Look** | Options and design values | Sizes and colours for this note | `src/look.ts`, `src/theme.ts` |
| **Write** | The tree and the look | Typst | `src/generate/` |
| **Set** | Typst | PDF, PNG or SVG | `src/render.ts`, and the template `lib.typ` |

The settings come first, because every later step depends on the type, the paper and the font.

<details>
<summary>What happens when a formula has a mistake</summary>

Typst stops at the first formula it can't read, and there would be no PDF. So `mdpdf` finds the ones that fail, prints those as code with a warning, and builds the note again.

</details>

## What it can't do

- **One note at a time.** It doesn't take a folder.
- **No web pages.** It makes PDF, PNG and SVG.
- **No pictures from the internet.** It prints a warning instead.

<details>
<summary>The smaller limits</summary>

- **Mermaid:** flowcharts, sequence diagrams, and bar and line charts are drawn in detail. Class, gantt, pie, timeline, mindmap and git diagrams come close. A diagram that needs HTML labels prints as code.
- **Hindi and Kannada in diagrams** are drawn by Chrome, because Typst can't join these letters inside an SVG. That needs mermaid-cli installed with npm. In PNG and SVG exports they get a white box behind them. The PDF is right.
- **Scripts:** English, Hindi and Kannada, with symbols (❗ ✓ ✗ ⚠ ★) and emoji (🚩 ✅ ❌) in one ink colour. Other scripts, such as Chinese, get a warning and may print as boxes.
- **Pictures** keep their own colours. Without a width, they print at 96 pixels per inch, up to the width of the column.
- **Links to other notes** print as plain text.

</details>
