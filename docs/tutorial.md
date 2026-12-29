# Your first two PDFs

You'll print one small note, then turn it into a lesson you can test yourself with. It takes a few minutes. Install `mdpdf` first, as the [README](../README.md#install) shows.

## 1. Print a note

Save this as `stop.md`, in any folder:

```md
# When to stop practising

After 40 minutes I play **worse**, not better.

## What I do now

I stop when I make ==three mistakes in a row==.
```

Then print it:

```sh
mdpdf stop.md
```

```text
mdpdf: wrote /your/folder/stop.pdf
```

Open `stop.pdf`. It looks like the page on the left:

![The note on the left, and the lesson it becomes on the right](first-pdfs.png)

You set nothing, and it already has a title, a header, a page number and a highlight. `mdpdf` reads what each line is and gives it the right look.

<details>
<summary>It says "command not found"</summary>

You skipped `npm link`. Run it once in the `rv-md-paper` folder.

</details>

## 2. Put a question beside the text

**The problem:** a week later you want to know if you still remember this. On the note, the answer is right there, so you read it and feel clever.

**The fix:** put a question beside the text. Then you can cover the text with your hand and answer first.

Change `stop.md` to this:

```md
---
type: cornell
---
# When to stop practising

## The rule

:::margin
When is it time to stop?
:::

After 40 minutes I play **worse**, not better. I stop when I make ==three mistakes in a row==.
```

Print it again with `mdpdf stop.md`. The question now stands large on the left.

Two things did this:

- **`type: cornell`** gives the page a second column. The name comes from Cornell University, where this way of taking notes was taught.
- **`:::margin`** puts something in that column. Under a `##` heading, one that ends with a question mark is the question of that section and prints large.

The lines between `---` at the top are the note's settings, called **front matter**.

## 3. Explain a word

"Mistake" could mean many things. Add this under the first `:::margin` block:

```md
:::margin[Mistake]
A wrong note, or a right one played late.
:::
```

A word in square brackets is a term, so this one prints small, under the question.

## 4. Test yourself at the end

Add this as the last lines:

```md
1. Why not stop at the first mistake?

> [!check]- Answer
> One mistake is chance. Three in a row are tiredness.
```

The question goes in the text, and its answer beside it. Two things make that happen: the numbered list has only one question, and its answer follows in a box that is folded, which is what the `-` after `[!check]` means.

Your lesson now looks like the page on the right in the picture above.

## 5. Change how it looks

Try each of these:

```sh
mdpdf stop.md --paper-bg coffee
mdpdf stop.md --font atkinson
mdpdf stop.md --cue-side right
```

These are **flags**. A flag counts for one print. To keep a look, write it at the top of the note, without the dashes:

```yaml
type: cornell
paper-bg: coffee
```

If the two disagree, the flag wins.

## Where to go next

- **Print something bigger.** `examples/` has notes with charts, code, maths and Hindi. Try `mdpdf examples/spark-skew.md`, from the `rv-md-paper` folder.
- **Do one specific thing:** the [how-to guides](how-to.md).
- **Understand what happened:** [how it works](explanation.md) follows this same note through `mdpdf`.
