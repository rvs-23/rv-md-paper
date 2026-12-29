#import "@local/mdpdf:0.1.0": make
#let theme = (
  type: "cornell",
  cueSide: "left",
  headings: "written",
  rail: false,
  orientation: "portrait",
  lang: "en",
  strongWeight: 600,
  emphasisWeight: none,
  c: (
    paper: rgb("#F5F7F9"),
    p7: rgb("#E8EDF1"),
    p11: rgb("#E8EDF1"),
    p21: rgb("#D7E0E7"),
    k0: rgb("#20272D"),
    k1: rgb("#46515B"),
    k2: rgb("#46515B"),
    k3: rgb("#46515B"),
    k4: rgb("#8795A2"),
    acc: rgb("#397A9A"),
    accText: rgb("#46515B"),
    cont: rgb("#B0D7E8"),
    onCont: rgb("#20272D"),
    title: rgb("#6F5547"),
    number: rgb("#6F5547"),
    mark: rgb("#B0D7E8"),
    link: rgb("#245C78"),
    underline: rgb("#397A9A"),
    codeFill: rgb("#F5F7F9"),
    failureFill: rgb("#D7E0E7"),
    failure: rgb("#303942"),
    danger: rgb("#303942"),
    onDanger: rgb("#FFFFFF"),
  ),
  f: (
    text: ("Anek Latin", "Anek Devanagari", "Anek Kannada", "DejaVu Sans Mono", "New Computer Modern Math", "Noto Sans Symbols 2", "Noto Emoji"),
    mono: ("Google Sans Code", "Anek Devanagari", "Anek Kannada", "DejaVu Sans Mono", "New Computer Modern Math", "Noto Sans Symbols 2", "Noto Emoji"),
    serif: ("Spectral", "Anek Latin", "Anek Devanagari", "Anek Kannada", "DejaVu Sans Mono", "New Computer Modern Math", "Noto Sans Symbols 2", "Noto Emoji"),
    monoAdvance: 0.6,
    ascender: 0.9,
    descender: 0.2,
  ),
  t: (
    title: (
      size: 29.7pt,
      leading: 32.08pt,
      weight: 400,
      tracking: -0.015em,
      fill: rgb("#6F5547"),
      font: "text",
      italic: false,
    ),
    subtitle: (
      size: 13.2pt,
      leading: 17.82pt,
      weight: 500,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    date: (
      size: 9.68pt,
      leading: 14.04pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    h2: (
      size: 14.96pt,
      leading: 18.7pt,
      weight: 500,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    h2Cue: (
      size: 11pt,
      leading: 15.95pt,
      weight: 600,
      tracking: 0em,
      fill: rgb("#6F5547"),
      font: "text",
      italic: false,
    ),
    h3: (
      size: 11.44pt,
      leading: 15.44pt,
      weight: 600,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    h4: (
      size: 9.02pt,
      leading: 12.1pt,
      weight: 600,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    h5: (
      size: 11pt,
      leading: 15.95pt,
      weight: 500,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    h6: (
      size: 11pt,
      leading: 15.95pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: true,
    ),
    body: (
      size: 11pt,
      leading: 15.95pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    callout: (
      size: 11pt,
      leading: 15.95pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    quote: (
      size: 11pt,
      leading: 15.95pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: true,
    ),
    calloutTitle: (
      size: 11pt,
      leading: 15.95pt,
      weight: 600,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    tableText: (
      size: 10.12pt,
      leading: 13.66pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    tableHead: (
      size: 10.12pt,
      leading: 13.66pt,
      weight: 500,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    tableData: (
      size: 8.906pt,
      leading: 13.66pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "mono",
      italic: false,
    ),
    caption: (
      size: 9.68pt,
      leading: 14.04pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    cue: (
      size: 9.68pt,
      leading: 13.55pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    cueTerm: (
      size: 9.68pt,
      leading: 13.55pt,
      weight: 600,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    footnote: (
      size: 9.02pt,
      leading: 13.08pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    label: (
      size: 9.35pt,
      leading: 15.89pt,
      weight: 600,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    code: (
      size: 9.46pt,
      leading: 14.66pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "mono",
      italic: false,
    ),
    codeTitle: (
      size: 8.703pt,
      leading: 14.66pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "mono",
      italic: false,
    ),
    codeLang: (
      size: 8.36pt,
      leading: 14.04pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    header: (
      size: 10.45pt,
      leading: 15.15pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "serif",
      italic: true,
    ),
    footerSeries: (
      size: 10.45pt,
      leading: 15.15pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "serif",
      italic: true,
    ),
    footerAuthor: (
      size: 10.45pt,
      leading: 15.15pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "serif",
      italic: true,
    ),
    folio: (
      size: 10.45pt,
      leading: 15.15pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "serif",
      italic: true,
    ),
    figLabel: (
      size: 9.68pt,
      leading: 14.04pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "serif",
      italic: true,
    ),
    eqNumber: (
      size: 9.9pt,
      leading: 15.95pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    listNumeral: (
      size: 11pt,
      leading: 15.95pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#6F5547"),
      font: "serif",
      italic: true,
    ),
    h2Numeral: (
      size: 12.98pt,
      leading: 18.7pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#6F5547"),
      font: "serif",
      italic: true,
    ),
    h3Numeral: (
      size: 11.44pt,
      leading: 15.44pt,
      weight: 300,
      tracking: 0em,
      fill: rgb("#6F5547"),
      font: "serif",
      italic: true,
    ),
    answer: (
      size: 9.68pt,
      leading: 13.55pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    summaryText: (
      size: 14.85pt,
      leading: 19.3pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#6F5547"),
      font: "text",
      italic: false,
    ),
    runHead: (
      size: 9.68pt,
      leading: 13.55pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    mathDisplay: (
      size: 12.32pt,
      leading: 15.95pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
    signature: (
      size: 9.68pt,
      leading: 13.55pt,
      weight: 400,
      tracking: 0em,
      fill: rgb("#46515B"),
      font: "text",
      italic: false,
    ),
    question: (
      size: 14pt,
      leading: 17pt,
      weight: 400,
      tracking: -0.01em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
  ),
  s: (
    paragraph: 3.298mm,
    block: 3.298mm,
    figureAbove: 3.298mm,
    captionAbove: 1.366mm,
    h2: (9mm, 2.5mm),
    h3: (6mm, 1.5mm),
    h4: (5mm, 1.5mm),
    h5: (4mm, 1mm),
    h6: (4mm, 1mm),
    signatureAbove: 9mm,
    signatureGap: 1.5mm,
    subtitleAbove: 1.397mm,
    dateAbove: 2mm,
    listItem: 0.776mm,
    listAbove: 3.298mm,
    rowGap: 7.761mm,
    rowGapH3: 5.045mm,
    h3NumeralGap: 1.6mm,
    bulletColumn: 6.209mm,
    numeralColumn: 6.209mm,
    hrWidth: 24mm,
    hrStroke: 0.75pt,
    hrAround: 6mm,
  ),
  page: (
    width: 210mm,
    height: 297mm,
    top: 25.523mm,
    side: 15.522mm,
    bottom: 19.47mm,
    headerTop: 11.642mm,
    footerBottom: 9.701mm,
    footerGap: 3.5mm,
    textWidth: 178.956mm,
    bodyWidth: 136.269mm,
  ),
  lesson: (
    cue: 36.689mm,
    gutter: 5.997mm,
    cueGap: 3.073mm,
    cueStack: 2.39mm,
    runHeadZone: 12mm,
    summaryAbove: 7.761mm,
  ),
  comp: (
    calloutRule: 0.75pt,
    calloutInset: (2.716mm, 3.492mm, 2.716mm, 3.492mm),
    calloutLabelGap: 1.5mm,
    calloutTitleGap: 0mm,
    codeStripInset: (1.552mm, 3.004mm),
    codePanelInset: (3.004mm, 3.004mm),
    codeWholeBelow: 12,
    codeKeepLines: 4,
    tableColumnGap: 4mm,
    tableNarrowSize: 8.602pt,
    taskBox: 3.175mm,
    taskStroke: 0.75pt,
    taskGap: 3.034mm,
    taskApart: 0.776mm,
    taskTick: 1pt,
    taskTickPath: ((0.22, 0.52), (0.42, 0.72), (0.78, 0.28)),
    inlineImageHeight: 1em,
    captionLinesReserved: 3,
    tableNarrowFrom: 6,
    tableWholeBelow: 9,
    tableKeepRows: 3,
    tableFloorSize: 6.5pt,
    tableCardRow: 0.9,
    tableShrinkTo: 0.8,
    tableShareSteps: 40,
    tableShareGain: 0.92,
    cellImageMost: 0.33,
    tableParagraphGap: 1mm,
    footnoteNumberGap: 0.318mm,
    quoteInset: 7.408mm,
    embedRule: 0.75pt,
    embedLabelGap: 1.5mm,
    footnoteRule: 0.75pt,
    footnoteNumberColumn: 0mm,
    footnoteUrlSize: 7.5pt,
    footnoteClearance: 5mm,
    footnoteApart: 0.8mm,
    figureLabelColumn: 10.245mm,
    pxPerInch: 96,
    linkUnderline: 0.75pt,
    linkOffset: 2.2pt,
    markPadX: 0.4mm,
    inlineCodePadX: 0.4mm,
    inlineCodeScale: 0.85em,
    inlineMathScale: 1.12em,
    mathShrinkTo: 0.75,
    keepWithNext: 64pt,
    logoHeight: 7mm,
    watermarkSize: 110pt,
    watermarkAngle: -30deg,
    watermarkFill: rgb("#D7E0E7"),
    kbdStroke: 0.75pt,
    kbdRadius: 1.5pt,
    tocIndent: 6mm,
    tocBelow: 6mm,
    coverTitleAt: 0.38,
  ),
  looks: (
    neutral: (
      fill: none,
      nestedFill: rgb("#E8EDF1"),
      rule: none,
      label: rgb("#46515B"),
      code: rgb("#E8EDF1"),
      ink: rgb("#20272D"),
    ),
    accent: (
      fill: none,
      nestedFill: rgb("#E8EDF1"),
      rule: none,
      label: rgb("#46515B"),
      code: rgb("#E8EDF1"),
      ink: rgb("#20272D"),
    ),
    warning: (
      fill: rgb("#E8EDF1"),
      nestedFill: rgb("#E8EDF1"),
      rule: none,
      label: rgb("#46515B"),
      code: rgb("#E8EDF1"),
      ink: rgb("#20272D"),
    ),
    failure: (
      fill: rgb("#D7E0E7"),
      nestedFill: rgb("#D7E0E7"),
      rule: rgb("#303942"),
      label: rgb("#46515B"),
      code: rgb("#E8EDF1"),
      ink: rgb("#20272D"),
    ),
    inverted: (
      fill: rgb("#303942"),
      nestedFill: rgb("#303942"),
      rule: none,
      label: rgb("#FFFFFF"),
      code: none,
      ink: rgb("#FFFFFF"),
    ),
  ),
  glyphs: (
    continuation: "↪",
    missing: "↳ ",
    bullet: "–",
  ),
  labels: (
    figure: "Fig.",
    continued: "continued",
    contents: "Contents",
  ),
  form: (
    codeTheme: "<?xml version=\"1.0\" encoding=\"UTF-8\"?>
<plist version=\"1.0\"><dict><key>settings</key><array>
<dict><key>settings</key><dict><key>foreground</key><string>#20272D</string></dict></dict>
<dict><key>scope</key><string>string, string.quoted, punctuation.definition.string</string><key>settings</key><dict><key>foreground</key><string>#245C78</string></dict></dict>
<dict><key>scope</key><string>comment, punctuation.definition.comment</string><key>settings</key><dict><key>foreground</key><string>#46515B</string><key>fontStyle</key><string>italic</string></dict></dict>
<dict><key>scope</key><string>keyword, storage, keyword.operator.logical, keyword.operator.word</string><key>settings</key><dict><key>foreground</key><string>#6F5547</string></dict></dict>
<dict><key>scope</key><string>keyword.operator</string><key>settings</key><dict><key>foreground</key><string>#20272D</string></dict></dict>
</array></dict></plist>",
    rule: 0.75pt,
    heavyRule: 1.5pt,
    radius: 1.5pt,
    markHeight: 4.498mm,
    nameHeight: 8.467mm,
    signHeight: 16.404mm,
    titleBelow: 8.537mm,
    railBelow: 6pt,
    hang: 7.144mm,
    calloutColumn: 0mm,
    embedInset: 2.646mm,
    tableHeadTop: 4.554pt,
    tableHeadBottom: 4.048pt,
    tableCell: 2.024pt,
    tableEdge: 3.036pt,
    labelColumn: 50.6pt,
    textBelowHead: 0.776mm,
    datePad: 2.561mm,
  ),
)
#let chrome = (locator: [Lesson 12], series: [Python in Practice], author: none, watermark: none, logo: "PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTMgMmgyLjgwMHY3SDN6Jy8+PC9nPjxnIGZpbGw9IiM2RjU1NDciPjxwYXRoIGQ9J00zIDEwLjcwMGgyLjgwMHYzLjIwMEgzeicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc0LjQwMCcgY3k9JzE3JyByPScxLjUwMCcvPjwvZz48ZyBmaWxsPSIjNkY1NTQ3Ij48cGF0aCBkPSdNOC4xMDAgNWgyLjgwMHYzLjIwMEg4LjEwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTguMTAwIDkuOTAwaDIuODAwdjguNjAwSDguMTAweicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc5LjUwMCcgY3k9JzIxLjUwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCAyaDIuODAwdjUuMjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCA4LjkwMGgyLjgwMHYyLjYwMGgtMi44MDB6Jy8+PC9nPjxnIGZpbGw9IiMzOTdBOUEiPjxjaXJjbGUgY3g9JzE0LjYwMCcgY3k9JzE0LjcwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTE4LjMwMCA0aDIuODAwdjkuNjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzM5N0E5QSI+PGNpcmNsZSBjeD0nMTkuNzAwJyBjeT0nMTYuODAwJyByPScxLjUwMCcvPjwvZz48L3N2Zz4=", logo-format: "svg", logo-kind: "mark", cover: false)
#let (mdpdf, title-block, sec-heading, step-body, bullet-list, num-list, task-list, icode, imath, marked, struck, tag, url-text, link-note, note, inline-image, cell-image, missing-ref, file-ref, callout, code-block, md-table, figure-image, figure-diagram, display-math, quote-block, hrule, note-embed, margin-note, lesson-row, lesson-qa, summary-row, note-again, note-sep, lead-in, signature, ref-target, xref, anchor, jump, orient, kbd, uline, toc, cover-page) = make(theme, chrome: chrome)
#show: mdpdf
#title-block([Python 301: counting words in a 10 GB file], subtitle: none, date: none)

#lesson-row(id: 1, run: [Objective], head-toc: [Objective], level: 2, num: none, head: [Objective], cues: ())[
Count word frequencies in a file far larger than memory, using every core, and understand why the result looks the way it does\.
]

#lesson-row(id: 2, head-toc: [Assumed], level: 3, num: none, head: [Assumed], cues: ())[
#bullet-list(([You have written a word counter with a dictionary], [Generators, #icode("with") blocks and #icode("collections.Counter") are familiar], [Python 3\.11 or later, on a machine with at least four cores],))
]

#lesson-row(id: 3, run: [Stream, don't load], head-toc: [Stream, don't load], level: 2, num: none, head: [Stream, don't load], question: [How much memory does #icode("f.read()") need for a 10 GB file?], cues: ([
#strong[Generator] A function that #icode("yield")s values one at a time, keeping only its own state in memory\.
],))[
#icode("f.read()") loads the whole file before you count a single word\. Iterating over the file object yields one line at a time instead, so memory stays flat however large the file is\. What still grows is the vocabulary: the counter holds one entry per distinct word, so memory is #imath("O(V)") rather than #imath("O(N)")\.

#code-block(1, "import re\nfrom collections import Counter\n\nWORD = re.compile(r\"[^\\W\\d_]+(?:['’][^\\W\\d_]+)*\")\n\ndef words(path):\n    with open(path, encoding=\"utf-8\") as f:\n        for line in f:\n            for w in WORD.findall(line):\n                yield w.casefold()\n\ncounts = Counter(words(\"corpus.txt\"))", lang: "python", label: "Python", title: "stream.py", cont: ())

#callout("accent", "Tip", title: [casefold, not lower], folded: false, depth: 0)[
#icode("casefold()") also folds characters such as the German ß to ss, so #emph[Straße] and #emph[STRASSE] count as one word\.
]
]

#lesson-row(id: 4, run: [Split the work], head-toc: [Split the work], level: 2, num: none, head: [Split the work], cues: ([
#strong[Map\-reduce] Count each chunk on its own \(map), then add the counters together \(reduce)\.
],))[
One process reads and counts at the speed of one core\. Split the file into byte ranges, count each range in its own worker, and add the counters at the end\. #icode("Counter") supports #icode("+"), and addition doesn't care about order, so workers can finish in any order\.

#code-block(2, "---\ntitle: Map-reduce over byte ranges\n---\nflowchart LR\n    F[corpus.txt] --> S[split into<br>byte ranges]\n    S --> W1[worker 1]\n    S --> W2[worker 2]\n    S --> W3[worker n]\n    W1 --> R[sum<br>counters]:::accent\n    W2 --> R\n    W3 --> R\n    R --> T[top k]", lang: "text", label: "Mermaid", title: none, cont: ())

#callout("warning", "Warning", title: [Chunk boundaries split lines], folded: false, depth: 0)[
A byte range rarely ends on a newline\. Each worker skips to the first line that starts inside its range and reads until the next line would start outside it, so every line is counted exactly once\.
]
]

#lesson-row(id: 5, run: [Why every top ten looks alike], head-toc: [Why every top ten looks alike], level: 2, num: none, head: [Why every top ten looks alike], cues: ([
#strong[Zipf's law] A word's frequency is roughly inversely proportional to its rank\.
],))[
Rank the words by frequency and the counts fall away with striking regularity\. In almost any large English text, the frequency at rank #imath("r") follows

#display-math("f(r) \\approx \\frac{C}{r^{s}}, \\qquad s \\approx 1")

so the second word appears about half as often as the first, and the tenth a tenth as often\. That is why #emph[the], #emph[of] and #emph[and] top every list, and why the long tail of rare words is what fills your memory\.

Sorting all #imath("V") distinct words to find the top #imath("k") costs #imath("O(V \\log V)")\. Keeping a heap of the #imath("k") largest costs

#display-math("O(V \\log k)")

#lead-in[which is what #icode("Counter.most_common(k)") does under the hood\.]

#md-table(("left", "left", "left", "left",), (37.4, 30.4, 28.1, 23.4,), (([Approach], [Memory], [Passes], [Cores],), ([#strong[read\() \+ dict]], [#imath("O(N)")], [1], [1],), ([#strong[stream \+ Counter]], [#imath("O(V)")], [1], [1],), ([#strong[map\-reduce]], [#imath("O(V)") per worker], [1], [all],),), words: ((("l", "Approach"), ("t", "Counter")), (("l", "Memory"), ("t", "worker")), (("l", "Passes"), ("t", "1")), (("l", "Cores"), ("t", "all")),), can-flip: false)
]

#lesson-row(id: 6, run: [Hands on], head-toc: [Hands on], level: 2, num: none, head: [Hands on], cues: ())[
#strong[Goal:] Count a 10 GB corpus on all cores and print the top ten\.
]

#lesson-row(id: 7, head-toc: [1\. Find chunk boundaries], level: 3, num: "1", head: [Find chunk boundaries], cues: ())[
#code-block(3, "import os\n\ndef chunks(path, n):\n    size = os.path.getsize(path)\n    step = size // n\n    ends = [(i + 1) * step for i in range(n - 1)] + [size]\n    return list(zip([0] + ends[:-1], ends))", lang: "python", label: "Python", title: "chunks.py", cont: ())
]

#lesson-row(id: 8, head-toc: [2\. Count one chunk], level: 3, num: "2", head: [Count one chunk], cues: ())[
#code-block(4, "def count_range(args):\n    path, start, end = args\n    c = Counter()\n    with open(path, \"rb\") as f:\n        if start:\n            f.seek(start - 1)\n            f.readline()  # move to the next line start\n        while f.tell() < end:\n            line = f.readline()\n            if not line:\n                break\n            s = line.decode(\"utf-8\", \"replace\")\n            c.update(w.casefold() for w in WORD.findall(s))\n    return c", lang: "python", label: "Python", title: "count.py", cont: ())
]

#lesson-row(id: 9, head-toc: [3\. Run the workers], level: 3, num: "3", head: [Run the workers], cues: ())[
#code-block(5, "from multiprocessing import Pool\n\nif __name__ == \"__main__\":\n    jobs = [(\"corpus.txt\", a, b)\n            for a, b in chunks(\"corpus.txt\", os.cpu_count())]\n    with Pool() as pool:\n        total = sum(pool.imap_unordered(count_range, jobs),\n                    Counter())\n    for word, n in total.most_common(10):\n        print(f\"{word:<10}{n:>12,}\")", lang: "python", label: "Python", title: "main.py", cont: ())

#bullet-list(([#icode("imap_unordered") hands back each counter as soon as its worker finishes\.], [On macOS and Windows the #icode("__main__") guard is required: each worker re\-imports the script\.],))
]

#lesson-row(id: 10, head-toc: [4\. Check the result], level: 3, num: "4", head: [Check the result], cues: ())[
#bullet-list(([Run the single\-process version on a 100 MB sample and compare the two counters with #icode("==")\. They must match exactly\.], [Plot count against rank on log–log axes\. A straight line with a slope near #imath("-1") is Zipf's law\.],))

#figure-image(1, read("/images/zipf.png", encoding: none), width-px: 360, caption: [Count against rank for the 10 GB corpus, on log–log axes\. The dashed line has slope −1\; the top ten are in colour\.])
]

#lesson-row(id: 11, run: [Knowledge check], head-toc: [Knowledge check], level: 2, num: none, head: [Knowledge check], cues: ())[

]

#lesson-qa(id: 12, "1", "Answer", [
Iteration yields one line at a time, so memory doesn't grow with the file\. Only the vocabulary, #imath("O(V)"), stays in memory\.
])[
Why iterate over the file instead of calling #icode("f.read()")?
]

#lesson-qa(id: 13, "2", "Answer", [
Adding counters is associative and commutative, so the total is the same whatever order they are summed in\.
])[
Why can the workers return their counters in any order?
]

#lesson-qa(id: 14, "3", "Answer", [
Seeking to #icode("start") and skipping would throw away a whole line that belongs to this chunk\. Starting one byte earlier skips only the newline\.
])[
A chunk starts exactly at the beginning of a line\. Why seek to #icode("start - 1") before skipping?
]

#lesson-qa(id: 15, "4", "Answer", [
It keeps a heap of the ten largest, which costs #imath("O(V \\log 10)") instead of #imath("O(V \\log V)")\.
])[
Why doesn't #icode("most_common(10)") sort the whole vocabulary?
]

#summary-row("Summary")[
Stream the file so memory tracks the vocabulary, not the file\. Split it into byte ranges that respect line boundaries, count each in its own process, and sum the counters\. Zipf's law explains why the top of every list looks the same, and a heap finds it in #imath("O(V \\log k)")\.
]
