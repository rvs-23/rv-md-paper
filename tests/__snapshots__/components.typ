#import "@local/mdpdf:0.1.0": make
#let theme = (
  type: "note",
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
      size: 19.25pt,
      leading: 22.14pt,
      weight: 400,
      tracking: -0.01em,
      fill: rgb("#20272D"),
      font: "text",
      italic: false,
    ),
  ),
  s: (
    paragraph: 3mm,
    block: 4.5mm,
    figureAbove: 5mm,
    captionAbove: 2.5mm,
    h2: (9mm, 2.5mm),
    h3: (6mm, 1.5mm),
    h4: (5mm, 1.5mm),
    h5: (4mm, 1mm),
    h6: (4mm, 1mm),
    signatureAbove: 9mm,
    signatureGap: 1.5mm,
    subtitleAbove: 1mm,
    dateAbove: 2mm,
    listItem: 1.2mm,
    listAbove: 2mm,
    rowGap: 4.5mm,
    rowGapH3: 6mm,
    h3NumeralGap: 1.6mm,
    bulletColumn: 5mm,
    numeralColumn: 6mm,
    hrWidth: 24mm,
    hrStroke: 0.75pt,
    hrAround: 6mm,
  ),
  page: (
    width: 210mm,
    height: 297mm,
    top: 24mm,
    side: 22mm,
    bottom: 22mm,
    headerTop: 11.642mm,
    footerBottom: 9.701mm,
    footerGap: 3.5mm,
    textWidth: 166mm,
    bodyWidth: 166mm,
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
    calloutInset: (2.381mm, 3.175mm, 2.646mm, 3.175mm),
    calloutLabelGap: 1.5mm,
    calloutTitleGap: 0.5mm,
    codeStripInset: (2mm, 3.704mm),
    codePanelInset: (2.646mm, 3.704mm),
    codeWholeBelow: 12,
    codeKeepLines: 4,
    tableColumnGap: 4mm,
    tableNarrowSize: 8.602pt,
    taskBox: 3.175mm,
    taskStroke: 0.75pt,
    taskGap: 2.6mm,
    taskApart: 1.4mm,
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
    footnoteNumberGap: 1.2mm,
    quoteInset: 7.408mm,
    embedRule: 0.75pt,
    embedLabelGap: 1.5mm,
    footnoteRule: 0.75pt,
    footnoteNumberColumn: 2.5mm,
    footnoteUrlSize: 7.5pt,
    footnoteClearance: 5mm,
    footnoteApart: 0.8mm,
    figureLabelColumn: 12mm,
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
    titleBelow: 7.937mm,
    railBelow: 6pt,
    hang: 7.144mm,
    calloutColumn: 3.704mm,
    embedInset: 2.646mm,
    tableHeadTop: 5.25pt,
    tableHeadBottom: 4.5pt,
    tableCell: 3pt,
    tableEdge: 3pt,
  ),
)
#let chrome = (locator: [notes], series: [vault], author: "Neo", watermark: none, logo: "PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTMgMmgyLjgwMHY3SDN6Jy8+PC9nPjxnIGZpbGw9IiM2RjU1NDciPjxwYXRoIGQ9J00zIDEwLjcwMGgyLjgwMHYzLjIwMEgzeicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc0LjQwMCcgY3k9JzE3JyByPScxLjUwMCcvPjwvZz48ZyBmaWxsPSIjNkY1NTQ3Ij48cGF0aCBkPSdNOC4xMDAgNWgyLjgwMHYzLjIwMEg4LjEwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTguMTAwIDkuOTAwaDIuODAwdjguNjAwSDguMTAweicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc5LjUwMCcgY3k9JzIxLjUwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCAyaDIuODAwdjUuMjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCA4LjkwMGgyLjgwMHYyLjYwMGgtMi44MDB6Jy8+PC9nPjxnIGZpbGw9IiMzOTdBOUEiPjxjaXJjbGUgY3g9JzE0LjYwMCcgY3k9JzE0LjcwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTE4LjMwMCA0aDIuODAwdjkuNjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzM5N0E5QSI+PGNpcmNsZSBjeD0nMTkuNzAwJyBjeT0nMTYuODAwJyByPScxLjUwMCcvPjwvZz48L3N2Zz4=", logo-format: "svg", logo-kind: "mark", cover: false)
#let (mdpdf, title-block, sec-heading, step-body, bullet-list, num-list, task-list, icode, imath, marked, struck, tag, url-text, link-note, note, inline-image, cell-image, missing-ref, file-ref, callout, code-block, md-table, figure-image, figure-diagram, display-math, quote-block, hrule, note-embed, margin-note, lesson-row, lesson-qa, summary-row, note-again, note-sep, lead-in, signature, ref-target, xref, anchor, jump, orient, kbd, uline, toc, cover-page) = make(theme, chrome: chrome)
#show: mdpdf
#title-block([Obsidian components], subtitle: [Every element mdpdf sets, beside the Markdown that produces it], date: [2 November 2026])

#sec-heading(2, num: none, keep: true, toc: [Main section])[Main section]

#sec-heading(3, num: none, keep: true, toc: [Subsection])[Subsection]

#sec-heading(4, num: none, keep: true)[Label level]

#sec-heading(5, num: none, keep: true)[Fifth level]

#sec-heading(6, num: none, keep: true)[Sixth level]

The slowest task read 9\.1 GB of shuffle data, #strong[forty times] the median, while #emph[nothing else] on the node was #emph[#strong[busy]]\. #struck[Executor memory] was not the cause\; #marked[the partition was]\. The fix touched #icode("spark.sql.adaptive") only and took #imath("S = n_{max}/\\bar n") from 76 to 3\. Background is in Adaptive Query Execution #tag("spark"), and every threshold is in the #link-note("https://spark.apache.org/docs/latest/sql-performance-tuning.html")[tuning guide]#note-sep()#note("mdpdf-fn-2")[Ordinary footnotes and link footnotes share one numbering\.], with defaults for 3\.5\. Hidden

#sec-heading(2, num: none, keep: true, toc: [Lists and tasks])[Lists and tasks]

#bullet-list(([Shuffle read size

#bullet-list(([per task, from the task table], [per stage, from the summary],))], [Spill to disk],))

#num-list(depth: 0, start: 1, ([Measure the ratio], [Try the cheapest fix

#num-list(depth: 1, start: 1, ([AQE skew join], [broadcast],))], [Measure again],))

#task-list(((done: true, body: [Ratio measured on a 1% sample]), (done: false, body: [Fix applied

#task-list(((done: true, body: [AQE skew join enabled]),))]),))

#quote-block[
A stage is only as fast as its slowest task\. Every tuning guide says so, and every incident review finds it out again\.

#quote-block[
Nested quotes add a rule\.
]
]

#sec-heading(2, num: none, keep: true, toc: [Blocks])[Blocks]

#note-embed("Spark shuffle basics › Exchange")[
An exchange is the boundary between two stages\. Every row is hashed on the shuffle key and written to the partition that hash selects, so rows with the same key always meet on the same executor\.

#sec-heading(4, num: none, keep: false)[Why it costs]

Rows cross the network\.
]

#missing-ref("Missing note")

#code-block(1, "def skew_ratio(sizes):\n    # largest partition over the mean\n    return max(sizes) / (sum(sizes) / len(sizes))", lang: "python", label: "Python", title: "skew.py", cont: ())

#code-block(2, "def skew_report(df, key, partitions=200):\n    sizes = df.repartition(partitions,\n      key).groupBy(F.spark_partition_id().alias(\"pid\")).count()\n    a = 1\n    b = 2\n    c = 3\n    d = 4\n    e = 5\n    f = 6\n    g = 7\n    h = 8\n    i = 9\n    j = 10\n    k = 11\n    return sizes", lang: "pyspark", label: "PySpark", title: "skew_report.py", cont: ((3, 4),))

#code-block(3, "plain block, no strip", lang: none, label: none, title: none, cont: ())

#md-table(("left", "right", "right", "right",), (42.1, 45.5, 25.3, 23.4,), (([Partition], [Rows], [Share], [Spill],), ([#strong[117]], [9,120,400], [38\.0%], [9\.1 GB],), ([#strong[116]], [118,900], [0\.5%], [0],), ([Median], [119,050], [0\.5%], [0],),), words: ((("l", "Partition"), ("t", "Median")), (("l", "Rows"), ("t", "9,120,400")), (("l", "Share"), ("t", "38.0%")), (("l", "Spill"), ("t", "9.1")),), can-flip: true)

#display-math("S = \\frac{\\max_i n_i}{\\bar n}")

#figure-image(1, read("/attachments/spark-ui.png", encoding: none), width-px: 320, caption: [Task table in the Spark UI, sorted by shuffle read size\.])

#figure-image(2, read("/attachments/spark-ui.png", encoding: none), width-px: 200, caption: none)

#file-ref("recording.mp3")

#sec-heading(2, num: none, keep: true, toc: [Callouts])[Callouts]

#callout("neutral", "Note", title: none, folded: false, depth: 0)[
AQE needs Spark 3\.0 or later\. Splitting skewed join partitions needs 3\.2\.
]

#callout("accent", "Question", title: [Is the key really hot?], folded: false, depth: 0)[
Group by the key and sort by count before you change any configuration\.
]

#callout("failure", "Bug", title: none, folded: false, depth: 0)[
#icode("spark_partition_id()") reports the input partition if it runs before the repartition\.
]

#callout("inverted", "Error", title: none, folded: false, depth: 0)[
Salting changes results for aggregates that can't be combined, such as exact #icode("percentile")s\.
]

#callout("accent", "Faq", title: [Why does AQE skip broadcast joins?], folded: true, depth: 0)[

]

#callout("neutral", "Example", title: none, folded: false, depth: 0)[
Run the report on March orders first\; it's the month with the worst skew\.

#callout("neutral", "Info", title: none, folded: false, depth: 1)[
March includes the spring sale, when one reseller places a third of all orders\.
]
]

#margin-note[
In the default layout a margin note sets as a quiet aside\.
]

#hrule()

Final paragraph after the rule\.
