// mdpdf template. A generated document calls `make(theme)` and destructures the
// returned functions; every value comes from the theme, which src/theme.ts
// makes from assets/tokens.json and rv-design-tokens. Nothing here hard-codes a
// colour or size.
//
// Two page styles share these functions: a note (one column) and a Cornell lesson
// (the question and its terms beside a column of headings and text).
#import "@preview/mitex:0.2.8": mimath, mi

/// Builds the template from a theme and the page chrome.
///
/// Args:
///   th: The resolved theme dictionary (see src/theme.ts).
///   chrome: What every page prints around the text: locator, series, author,
///     watermark, logo (its bytes), logo-format and, for the package's own,
///     logo-kind; sign and sign-format, the picture after a note's last line; and cover,
///     true when page 1 is a cover, so numbering starts at 1 on the page after it.
#let make(th, chrome: (:)) = {
  let c = th.c
  let t = th.t
  let s = th.s
  let k = th.comp
  let L = th.lesson
  let lesson = th.type != "note"
  let cue-left = th.cueSide == "left"
  let asc = th.f.ascender
  let desc = th.f.descender
  let body = t.body
  let form = th.form
  let foot = th.page.bottom
  let head-role = t.tableHead

  // Line box is the font's ascender + descender; the rest of the pitch is leading.
  let lead(r) = r.leading - (asc + desc) * r.size
  let hl(r) = lead(r) / 2
  // A CSS-style gap between two line boxes: the margin plus both half-leadings.
  let gap(m, a: body, b: body) = m + hl(a) + hl(b)

  // A colour as it prints here: on the dark callout everything is light.
  // Needs context.
  let ink(col) = if text.fill == c.onDanger { c.onDanger } else { col }
  let tinted(col, it) = context text(fill: ink(col), it)

  let style(r, it) = tinted(r.fill, text(
    font: th.f.at(r.font),
    size: r.size,
    weight: r.weight,
    tracking: r.tracking,
    style: if r.italic { "italic" } else { "normal" },
    it,
  ))
  // Block-level text in a role, with the role's own leading.
  let para(r, it) = {
    set par(leading: lead(r), spacing: gap(s.paragraph, a: r, b: r))
    style(r, it)
  }
  // Text as CSS boxes it, half the leading above and below, so two columns of
  // different sizes start on one line.
  let css(r, it) = block(above: 0pt, below: 0pt, width: 100%, pad(y: hl(r), para(r, it)))
  // The space around a table, code, a quote and the like. A lesson has the design's:
  // the gap, and the half-leading of the text beside it.
  let around(otherwise) = if lesson { s.block + hl(body) } else { otherwise }
  // Parts stacked with exact gaps: `(gap, content)` pairs (or bare content for no
  // gap). Paragraph spacing collapses to the larger of two neighbours, so a gap
  // smaller than a paragraph's needs its own row. Grid rows still break across pages.
  let vstack(..parts) = grid(columns: (100%,), ..parts.pos().filter(p => p != none).map(p => {
    if type(p) == array { block(inset: (top: p.at(0)), above: 0pt, below: 0pt, width: 100%, p.at(1)) } else { p }
  }))
  // Sets the first line's top edge as if it were body text (or text of `size`), so a
  // marker or cue in another size shares its first baseline when both are top-aligned.
  let on-body-line(r, it, size: body.size) = {
    set text(top-edge: asc * size, bottom-edge: -desc * r.size)
    set par(leading: r.leading - asc * size - desc * r.size)
    it
  }
  // A fixed-width inline label sitting on the text baseline (an inline box rests
  // on its bottom edge, so the bottom edge must be the baseline).
  let ibox(w, it) = box(width: w, text(bottom-edge: "baseline", it))
  let pad3(n) = if n < 10 { "00" + str(n) } else if n < 100 { "0" + str(n) } else { str(n) }

  // Keep what follows together: an invisible unbreakable block of height `h` moves
  // to the next page when it doesn't fit, then steps back. Layout-only, so it
  // always converges (a position query plus pagebreak oscillates). `above` is the
  // spacing the kept element wants; the element itself then sets above: 0pt.
  // `notes`: the element's footnotes, defined here and hidden, while its text only
  // refers to them. Typst moves an unbreakable block together with its footnotes; those
  // of a row that moves on by itself would stay on the page before. Holding them, the
  // block counts as text, so it sticks to what follows, or a heading above would let go.
  let need(h, above: 0pt, notes: none) = {
    block(height: h, width: 100%, breakable: false, above: above, below: 0pt, sticky: notes != none, if notes != none { hide(notes) })
    v(-h)
  }

  // Code backgrounds come from the surrounding block: a stack, so a nested callout
  // restores its parent's colour when it ends.
  let code-fill = state("mdpdf-code-fill", (c.p7,))
  let push-fill(f) = code-fill.update(a => a + (f,))
  let pop-fill() = code-fill.update(a => a.slice(0, -1))

  // True on the pages of a `:::landscape` / `:::portrait` run, whose sides are the
  // document's swapped. Page limits read it, so they follow the page they are on.
  let flipped = state("mdpdf-flipped", false)
  // True inside a `{.landscape}`/`{.portrait}` section: its orientation was chosen.
  let oriented = state("mdpdf-oriented", false)
  let page-h() = if flipped.get() { th.page.width } else { th.page.height }
  let text-w() = if flipped.get() { th.page.height - 2 * th.page.side } else { th.page.textWidth }
  let body-w() = if not flipped.get() { th.page.bodyWidth } else if lesson { text-w() - th.lesson.cue - th.lesson.gutter } else { text-w() }
  let page-body-now() = page-h() - th.page.top - foot - 1pt
  // Keep a block whole: reserve its measured height so it moves to the next page
  // instead of splitting. `width`: auto measures at the body column; "text" at the
  // full text width.
  let keep-whole(above: 0pt, width: auto, notes: none, it) = context {
    let w = if width == "text" { text-w() } else if width == auto { body-w() } else { width }
    let page-body = page-body-now()
    let h = measure(block(width: w, it)).height
    // A block taller than a page splits wherever it starts: moving it first would
    // only leave a gap, since it can't fit on the next page either.
    if h <= page-body { need(h, above: above, notes: notes) } else { v(above, weak: true); place(hide(notes)) }
    it
  }

  // Layout tests compile with `--input mdpdf-debug=1` and query these positions.
  let debug = sys.inputs.at("mdpdf-debug", default: none) != none
  let mark(kind, id: none) = if debug {
    context [#metadata((kind: kind, id: id, page: here().page(), y: here().position().y / 1pt))<mdpdf-pos>]
  }

  // Row and cue-end markers let the running head see whether a cue runs on.
  let row-mark(id) = [#metadata((mdpdf: "row", id: id))]
  let cue-end(id) = [#metadata((mdpdf: "cue-end", id: id))]
  // The section name the running head shows, without the heading's footnotes.
  let run-mark(body) = [#metadata((mdpdf: "run", body: body))]

  // The section name, in the cue column, on a page that continues a section. It
  // stays off when a row starts at the top, or when the previous row's cue runs on
  // onto this page (that cue already fills the spot).
  let running-head(pw) = context {
    let pg = here().page()
    if not lesson or pg == 1 { return }
    let marks = query(metadata).filter(m => type(m.value) == dictionary and "mdpdf" in m.value)
    let rows = marks.filter(m => m.value.mdpdf == "row")
    if rows.any(m => m.location().page() == pg and m.location().position().y < th.page.top + L.runHeadZone) { return }
    let before = rows.filter(m => m.location().page() < pg)
    if before.len() == 0 { return }
    let last = before.last().value.id
    let ends = marks.filter(m => m.value.mdpdf == "cue-end" and m.value.id == last)
    if ends.len() > 0 and ends.first().location().page() >= pg { return }
    let prev = marks.filter(m => m.value.mdpdf == "run" and m.location().page() < pg)
    if prev.len() == 0 { return }
    let x = if cue-left { th.page.side } else { pw - th.page.side - L.cue }
    let dy = th.page.top + asc * (body.size - t.runHead.size)
    place(top + left, dx: x, dy: dy, box(width: L.cue, align(if cue-left { right } else { left }, style(t.runHead, prev.last().value.body))))
  }

  // A link is coloured, except on a dark fill, where it keeps the text's colour.
  let linked(it) = context {
    let dark = text.fill == c.onDanger
    let line = if dark { c.onDanger } else { c.underline }
    let under = underline(stroke: k.linkUnderline + line, offset: k.linkOffset, evade: true, it)
    if dark { under } else { text(fill: c.link, under) }
  }

  // Large light text across the page, under everything else.
  let watermark-layer(text-of) = if text-of != none {
    place(center + horizon, rotate(k.watermarkAngle, reflow: false,
      text(font: th.f.text, size: k.watermarkSize, fill: k.watermarkFill, tracking: 0.04em, text-of)))
  }

  // The page number a reader sees: a cover takes no number.
  let folio-of(loc) = counter(page).at(loc).first() - if chrome.at("cover", default: false) { 1 } else { 0 }

  // Header, footer, logo and watermark for a page `pw` wide. A page in the other
  // orientation passes its own width, so its footer spans that page.
  let page-chrome(pw) = context {
    let locator = chrome.at("locator", default: none)
    let series = chrome.at("series", default: none)
    let author = chrome.at("author", default: none)
    let logo = chrome.at("logo", default: none)
    watermark-layer(chrome.at("watermark", default: none))
    if locator != none {
      place(top + left, dx: th.page.side, dy: th.page.headerTop, style(t.header, locator))
    }
    // The logo sits top right, centred on the header line.
    if logo != none {
      let high = (mark: form.markHeight, name: form.nameHeight).at(chrome.at("logo-kind", default: ""), default: k.logoHeight)
      let dy = th.page.headerTop + t.header.size * 0.6 - high / 2
      place(top + right, dx: -th.page.side, dy: dy, image(logo, format: chrome.logo-format, height: high))
    }
    let n = folio-of(here())
    place(bottom + left, dx: th.page.side, dy: -th.page.footerBottom, box(width: pw - 2 * th.page.side, {
      if series != none { style(t.footerSeries, series) }
      h(1fr)
      if author != none { style(t.footerAuthor, author); h(th.page.footerGap) }
      style(t.folio, pad3(n))
    }))
    running-head(pw)
  }

  let mdpdf(doc) = {
    set page(
      width: th.page.width,
      height: th.page.height,
      fill: c.paper,
      margin: (top: th.page.top, bottom: foot, x: th.page.side),
      background: page-chrome(th.page.width),
    )
    set text(
      font: th.f.text,
      size: body.size,
      fill: c.k0,
      lang: th.lang,
      hyphenate: false,
      // Fixed, not "ascender" and "descender": those come from each letter's own font,
      // and Hindi, Kannada and symbol fonts are taller, so their lines stood apart.
      top-edge: asc * 1em,
      bottom-edge: -desc * 1em,
      number-type: "lining",
    )
    set par(leading: lead(body), spacing: gap(s.paragraph), justify: false, linebreaks: "optimized")
    set block(spacing: gap(s.paragraph))
    set strong(delta: th.strongWeight - 400)
    show emph: it => if th.emphasisWeight != none { text(weight: th.emphasisWeight, it.body) } else { text(style: "italic", it.body) }
    // Not a size change: it shapes each Devanagari word on its own, so the spaces
    // between words stay as wide as the text face's.
    show regex("[\u{0900}-\u{097F}]+"): set text(size: 1em)
    set math.equation(numbering: n => style(t.eqNumber, [(#n)]), number-align: right + horizon)
    show math.equation.where(block: true): set text(size: t.mathDisplay.size)
    show math.equation.where(block: false): set text(size: k.inlineMathScale)
    set footnote(numbering: "1")
    set footnote.entry(
      separator: if lesson { [] } else { line(length: 100%, stroke: k.footnoteRule + c.p21) },
      clearance: k.footnoteClearance,
      gap: gap(k.footnoteApart, a: t.footnote, b: t.footnote),
      indent: 0pt,
    )
    // The number column grows for two- and three-digit notes.
    show footnote.entry: it => context {
      let n = str(counter(footnote).at(it.note.location()).first())
      let w = calc.max(k.footnoteNumberColumn, measure(style(t.footnote, n)).width + k.footnoteNumberGap)
      // A grid, not a hanging paragraph: a footnote may hold lists and code.
      set par(leading: lead(t.footnote), spacing: gap(0pt, a: t.footnote, b: t.footnote))
      let entry = style(t.footnote, grid(columns: (w, 1fr), super(n), it.note.body))
      // A lesson starts its footnotes at the text column.
      if not lesson { entry } else if cue-left { pad(left: L.cue + L.gutter, entry) } else { pad(right: L.cue + L.gutter, entry) }
    }

    // Headings: a note sets them in its column, a lesson above the text of their row.
    show heading: it => {
      let r = (t.h2, t.h2, t.h2, t.h3, t.h4, t.h5, t.h6).at(calc.min(it.level, 6))
      if lesson and it.level <= 3 { return css(if it.level == 2 { t.h2Cue } else { t.h3 }, it.body) }
      let sp = (s.h2, s.h2, s.h2, s.h3, s.h4, s.h5, s.h6).at(calc.min(it.level, 6))
      block(above: 0pt, below: gap(sp.at(1), a: r), sticky: true, para(r, it.body))
    }
    doc
    // The signature follows the last line, no wider than the text.
    let sign = chrome.at("sign", default: none)
    if sign != none {
      block(above: 2.4 * body.leading, below: 0pt, breakable: false, layout(sz => {
        let drawn = image.with(sign, format: chrome.sign-format)
        if measure(drawn(height: form.signHeight)).width > sz.width { drawn(width: sz.width) } else { drawn(height: form.signHeight) }
      }))
    }
  }

  // `beside`: a lesson puts the date left of the title.
  let title-block(title, subtitle: none, date: none, beside: true) = {
    if lesson and beside {
      let cells(a, b) = if cue-left { (a, b) } else { (b, a) }
      return block(below: form.titleBelow, width: 100%, grid(
        columns: cells(L.cue, 1fr),
        column-gutter: L.gutter,
        row-gutter: s.subtitleAbove,
        ..cells(
          if date != none { grid.cell(align: bottom + if cue-left { right } else { left }, pad(bottom: form.datePad, css(t.date, date))) },
          css(t.title, title),
        ),
        ..if subtitle != none { cells([], css(t.subtitle, subtitle)) },
      ))
    }
    let last = if date != none { t.date } else if subtitle != none { t.subtitle } else { t.title }
    block(below: gap(form.titleBelow, a: last), width: 100%, vstack(
      para(t.title, title),
      if subtitle != none { (gap(s.subtitleAbove, a: t.title, b: t.subtitle), para(t.subtitle, subtitle)) },
      if date != none { (gap(s.dateAbove, a: if subtitle != none { t.subtitle } else { t.title }, b: t.date), para(t.date, date)) },
    ))
  }

  // The small mark beside a section's heading: whole, or with only as many pieces
  // in colour as the note has come.
  let part-mark() = {
    counter("mdpdf-part").step()
    context {
      let part = counter("mdpdf-part")
      let whole = form.marks.len() - 1
      let lit = if th.headings == "mark" { whole } else { calc.ceil(whole * part.get().first() / calc.max(part.final().first(), 1)) }
      box(height: 0.86em, baseline: 0.09em, image(bytes(form.marks.at(lit)), format: "svg", height: 100%))
    }
  }
  let heading-marks = "marks" in form

  // `rule`: a `---` written just before the heading. It travels with the heading
  // and is dropped when the heading starts a page, where it would separate nothing.
  // `notes`: the footnotes of the heading and of `first`, the short block after it,
  // which then moves to the next page with the heading.
  let sec-heading(level, num: none, keep: true, rule: false, toc: auto, notes: none, first: none, it) = {
    let r = (t.h2, t.h2, t.h2, t.h3, t.h4, t.h5, t.h6).at(calc.min(level, 6))
    let sp = (s.h2, s.h2, s.h2, s.h3, s.h4, s.h5, s.h6).at(calc.min(level, 6))
    let above = gap(sp.at(0), b: r)
    // With the rail every section of a note hangs from a heavy line, which also
    // does the work of a `---` before it.
    let section = level == 2 and keep
    let railed = th.rail and section and not lesson
    let hold(above, extra: 0pt) = if first == none { need(k.keepWithNext + extra, above: above, notes: notes) } else {
      context {
        let whole = measure(block(width: body-w(), { heading(level: level, it); first })).height + if railed { form.railBelow + hl(r) } else { 0pt }
        need(calc.min(calc.max(whole, k.keepWithNext) + extra, page-body-now()), above: above, notes: notes)
      }
    }
    if rule and not railed {
      let after = calc.max(gap(s.hrAround), above)
      if keep { hold(gap(s.hrAround), extra: s.hrStroke + after) } else { v(gap(s.hrAround), weak: true) }
      // The check reads only this point's own position, which the rule can't move.
      context if here().position().y > th.page.top + 1pt {
        block(above: 0pt, below: 0pt, width: 100%, align(center, line(length: s.hrWidth, stroke: s.hrStroke + c.k4)))
        v(after)
      }
    } else if keep { hold(above) } else { v(above, weak: true) }
    if railed {
      block(above: 0pt, below: form.railBelow + hl(r), sticky: true, line(length: 100%, stroke: form.heavyRule + c.k0))
    }
    mark("heading")
    // What hangs left of a section: the small mark, or its number.
    let hung(it) = box(width: 0pt, move(dx: -form.hang, box(width: form.hang, it)))
    let b = if section and heading-marks {
      hung(part-mark()) + it
    } else if num == none {
      it
    } else if level == 2 {
      hung(style(t.h2Numeral, num)) + it
    } else {
      ibox(s.numeralColumn, style(t.h3Numeral, num)) + it
    }
    // A heading inside a callout, list or embed stays out of the contents.
    // `toc`: the heading without footnotes or link notes, for the contents list.
    heading(level: level, outlined: keep, supplement: toc, b)
    first
  }

  // Content under a numbered `### 4. Step` hangs at the numeral column.
  let step-body(it) = block(inset: (left: s.numeralColumn), breakable: true, above: 0pt, below: 0pt, width: 100%, it)

  // A list numeral, scaled to the text beside it (smaller in a footnote or cue).
  let marker(r, it) = context {
    let f = text.size / body.size
    let r = (..r, size: r.size * f, leading: r.leading * f)
    on-body-line(r, style(r, it), size: text.size)
  }
  // A word wider than `w` breaks after its separators; a part between them that is
  // still too wide breaks anywhere. Typst alone would run it out of a narrow cue.
  let break-long(w, it) = {
    show regex("\\S{12,}"): m => context if measure(m).width <= w { m } else {
      let parts = m.text.replace(regex("[_./:-]"), x => x.text + "\u{200B}").split("\u{200B}")
      parts.map(p => if measure(p).width > w { p.clusters().join("\u{200B}") } else { p }).join("\u{200B}")
    }
    it
  }
  // A long word in running text. Lists and callouts are a little narrower than the
  // column, and nothing here can tell by how much.
  let long-word(w) = context break-long(0.75 * body-w(), w)

  // `items` are (marker, text) pairs. A left cue is set flush right: there the list
  // is only as wide as its longest line, so it reaches the edge without leaving its
  // markers behind on the other side of the column.
  let list-block(column, items, apart, cue: false) = block(above: gap(s.listAbove), below: gap(s.paragraph), if cue and cue-left {
    set align(left)
    break-long(L.cue - column, grid(columns: (column, auto), row-gutter: gap(apart), ..items.flatten()))
  } else {
    stack(spacing: gap(apart), ..items.map(it => grid(columns: (column, 1fr), ..it)))
  })

  let bullet-list(cue: false, items) = list-block(s.bulletColumn, cue: cue, items.map(it => (
    tinted(c.k3, text(top-edge: asc * 1em, th.glyphs.bullet)),
    it,
  )), s.listItem)

  let num-list(depth: 0, start: 1, cue: false, items) = list-block(s.numeralColumn, cue: cue, items.enumerate().map(((i, it)) => (
    marker(t.listNumeral, if depth == 0 { str(start + i) } else { numbering("a", start + i) }),
    it,
  )), s.listItem)

  let task-list(cue: false, items) = list-block(k.taskBox + k.taskGap, cue: cue, items.map(it => {
    let sq(line, tick) = if it.done == true {
      let p = k.taskTickPath.map(((x, y)) => (x * k.taskBox, y * k.taskBox))
      box(width: k.taskBox, height: k.taskBox, fill: line, place(curve(
        stroke: (paint: tick, thickness: k.taskTick, cap: "butt", join: "miter"),
        curve.move(p.at(0)),
        ..p.slice(1).map(curve.line),
      )))
    } else if it.done == false {
      box(width: k.taskBox, height: k.taskBox, stroke: k.taskStroke + line)
    }
    // A plain item in a task list keeps its bullet.
    let mark = if it.done == none {
      tinted(c.k3, text(top-edge: asc * body.size, th.glyphs.bullet))
    } else {
      // Centred on the capitals of the line beside it.
      context {
        let cap = measure(text(top-edge: "cap-height", bottom-edge: "baseline", "H")).height
        pad(top: asc * text.size - (cap + k.taskBox) / 2, sq(ink(c.k0), if ink(c.k0) == c.k0 { c.paper } else { c.danger }))
      }
    }
    (mark, if it.done == true { tinted(c.k3, it.body) } else { it.body })
  }), k.taskApart)

  // Captions, cues, answers and the summary set inline code without a background.
  let icode(src) = context {
    let f = code-fill.get().last()
    let mono = text.with(font: th.f.mono, size: k.inlineCodeScale)
    let t = mono(src)
    if f == none { t } else if src.contains(regex("[\u{0900}-\u{097F}\u{0C80}-\u{0CFF}]")) {
      // In a highlight each font paints its own piece, over the vowel sign of the letter
      // before it. A box paints once, but can't break, so each word gets one, with the
      // space after it. They overlap a little, or a hairline would show between them.
      let words = src.matches(regex("\\S*\\s*")).map(m => m.text).filter(w => w != "")
      for (i, w) in words.enumerate() {
        let last = i == words.len() - 1
        box(
          fill: f,
          outset: (left: if i == 0 { k.inlineCodePadX } else { 0.3pt }, right: if last { k.inlineCodePadX } else { 0pt }, bottom: desc * 1em),
          mono(bottom-edge: "baseline", w.replace(" ", sym.space.nobreak)),
        )
      }
    } else { highlight(fill: f, extent: k.inlineCodePadX, top-edge: "ascender", bottom-edge: "descender", t) }
  }
  let imath(src) = mi(src)
  let marked(it) = highlight(fill: c.mark, extent: k.markPadX, top-edge: "ascender", bottom-edge: "descender", text(fill: c.k0, it))
  let struck(it) = tinted(c.k3, strike(it))
  let tag(name) = tinted(c.accText, text(font: th.f.mono, size: k.inlineCodeScale, "#" + name))
  // Typst stops the build on a URL past 8000 bytes; such a one prints without its link.
  let web(url, it) = if url == none or url.len() > 8000 { it } else { link(url, it) }
  let url-text(url, it) = web(url, text(font: th.f.mono, size: k.inlineCodeScale, it))
  let url-note(url) = text(font: th.f.mono, size: k.footnoteUrlSize, url.replace(regex("^(https?://|mailto:)"), "").replace(regex("/$"), ""))
  // `key`: the label of a note defined earlier, which holds the address.
  let link-note(url, key: none, it) = {
    web(url, linked(it))
    footnote(if key == none { url-note(url) } else { label(key) })
  }
  // The first reference to a footnote carries a label; later ones point back at it.
  let note(key, it) = [#footnote(it)#label(key)]
  let note-again(key) = footnote(label(key))
  // `[@id]` resolves to the text the target carries: "Fig. 2" or "(3)". A missing id
  // prints as written.
  // An equation's number comes from Typst's own equation counter at the target, so a
  // reference always matches the printed label, whatever order the layout places them in.
  let ref-target(id, kind, n) = [#metadata((mdpdf: "ref", kind: kind, text: [#th.labels.figure #n]))#label(id)]
  let xref(id) = context {
    let q = query(label(id)).filter(e => e.func() == metadata)
    if q.len() == 0 { return "[@" + id + "]" }
    let m = q.first()
    if m.value.kind == "eq" { [(#(counter(math.equation).at(m.location()).first() + 1))] } else { m.value.text }
  }
  // Content in the other orientation gets its own pages; the next page returns.
  let orient(name, it) = {
    let flip = name != th.orientation
    page(flipped: flip, background: page-chrome(if flip { th.page.height } else { th.page.width }), {
      flipped.update(flip)
      oriented.update(true)
      it
      oriented.update(false)
      flipped.update(false)
    })
  }
  let kbd(it) = box(stroke: k.kbdStroke + c.k4, radius: k.kbdRadius, inset: (x: 0.3em),
    text(font: th.f.mono, size: k.inlineCodeScale, it))
  let uline(it) = underline(stroke: k.linkUnderline + c.underline, offset: k.linkOffset, evade: true, it)
  // A heading's place, for links inside the note. The heading may not print (a folded
  // callout hides it); a link to it is then its text.
  let anchor(id) = [#metadata(none)#label(id)]
  let jump(id, under: false, it) = context if query(label(id)).len() == 1 {
    link(label(id), if not under { it } else { linked(it) })
  } else { it }

  // Contents: the ## headings and, indented, the ### under them, with page numbers.
  let toc() = block(below: k.tocBelow, width: 100%, {
    para(t.label, style(t.label, th.labels.contents))
    v(gap(s.paragraph, a: t.label))
    show outline.entry: it => {
      let loc = it.element.location()
      let n = folio-of(loc)
      set text(fill: if it.element.level > 2 { c.k3 } else { c.k0 })
      block(above: gap(s.listItem), below: 0pt, grid(
        columns: (1fr, auto), column-gutter: k.tocIndent,
        pad(left: (it.element.level - 2) * k.tocIndent, link(loc, if it.element.supplement in (auto, none) { it.element.body } else { it.element.supplement })),
        link(loc, pad3(n)),
      ))
    }
    outline(title: none, target: heading.where(level: 2).or(heading.where(level: 3)))
  })

  // A cover: the title block a little above the middle of its own page, no header or
  // footer. Page numbers start again at 1 on the page after it.
  let cover-page(title, subtitle: none, date: none, author: none, watermark: none) = {
    page(background: watermark-layer(watermark), {
      v(1fr * k.coverTitleAt / (1 - k.coverTitleAt))
      title-block(title, beside: false, subtitle: subtitle, date: if author == none { date } else if date == none { author } else { [#date · #author] })
      v(1fr)
    })
  }

  // A label or a line ending in a colon stays on the page with the block it introduces.
  let lead-in(it) = block(sticky: true, breakable: false, { mark("lead-in"); it })
  // Between two footnote markers, so 1 and 2 don't read as 12.
  let note-sep() = super(",")
  let inline-image(data, format: auto) = box(height: k.inlineImageHeight, image(data, format: format))
  // A picture alone in a table cell: its own width, or the cell's when that is less.
  let cell-image(data, format: auto, width-px: none) = layout(sz => {
    let own = if width-px == none { measure(image(data, format: format)).width } else { width-px / k.pxPerInch * 1in }
    let w = calc.min(own, sz.width)
    let h = measure(image(data, format: format, width: w)).height
    let most = page-body-now() * k.cellImageMost
    block(above: 0pt, below: 0pt, if h > most { image(data, format: format, height: most) } else { image(data, format: format, width: w) })
  })
  let missing-ref(target) = tinted(c.k3, text(size: t.caption.size, th.glyphs.missing + target))
  let file-ref(name) = tinted(c.k3, text(size: t.caption.size, name))

  // A callout: the label hangs beside the text, and only a serious one is filled.
  let side-callout(lk, label, title: none, folded: false, depth: 0, it) = {
    let fill = if depth == 0 { lk.fill } else { lk.nestedFill }
    let r = (..t.callout, fill: lk.ink)
    let rt = (..t.calloutTitle, fill: lk.ink)
    let ins = k.calloutInset
    let head = if title != none { para(rt, title) }
    let main = if folded { head } else if title != none { vstack(head, (gap(k.calloutTitleGap, a: rt, b: r), it)) } else { it }
    let b = block(
      width: 100%,
      fill: fill,
      stroke: if lk.rule != none { k.calloutRule + lk.rule },
      inset: if fill == none { 0pt } else { (top: ins.at(0), right: ins.at(1), bottom: ins.at(2), left: ins.at(3)) },
      above: 0pt,
      below: around(gap(s.block, a: r)),
      {
        set text(fill: lk.ink, size: r.size)
        set par(leading: lead(r), spacing: gap(s.paragraph, a: r, b: r))
        set block(spacing: gap(s.paragraph, a: r, b: r))
        push-fill(if lk.code == none { none } else if fill != none { c.paper } else { lk.code })
        let lab = on-body-line(t.label, style((..t.label, fill: lk.label), label))
        let column = form.at("labelColumn", default: auto)
        context grid(
          columns: (if column == auto { auto } else { calc.max(column, measure(lab).width + 0.7 * t.label.size) }, 1fr),
          column-gutter: form.calloutColumn,
          lab, main,
        )
        pop-fill()
      },
    )
    keep-whole(above: around(gap(s.block, b: r)), b)
  }

  let callout(look, label, title: none, folded: false, depth: 0, it) = side-callout(th.looks.at(look), label, title: title, folded: folded, depth: depth, it)

  let code-block(id, src, lang: none, label: none, title: none, cont: ()) = context {
    let n = src.split("\n").len()
    let ins = k.codePanelInset
    // The block is outlined, with a line under the strip.
    let panel-fill = c.codeFill
    set text(fill: c.k0)
    let outline = (fill: panel-fill, stroke: form.rule + c.p21, radius: form.radius)
    let strip(more) = if title != none or label != none or more != none {
      block(width: 100%, fill: panel-fill, stroke: (bottom: form.rule + c.p21), inset: (x: k.codeStripInset.at(1), y: k.codeStripInset.at(0)), above: 0pt, below: 0pt, {
        set par(leading: 0pt)
        if title != none { style(t.codeTitle, title) }
        if more != none { style(t.codeTitle, more) }
        h(1fr)
        if label != none { style(t.codeLang, label) }
      })
    }
    let panel = block(width: 100%, fill: panel-fill, inset: (x: ins.at(1), y: ins.at(0)), above: 0pt, below: 0pt, {
      set par(leading: lead(t.code), justify: false)
      set text(top-edge: "ascender", bottom-edge: "descender")
      // The code face is taller than the text face; this keeps the design's line pitch.
      set text(top-edge: asc * t.code.size, bottom-edge: -desc * t.code.size)
      show raw: set text(font: th.f.mono, size: t.code.size)
      show raw.line: it => {
        let m = cont.find(p => p.at(0) == it.number)
        if m != none {
          box(width: 0pt, place(bottom + left, dx: m.at(1) * th.f.monoAdvance * t.code.size, text(font: th.f.text, fill: c.k4, bottom-edge: "baseline", th.glyphs.continuation)))
        }
        it
      }
      raw(src, lang: lang, block: true, theme: bytes(form.codeTheme))
    })
    let key = "mdpdf-code-" + str(id)
    if n < k.codeWholeBelow {
      block(..outline, breakable: false, above: around(gap(s.block)), below: around(gap(s.block)), strip(none) + panel)
    } else {
      // It starts only where its first lines fit, so it never leaves one alone at the foot.
      need(2 * (ins.at(0) + k.codeStripInset.at(0)) + t.codeTitle.leading + k.codeKeepLines * t.code.leading, above: around(gap(s.block)))
      block(..outline, above: 0pt, below: around(gap(s.block)), {
        [#metadata(key)]
        table(
          columns: 1fr,
          inset: 0pt,
          stroke: none,
          table.header(context {
            let start = locate(metadata.where(value: key)).page()
            strip(if here().page() > start { if title != none { " · " + th.labels.continued } else { th.labels.continued } })
          }),
          panel,
        )
      })
    }
  }

  // A table too wide or too tall to read, as one card per row: a bold line naming
  // the row (its first cell, and the second too when the first is a short number),
  // then each remaining header beside its cell. Empty cells are left out.
  let table-cards(rows, width) = {
    set text(size: t.tableText.size)
    set par(leading: lead(t.tableText), spacing: gap(k.tableParagraphGap, a: t.tableText, b: t.tableText))
    let header = rows.at(0)
    let filled(c) = measure(c).width > 0pt
    let field-w = calc.min(width * 0.3, calc.max(..header.map(h => measure(strong(h)).width)) + k.tableColumnGap)
    for row in rows.slice(1) {
      let n = if row.len() > 2 and measure(row.at(0)).width < 2.5 * t.tableText.size { 2 } else { 1 }
      block(above: gap(s.block, b: t.tableText), below: 0pt, sticky: true, line(length: 100%, stroke: form.rule + c.p21))
      block(above: gap(s.block, b: t.tableText), below: gap(k.calloutLabelGap), sticky: true, breakable: false,
        strong(row.slice(0, n).filter(filled).join([ · ])))
      let pairs = header.slice(n).zip(row.slice(n)).filter(((h, cell)) => filled(cell))
      table(
        columns: (field-w, 1fr),
        inset: (x, y) => {
          let pad = hl(t.tableText) + form.tableCell / 2
          (top: pad, bottom: pad, left: 0pt, right: if x == 0 { k.tableColumnGap } else { 0pt })
        },
        stroke: none,
        ..pairs.map(((h, cell)) => (tinted(c.k3, h), cell)).flatten(),
      )
    }
  }

  // Sizes a table for a width: its text size (`fit`), column widths, whether even
  // the floor size can't fit its longest words (`floored`), and which body rows
  // would be taller than `tableCardRow` of a page body `page-h` tall. Needs context.
  // Column widths follow a browser's auto table layout: each column gets at least
  // its longest word (min) and grows toward its one-line width (max). `mins` are
  // the generator's estimates in pt at normal size; narrow tables scale them down.
  let table-plan(aligns, mins, rows, words, width, page-h, pictures: ()) = {
    let n = aligns.len()
    let narrow = n >= k.tableNarrowFrom
    let r = if narrow { (..t.tableText, size: k.tableNarrowSize) } else { t.tableText }
    let scale = r.size / t.tableText.size
    let room = width - (n - 1) * k.tableColumnGap
    // Each column's minimum is its longest word, measured in the face it prints in
    // (a bold body word is measured bold); without words, the generator's estimate.
    let mono-size = r.size * (t.tableData.size / t.tableText.size)
    let word-width((kind, w)) = measure(
      if kind == "l" { style(head-role, w) }
      else if kind == "m" { text(font: th.f.mono, size: mono-size, w) }
      else { text(size: r.size, weight: th.strongWeight, w) }
    ).width
    let mins = if words == none { mins.map(m => m * scale * 1pt) } else {
      words.zip(mins).map(((ws, m)) => if ws.len() == 0 { m * scale * 1pt } else { calc.max(..ws.map(word-width)) + 0.5pt })
    }
    // The longest words may take at most `tableShrinkTo` of the width; past that the
    // text shrinks, down to a floor, so the rest is left for the columns with the
    // most text. Without it, a table that barely fits sets every column at its
    // longest word.
    let need-lo = mins.sum()
    let fit = if need-lo > room * k.tableShrinkTo { calc.max(room * k.tableShrinkTo / need-lo, k.tableFloorSize / r.size) } else { 1 }
    let floored = need-lo * fit > room + 0.1pt
    let r = (..r, size: r.size * fit)
    let lo = mins.map(m => m * fit)
    // The cells are measured as they print, the head too, so a cell with code
    // among its words counts at its full width.
    let hi0 = range(n).map(x => calc.max(..rows.enumerate().map(((y, row)) => measure(
      if y == 0 { style(head-role, row.at(x)) } else { text(size: r.size / fit, number-width: "tabular", row.at(x)) }
    ).width)) + 0.5pt)
    // A picture asks for its column's equal share at most, so the text beside it has room.
    let hi = hi0.zip(lo).enumerate().map(((x, (h, l))) => calc.max(if x in pictures { calc.min(h, room / n) } else { h * fit }, l))
    // Its short columns come first: one that needs no more than its share of the
    // room keeps to one line, and leaves the rest to the long ones.
    let long = range(n)
    for _ in range(n) {
      let share = (room - range(n).filter(x => x not in long).map(x => hi.at(x)).sum(default: 0pt)) / calc.max(long.len(), 1)
      long = long.filter(x => hi.at(x) > share)
    }
    let kept = range(n).map(x => if x in long { lo.at(x) } else { hi.at(x) })
    if kept.sum() <= room { lo = kept }
    let sum-lo = lo.sum()
    let sum-hi = hi.sum()
    let widths = if sum-hi == 0pt {
      // Every cell is empty: share the room equally.
      hi.map(_ => room / n)
    } else if sum-hi <= room {
      hi.map(h => h + (room - sum-hi) * (h / sum-hi))
    } else if sum-lo >= room {
      lo.map(l => l * (room / sum-lo))
    } else {
      lo.zip(hi).map(((l, h)) => l + (room - sum-lo) * ((h - l) / (sum-hi - sum-lo)))
    }
    let cell-h(widths, x, cell) = measure(block(width: widths.at(x), { set text(size: r.size); set par(leading: lead(r), linebreaks: "simple"); cell })).height
    let row-h(row) = calc.max(..row.enumerate().map(((x, cell)) => if x < n { cell-h(widths, x, cell) } else { 0pt }))
    let body = rows.slice(1)
    // Wrapped text: a column with much more of it than the others gets more of the
    // room, if that makes the table clearly shorter. A cell's text fills about the
    // same area at any width, so shares are tried on areas, and the best is measured.
    if pictures.len() == 0 and sum-hi > room and sum-lo < room {
      let line = r.size * (asc + desc)
      let areas = body.map(row => row.slice(0, n).enumerate().map(((x, cell)) => {
        let h = cell-h(widths, x, cell)
        if h <= line * 1.2 { calc.min(measure(text(size: r.size, cell)).width, widths.at(x)) * (h / 1pt) } else { widths.at(x) * (h / 1pt) }
      }))
      let height(ws) = areas.map(a => calc.max(line, ..a.zip(ws).map(((a, w)) => a / w * 1pt))).sum(default: 0pt)
      let (best, h) = (widths, height(widths))
      let step = room * 0.02
      for _ in range(k.tableShareSteps) {
        let next = none
        for from in range(n) {
          if best.at(from) - step < lo.at(from) { continue }
          for to in range(n) {
            if to == from { continue }
            let ws = best.enumerate().map(((x, w)) => if x == from { w - step } else if x == to { w + step } else { w })
            let nh = height(ws)
            if nh < h - 0.1pt { (next, h) = (ws, nh) }
          }
        }
        if next == none { break }
        best = next
      }
      let total(ws) = body.map(row => calc.max(..row.slice(0, n).enumerate().map(((x, cell)) => cell-h(ws, x, cell)))).sum(default: 0pt)
      if best != widths and total(best) < total(widths) * k.tableShareGain { widths = best }
    }
    let tall = if floored { body.map(_ => true) } else { body.map(row => row-h(row) > k.tableCardRow * page-h) }
    (n: n, r: r, lab: (..head-role, size: head-role.size * fit), floored: floored, widths: widths, tall: tall)
  }

  // A table in the current page's width. A table whose columns can't fit even at
  // the floor prints as one card per row; otherwise a row taller than
  // `tableCardRow` of the page prints as a card on its own, and the table resumes
  // after it with its header.
  // `notes`: footnotes defined here once and hidden, while the cells only refer to
  // them: all of a table that moves whole, else those of the header, which is repeated
  // on each page and in each card.
  let table-here(aligns, mins, rows, words, notes, pictures) = {
    let al = aligns.map(a => (left: left, right: right, center: center).at(a))
    // A short table moves whole rather than leave a row or two on another page.
    // One with pictures splits between its rows, which can be tall.
    let whole = rows.len() - 1 < k.tableWholeBelow and pictures.len() == 0
    let r0 = if aligns.len() >= k.tableNarrowFrom { (..t.tableText, size: k.tableNarrowSize) } else { t.tableText }
    let b = block(above: if whole { 0pt } else { around(gap(s.block, b: r0)) }, below: around(gap(s.block, a: r0)), width: 100%, layout(sz => {
      let p = table-plan(aligns, mins, rows, words, sz.width, page-body-now(), pictures: pictures)
      let (n, r, lab, widths) = (p.n, p.r, p.lab, p.widths)
      // Greedy breaking: in a narrow cell, optimized breaking may accept an overfull line.
      set par(leading: lead(r), spacing: gap(k.tableParagraphGap, a: r, b: r), linebreaks: "simple")
      set text(size: r.size, number-width: "tabular", hyphenate: p.floored)
      // No lines between rows: a heavy one above and below, on each page of a long
      // table, and a thin one under the head.
      let tbl(rs) = {
        let pad-y(y) = if y == 0 {
          (top: form.tableHeadTop + hl(r), bottom: form.tableHeadBottom + hl(r))
        } else {
          (y: form.tableCell + hl(r))
        }
        // Part of the head and the foot, so it comes back with them on each page.
        let edge = (table.cell(colspan: n, inset: 0pt, block(height: form.tableEdge)),)
        // Beside a picture, a row moves to the next page whole.
        set table.cell(breakable: false) if pictures.len() > 0
        let it = table(
          columns: widths.enumerate().map(((i, w)) => w + if i < n - 1 { k.tableColumnGap } else { 0pt }),
          align: (x, y) => al.at(x) + top,
          inset: (x, y) => (..pad-y(y), left: 0pt, right: if x < n - 1 { k.tableColumnGap } else { 0pt }),
          stroke: (x, y) => if y == 0 { (bottom: form.rule + ink(c.k0)) },
          table.header(..rows.at(0).map(h => style(lab, h)), ..edge),
          ..rs.slice(1).flatten(),
          ..edge.map(table.footer),
        )
        block(stroke: (y: form.heavyRule + ink(c.k0)), it)
      }
      // Runs of consecutive rows: (true, rows) for cards, (false, rows) for table rows.
      let runs = ()
      for (i, row) in rows.slice(1).enumerate() {
        if runs.len() > 0 and runs.last().at(0) == p.tall.at(i) { runs.last().at(1).push(row) } else { runs.push((p.tall.at(i), (row,))) }
      }
      // A table with only a header still prints its header.
      if runs.len() == 0 { runs.push((false, ())) }
      if notes != none and not whole { place(hide(notes)) }
      // Code in a table has no fill of its own.
      push-fill(none)
      mark("table")
      for (i, (cards, rs)) in runs.enumerate() {
        if cards {
          table-cards((rows.at(0),) + rs, sz.width)
        } else {
          // A long table starts only where its header and first rows fit, so it never
          // leaves the header and a single row at the foot of a page.
          let part = (rows.at(0),) + rs
          // Rows that couldn't fit on any page anyway reserve nothing: moving them would
          // only leave a gap.
          let keep-h = measure(tbl(part.slice(0, calc.min(part.len(), if pictures.len() > 0 { 2 } else { k.tableKeepRows + 1 })))).height
          if not whole and keep-h <= page-body-now() { need(keep-h, above: if i > 0 { gap(s.block, b: r) } else { 0pt }) }
          tbl(part)
        }
      }
      mark("table-end")
      pop-fill()
    }))
    if whole { keep-whole(above: around(gap(s.block, b: r0)), notes: notes, b) } else { b }
  }

  // Landscape first: a table that can't be read in portrait, but can on a landscape
  // page, gets a landscape page of its own, with `pre` (the heading and intro line
  // just before it) moved there too. Only a table that fits neither way prints as
  // cards. `can-flip` is false inside containers and lessons, where no page can start.
  // `pictures`: the columns with a cell that holds only a picture, which grows with its column.
  let md-table(aligns, mins, rows, words: none, can-flip: false, pre: none, notes: none, pictures: ()) = {
    let here = { if pre != none { pre }; table-here(aligns, mins, rows, words, notes, pictures) }
    if not can-flip or th.orientation != "portrait" { return here }
    context {
      let readable(p) = not p.floored and not p.tall.any(x => x)
      if flipped.get() or oriented.get() or readable(table-plan(aligns, mins, rows, words, body-w(), page-body-now(), pictures: pictures)) {
        here
      } else {
        let land-w = th.page.height - 2 * th.page.side
        let land-h = th.page.width - th.page.top - th.page.side - 1pt
        if readable(table-plan(aligns, mins, rows, words, land-w, land-h, pictures: pictures)) {
          page(flipped: true, background: page-chrome(th.page.height), {
            flipped.update(true)
            here
            flipped.update(false)
          })
        } else { here }
      }
    }
  }

  let caption(n, it) = block(above: gap(s.captionAbove, b: t.caption), below: 0pt, context {
    let label = style(t.figLabel, [#th.labels.figure #n])
    // The number can be in a wide face, which the column then makes room for.
    let column = calc.max(k.figureLabelColumn, measure(label).width + 0.7 * t.caption.size)
    par(
      hanging-indent: column,
      leading: lead(t.caption),
      ibox(column, label) + push-fill(none) + style(t.caption, if it != none { it } else { [] }) + pop-fill(),
    )
  })
  let figure-block(n, cap, img) = block(above: around(gap(s.figureAbove)), below: around(gap(s.block)), breakable: false, width: 100%, {
    img
    caption(n, cap)
  })
  // Width from `|n` px (capped at the column) or the column; never taller than the
  // page can hold with its caption.
  let max-figure-height() = page-h() - th.page.top - foot - k.captionLinesReserved * t.caption.leading - s.figureAbove
  let figure-image(n, data, format: auto, width-px: none, caption: none) = figure-block(n, caption, layout(sz => {
    let image = image.with(format: format)
    // Raster images arrive with their pixel width (96 px per inch, capped at the
    // column); only SVG comes without one and is measured, also at 96 dpi.
    let w = if width-px == none { calc.min(measure(image(data)).width, sz.width) } else { calc.min(width-px / k.pxPerInch * 1in, sz.width) }
    let h = measure(image(data, width: w)).height
    let mh = max-figure-height()
    if h > mh { image(data, height: mh) } else { image(data, width: w) }
  }))
  // Mermaid diagrams: SVG text, or (for scripts Typst's SVG text can't shape) a
  // one-page PDF that Chrome drew.
  let figure-diagram(n, data, caption: none, format: "svg") = figure-block(n, caption, layout(sz => {
    let b = bytes(data)
    let w = measure(image(b, format: format)).width
    // Whole points: a fractional size makes Typst's PNG export drop a pixel row.
    let w2 = calc.floor(calc.min(w, sz.width) / 1pt) * 1pt
    let h = measure(image(b, format: format, width: w2)).height
    let mh = max-figure-height()
    if h > mh { image(b, format: format, height: calc.floor(mh / 1pt) * 1pt) } else { image(b, format: format, width: w2) }
  }))

  // A formula wider than its column shrinks to fit beside its number. It is centred
  // on the column; a wide one, on the room the number leaves, so the block starts the
  // number's width further left. One that would get too small to read breaks into
  // lines, unless it can't: a matrix or a fraction shrinks as far as it must.
  let display-math(src) = block(above: around(gap(s.block)), below: around(gap(s.block)), width: 100%, layout(sz => {
    let eq = mimath(src, block: true)
    let w = measure({ set math.equation(numbering: none); eq }).width
    let n = counter(math.equation).get().first() + 1
    let beside = measure(style(t.eqNumber, [(#n)])).width + 0.5em.to-absolute()
    if w + 2 * beside <= sz.width { return eq }
    let room = sz.width - beside
    let fit = calc.min(1, room / w)
    let lines = {
      show math.equation.where(block: false): set text(size: t.mathDisplay.size)
      math.display(mi(src))
    }
    // It breaks only between its parts, so each part has to fit on a line.
    let parts = mi(src)
    while parts.func() == math.equation { parts = parts.body }
    let breaks = parts.has("children") and parts.children.all(p => measure(text(size: t.mathDisplay.size, math.equation(math.display(p)))).width <= room)
    if fit < k.mathShrinkTo and breaks {
      // Text maths has no number, so it is counted here.
      counter(math.equation).step()
      grid(columns: (1fr, auto), column-gutter: 0.5em, align: horizon, lines, style(t.eqNumber, [(#n)]))
    } else {
      show math.equation.where(block: true): set text(size: t.mathDisplay.size * fit)
      pad(left: -beside, eq)
    }
  }))

  // `from`: who said it, smaller and upright under the quote.
  let quote-block(it, from: none) = block(
    inset: (x: k.quoteInset),
    above: around(gap(s.block)),
    below: around(gap(s.block)),
    {
      // Slanted words stand out in a slanted quote by being upright.
      show emph: it => text(style: "normal", it.body)
      style(t.quote, it)
      if from != none {
        block(above: hl(t.quote), below: 0pt, css((..t.quote, size: t.quote.size * 0.85, leading: t.quote.leading * 0.85, italic: false), from))
      }
    },
  )

  // A rule that lands at the top of a page separates nothing, so it is drawn
  // invisible there. Same size either way, so the check can't move the layout.
  let hrule() = block(above: gap(s.hrAround), below: gap(s.hrAround), width: 100%, context {
    let r = align(center, line(length: s.hrWidth, stroke: s.hrStroke + c.k4))
    if here().position().y < th.page.top + s.hrAround { hide(r) } else { r }
  })

  let note-embed(label, it) = block(
    stroke: (y: k.embedRule + c.p21),
    inset: (y: form.embedInset),
    above: gap(s.block),
    below: gap(s.block),
    width: 100%,
    vstack(para(t.label, style((..t.label, fill: c.k3), label)), (gap(k.embedLabelGap, a: t.label), tinted(c.k2, it))),
  )

  // A sign-off: closing lines in body text, the name below in the signature face.
  // In a signed note it stays with the picture that follows it.
  let signature(closing, name) = block(above: gap(s.signatureAbove), below: 0pt, breakable: false, sticky: chrome.at("sign", default: none) != none, vstack(
    if closing.len() > 0 { para(body, closing.join(linebreak())) },
    (if closing.len() > 0 { gap(s.signatureGap, a: body, b: t.signature) } else { 0pt }, para(t.signature, name)),
  ))

  // A `:::margin` note outside the lesson layout: set as a quiet aside.
  let margin-note(it) = block(above: gap(s.block, b: t.cue), below: gap(s.block, a: t.cue), para(t.cue, it))

  // Cue lines break first-fit, as the design's browser mock does. Typst's default
  // evens out a whole paragraph instead, which in a 40 mm column pulls words onto
  // later lines and leaves the cue looking unlike the design.
  let cue-cell(it) = {
    align(if cue-left { right } else { left }, {
      set par(linebreaks: "simple")
      // A full stop that hangs past the edge shows against a large question.
      set text(overhang: false) if lesson
      break-long(L.cue, it)
    })
  }
  let row-grid(cue, main) = block(above: 0pt, below: 0pt, width: 100%, grid(
    columns: if cue-left { (L.cue, 1fr) } else { (1fr, L.cue) },
    column-gutter: L.gutter,
    ..if cue-left { (cue, main) } else { (main, cue) },
  ))
  let cue-note(it) = {
    set par(leading: lead(t.cue), spacing: gap(s.paragraph, a: t.cue, b: t.cue))
    show strong: it => text(weight: t.cueTerm.weight, fill: t.cueTerm.fill, it.body) + linebreak()
    push-fill(none)
    style(t.cue, it)
    pop-fill()
  }

  // The smallest width that keeps the line count, so a large question's lines come out even.
  let balance(w, it) = context {
    let tall(x) = measure(block(width: x, it)).height
    let h = tall(w)
    let (lo, hi) = (w / 2, w)
    for _ in range(7) {
      let mid = (lo + hi) / 2
      if tall(mid) > h { lo = mid } else { hi = mid }
    }
    block(width: hi, above: 0pt, below: 0pt, it)
  }

  // A lesson's row. The question, or without one the section heading, stands large
  // left of the text, and the terms and notes hang under it. The row reserves its
  // whole cue (capped at a page), so a cue never splits away from its text.
  // `first`: how many blocks of the text the row keeps with it, for the sake of their
  // `notes`; 0 leaves that to the row.
  let lesson-row(id: 0, section: none, section-num: none, run: none, section-toc: auto, head-toc: auto, level: 2, num: none, head: none, question: none, cues: (), first: 0, notes: none, it) = {
    // A number prints only when asked for, and a step's as written. The small mark
    // stands before a section's heading instead.
    let numbered(n, it) = if n == none { it } else { style(t.h3Numeral, n) + h(s.h3NumeralGap) + it }
    let with-mark(level, it) = if heading-marks and level == 2 { part-mark() + sym.space.nobreak + sym.space.nobreak + it } else { it }
    let heads = ()
    if section != none { heads.push(heading(level: 2, supplement: section-toc, with-mark(2, numbered(section-num, section)))) }
    if head != none { heads.push(heading(level: level, supplement: head-toc, with-mark(level, numbered(num, head)))) }
    let large = section != none or (level == 2 and head != none)
    let big = if question != none { balance(L.cue, css(t.question, question)) } else if large {
      show heading: h => css(t.question, h.body)
      balance(L.cue, heads.first())
    }
    let over = if question != none or not large { heads } else { heads.slice(1) }
    let above-text = over.join()
    let cell = cue-cell({
      big
      if cues.len() > 0 {
        if big != none { v(L.cueGap) }
        block(above: 0pt, below: 0pt, width: 100%, pad(y: hl(t.cue), stack(spacing: L.cueStack + 2 * hl(t.cue), ..cues.map(cue-note))))
      }
      cue-end(id)
      mark("cue-end", id: id)
    })
    // Padding, not spacing: a first block's own space above would add to it.
    let main = {
      above-text
      block(above: 0pt, below: 0pt, width: 100%, pad(top: hl(body) + if over.len() > 0 { form.textBelowHead } else { 0pt }, it))
    }
    context {
      let least = calc.max(measure(block(width: L.cue, cell)).height, k.keepWithNext)
      // The heading is in the text's column, so the row also reserves it with the first
      // block under it: a callout or a table that moves on takes the heading along.
      let parts = if it.has("children") { it.children } else { (it,) }
      let blocks = parts.enumerate().filter(((_, p)) => p.func() not in (parbreak, [ ].func(), metadata)).map(((i, _)) => i)
      let keep = if first > 0 { first } else if over.len() > 0 { 1 } else { 0 }
      let head-h = if over.len() == 0 { 0pt } else { measure(block(width: body-w(), above-text)).height + form.textBelowHead }
      let start = if keep == 0 or blocks.len() == 0 { 0pt } else {
        head-h + hl(body) + measure(block(width: body-w(), parts.slice(0, blocks.at(calc.min(keep, blocks.len()) - 1) + 1).join())).height
      }
      // One longer than a page splits, and keeps the usual start of itself with the heading.
      let tall = calc.max(least, if start > page-body-now() { head-h + k.keepWithNext } else { start })
      need(calc.min(tall, page-body-now()), above: hl(body) + if level == 3 { s.rowGapH3 } else { s.rowGap }, notes: notes)
      row-mark(id)
      if run != none { run-mark(run) }
      mark("row", id: id)
    }
    row-grid(cell, main)
  }

  // A question row stays whole: the answer belongs beside its question.
  let lesson-qa(id: 0, notes: none, n, label, answer, question) = {
    let ans = cue-cell({
      css(t.cueTerm, label)
      push-fill(none)
      css(t.answer, answer)
      pop-fill()
      cue-end(id)
      mark("cue-end", id: id)
    })
    let q = pad(top: hl(body), grid(columns: (s.numeralColumn, 1fr), marker(t.listNumeral, n), question))
    let b = {
      row-mark(id)
      mark("row", id: id)
      row-grid(ans, q)
    }
    keep-whole(above: s.rowGap + hl(body), width: "text", notes: notes, b)
  }

  let summary-row(notes: none, label, it) = {
    let r = t.summaryText
    let lab = cue-cell(css((..t.cueTerm, fill: t.label.fill), label))
    let txt = {
      set block(spacing: gap(s.paragraph, a: r, b: r))
      push-fill(none)
      css(r, it)
      pop-fill()
    }
    keep-whole(above: L.summaryAbove + hl(body), width: "text", notes: notes, block(above: 0pt, below: 0pt, {
      // A row of its own, so the running head stays off a page it starts.
      row-mark("summary")
      row-grid(lab, txt)
    }))
  }

  (
    mdpdf: mdpdf,
    title-block: title-block,
    sec-heading: sec-heading,
    step-body: step-body,
    bullet-list: bullet-list,
    num-list: num-list,
    task-list: task-list,
    icode: icode,
    imath: imath,
    marked: marked,
    struck: struck,
    tag: tag,
    url-text: url-text,
    url-note: url-note,
    long-word: long-word,
    anchor: anchor,
    jump: jump,
    link-note: link-note,
    note: note,
    inline-image: inline-image,
    cell-image: cell-image,
    missing-ref: missing-ref,
    file-ref: file-ref,
    callout: callout,
    code-block: code-block,
    md-table: md-table,
    figure-image: figure-image,
    figure-diagram: figure-diagram,
    display-math: display-math,
    quote-block: quote-block,
    hrule: hrule,
    note-embed: note-embed,
    margin-note: margin-note,
    signature: signature,
    lesson-row: lesson-row,
    lesson-qa: lesson-qa,
    summary-row: summary-row,
    note-again: note-again,
    note-sep: note-sep,
    lead-in: lead-in,
    ref-target: ref-target,
    xref: xref,
    orient: orient,
    kbd: kbd,
    uline: uline,
    toc: toc,
    cover-page: cover-page,
  )
}
