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
#let chrome = (locator: [Spark \/ Performance], series: [Data Engineering Notes], author: none, watermark: none, logo: "PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTMgMmgyLjgwMHY3SDN6Jy8+PC9nPjxnIGZpbGw9IiM2RjU1NDciPjxwYXRoIGQ9J00zIDEwLjcwMGgyLjgwMHYzLjIwMEgzeicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc0LjQwMCcgY3k9JzE3JyByPScxLjUwMCcvPjwvZz48ZyBmaWxsPSIjNkY1NTQ3Ij48cGF0aCBkPSdNOC4xMDAgNWgyLjgwMHYzLjIwMEg4LjEwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTguMTAwIDkuOTAwaDIuODAwdjguNjAwSDguMTAweicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc5LjUwMCcgY3k9JzIxLjUwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCAyaDIuODAwdjUuMjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCA4LjkwMGgyLjgwMHYyLjYwMGgtMi44MDB6Jy8+PC9nPjxnIGZpbGw9IiMzOTdBOUEiPjxjaXJjbGUgY3g9JzE0LjYwMCcgY3k9JzE0LjcwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTE4LjMwMCA0aDIuODAwdjkuNjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzM5N0E5QSI+PGNpcmNsZSBjeD0nMTkuNzAwJyBjeT0nMTYuODAwJyByPScxLjUwMCcvPjwvZz48L3N2Zz4=", logo-format: "svg", logo-kind: "mark", cover: false)
#let (mdpdf, title-block, sec-heading, step-body, bullet-list, num-list, task-list, icode, imath, marked, struck, tag, url-text, link-note, note, inline-image, cell-image, missing-ref, file-ref, callout, code-block, md-table, figure-image, figure-diagram, display-math, quote-block, hrule, note-embed, margin-note, lesson-row, lesson-qa, summary-row, note-again, note-sep, lead-in, signature, ref-target, xref, anchor, jump, orient, kbd, uline, toc, cover-page) = make(theme, chrome: chrome)
#show: mdpdf
#title-block([Partition skew in Spark], subtitle: [Why one task runs for forty minutes while the other 199 finish in seconds], date: none)

A Spark stage is only as fast as its slowest task\. When one key owns a large share of the rows, the shuffle sends all of them to the same partition, and one executor does the work the cluster was meant to share\. This note collects how I spot skew, how I measure it, and the three fixes I reach for, in the order I try them\.

#callout("neutral", "Note", title: none, folded: false, depth: 0)[
Everything here assumes Spark 3\.4 or later with Adaptive Query Execution switched on\. On older versions, skip straight to salting\.
]

#sec-heading(2, num: none, keep: true, toc: [How skew shows up])[How skew shows up]

The first sign is usually the progress bar: 199 of 200 tasks done and one still running\. #marked[The task that's left isn't slow because its machine is slow]\; it is slow because it was handed far more data than its neighbours\.

#sec-heading(3, num: none, keep: true, toc: [In the Spark UI])[In the Spark UI]

#bullet-list(([Sort the stage's task table by #strong[Shuffle Read Size], not by duration\. Duration also catches GC pauses and slow nodes\.], [Compare the max to the median in the summary metrics\. A ratio above 5 is worth a look\; above 20 is skew\.], [Check #strong[Spill \(Disk)]\. A skewed task almost always spills, because its partition no longer fits in execution memory\.],))

#figure-image(1, read("/images/partition-skew.png", encoding: none), width-px: 1881, caption: [Rows per shuffle partition after #icode("groupBy(\"customer_id\")") on the March orders table\. One partition holds 38% of all rows\.])

#sec-heading(3, num: none, keep: true, toc: [Measuring it])[Measuring it]

I track one number, the skew ratio: the largest partition divided by the mean partition\. It turns "that task looks slow" into something I can compare before and after a fix\.

#display-math("S = \\frac{\\max_i n_i}{\\bar{n}}")

where #imath("n_i") is the row count of partition #imath("i") and #imath("\\bar{n}") the mean over all partitions\. A perfectly balanced shuffle has #imath("S = 1")\. The orders table in Fig\. 1 sits at #imath("S = 76")\.

#code-block(1, "from pyspark.sql import functions as F\n\ndef skew_ratio(df, key, partitions=200):\n    sizes = (df.repartition(partitions, key)\n               .groupBy(F.spark_partition_id().alias(\"pid\"))\n               .count())\n    row = sizes.agg(F.max(\"count\").alias(\"max\"),\n                    F.avg(\"count\").alias(\"mean\")).first()\n    return row[\"max\"] / row[\"mean\"]", lang: "pyspark", label: "PySpark", title: "skew_report.py", cont: ())

Run it on a sample first\. On the full table it triggers the same shuffle you are trying to diagnose\.

#callout("warning", "Warning", title: none, folded: false, depth: 0)[
#icode("spark_partition_id()") reports the partitioning at the moment it runs\. Call it after the repartition, or every row reports the partition it was read from\.
]

#md-table(("left", "left", "left", "left",), (45.5, 65.8, 40.5, 35.4,), (([Fix], [Applies to], [Cost], [Change],), ([#strong[AQE skew join]], [sort\-merge joins], [none], [3 config keys],), ([#strong[Broadcast]], [small side \< 100 MB], [executor memory], [1 hint],), ([#strong[Salting]], [aggregations, joins], [1 extra shuffle], [query rewrite],),), words: ((("l", "Fix"), ("t", "Broadcast")), (("l", "Applies"), ("t", "aggregations,")), (("l", "Cost"), ("t", "executor")), (("l", "Change"), ("t", "rewrite")),), can-flip: true, pre: [
#sec-heading(2, num: none, keep: true, toc: [Three fixes, in order])[Three fixes, in order]

#lead-in[Each fix costs more than the one before it, so I try them in this order and stop at the first one that brings #imath("S") under 5\.]
])

#sec-heading(3, num: "1", keep: true, toc: [1\. Let AQE split the partition])[Let AQE split the partition]

#step-body[
Adaptive Query Execution can spot a skewed partition at runtime and split it into several smaller tasks\. It only does this for sort\-merge joins, and only when the partition is both five times the median and larger than 256 MB\.#note("mdpdf-fn-1")[Both thresholds are configurable\; the defaults quoted here are from Spark 3\.5\. Joins with a broadcast side are never split, because they have no skewed shuffle to split\.]

#code-block(2, "spark.sql.adaptive.enabled                                   true\nspark.sql.adaptive.skewJoin.enabled                          true\nspark.sql.adaptive.skewJoin.skewedPartitionFactor            5\nspark.sql.adaptive.skewJoin.skewedPartitionThresholdInBytes  256m", lang: "conf", label: "Conf", title: "spark-defaults.conf", cont: ())
]

#sec-heading(3, num: "2", keep: true, toc: [2\. Broadcast the small side])[Broadcast the small side]

#step-body[
If the other side of the join is small, skip the shuffle altogether\. A broadcast join copies the small table to every executor, so the hot key never has to move\. #marked[This is the cheapest fix when it applies], and it applies more often than you'd expect: dimension tables are usually small\.

#code-block(3, "orders.join(F.broadcast(customers), \"customer_id\")", lang: none, label: none, title: none, cont: ())
]

#sec-heading(3, num: "3", keep: true, toc: [3\. Salt the hot key])[Salt the hot key]

#step-body[
Salting appends a random number to the key, so one hot key becomes sixteen smaller ones\. You then aggregate twice: first on the salted key, which spreads the work, then on the original key, which combines the partial results\.

#code-block(4, "---\ntitle: Two-pass aggregation with a salted key. The first shuffle spreads the\n  hot key over sixteen partitions; the second combines at most sixteen rows\n  per key.\n---\nflowchart LR\n    O[orders<br>24 M rows] -->|salt| S[salted<br>key + 0–15] -->|shuffle 1|\n      P[partial<br>≤ 16 per key] -->|shuffle 2| T[totals<br>1 per\n      key]:::accent", lang: "text", label: "Mermaid", title: none, cont: ((3, 0), (4, 0), (8, 4), (9, 4)))

#code-block(5, "SALT = 16  # pieces per hot key\n\nsalted = orders.withColumn(\"salt\", (F.rand() * SALT).cast(\"int\"))\n\npartial = (salted.groupBy(\"customer_id\", \"salt\")\n                 .agg(F.sum(\"amount\").alias(\"amount\")))\n\ntotals = (partial.groupBy(\"customer_id\")\n                 .agg(F.sum(\"amount\").alias(\"amount\")))", lang: "pyspark", label: "PySpark", title: "salted_totals.py", cont: ())

#callout("accent", "Tip", title: [Pick the salt from the data], folded: false, depth: 0)[
Sixteen is a guess\. Divide the hot key's row count by the median partition size and round up\; that's how many pieces it needs to look like everyone else\.
]

#callout("inverted", "Danger", title: none, folded: false, depth: 0)[
Two\-pass salting only works for aggregates you can combine\. #icode("sum"), #icode("count"), #icode("min") and #icode("max") survive it\. #icode("avg") does not unless you carry sum and count separately, and exact percentiles do not survive at all\.
]
]

#sec-heading(2, num: none, keep: true, toc: [Before shipping a fix])[Before shipping a fix]

#task-list(((done: true, body: [Skew ratio measured on a 1% sample]), (done: true, body: [AQE skew join enabled in the job config]), (done: false, body: [Broadcast threshold checked against the size of #icode("customers")]), (done: false, body: [Salted totals compared with unsalted totals on one day of data]), (done: false, body: [Stage re\-run, slowest task within 3× the median]),))

#sec-heading(2, num: none, keep: true, toc: [Related])[Related]

Spark shuffle basics, Adaptive Query Execution, and Join strategies in Spark SQL\.
