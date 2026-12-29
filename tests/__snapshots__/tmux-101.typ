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
#let chrome = (locator: [Lesson 05], series: [Developer Foundations], author: none, watermark: none, logo: "PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTMgMmgyLjgwMHY3SDN6Jy8+PC9nPjxnIGZpbGw9IiM2RjU1NDciPjxwYXRoIGQ9J00zIDEwLjcwMGgyLjgwMHYzLjIwMEgzeicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc0LjQwMCcgY3k9JzE3JyByPScxLjUwMCcvPjwvZz48ZyBmaWxsPSIjNkY1NTQ3Ij48cGF0aCBkPSdNOC4xMDAgNWgyLjgwMHYzLjIwMEg4LjEwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTguMTAwIDkuOTAwaDIuODAwdjguNjAwSDguMTAweicvPjwvZz48ZyBmaWxsPSIjMzk3QTlBIj48Y2lyY2xlIGN4PSc5LjUwMCcgY3k9JzIxLjUwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCAyaDIuODAwdjUuMjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTEzLjIwMCA4LjkwMGgyLjgwMHYyLjYwMGgtMi44MDB6Jy8+PC9nPjxnIGZpbGw9IiMzOTdBOUEiPjxjaXJjbGUgY3g9JzE0LjYwMCcgY3k9JzE0LjcwMCcgcj0nMS41MDAnLz48L2c+PGcgZmlsbD0iIzZGNTU0NyI+PHBhdGggZD0nTTE4LjMwMCA0aDIuODAwdjkuNjAwaC0yLjgwMHonLz48L2c+PGcgZmlsbD0iIzM5N0E5QSI+PGNpcmNsZSBjeD0nMTkuNzAwJyBjeT0nMTYuODAwJyByPScxLjUwMCcvPjwvZz48L3N2Zz4=", logo-format: "svg", logo-kind: "mark", cover: false)
#let (mdpdf, title-block, sec-heading, step-body, bullet-list, num-list, task-list, icode, imath, marked, struck, tag, url-text, link-note, note, inline-image, cell-image, missing-ref, file-ref, callout, code-block, md-table, figure-image, figure-diagram, display-math, quote-block, hrule, note-embed, margin-note, lesson-row, lesson-qa, summary-row, note-again, note-sep, lead-in, signature, ref-target, xref, anchor, jump, orient, kbd, uline, toc, cover-page) = make(theme, chrome: chrome)
#show: mdpdf
#title-block([tmux 101: keep terminal tasks running], subtitle: none, date: none)

#lesson-row(id: 1, run: [Objective], head-toc: [Objective], level: 2, num: none, head: [Objective], cues: ())[
Learn how to keep terminal tasks running in the background\.
]

#lesson-row(id: 2, head-toc: [Assumed], level: 3, num: none, head: [Assumed], cues: ())[
#bullet-list(([Terminal user], [Browser \(e\.g\. Chrome) user], [Programming basics], [tmux installed: #icode("tmux -V") prints a version\. On macOS, #icode("brew install tmux")\; on Linux, your package manager \(#icode("sudo apt install tmux"))\; on Windows, run it inside WSL\.],))
]

#lesson-row(id: 3, run: [Client\-server 101], head-toc: [Client\-server 101], level: 2, num: none, head: [Client\-server 101], cues: ())[
You enter a restaurant and sit at a table\. You want something to eat, but you cannot go into the kitchen and make it yourself\. So you look at the menu and make a #emph[request]\. The kitchen holds all the ingredients\. It waits for the request, prepares the #emph[response], and sends it back\. You are the client\; the kitchen is the server\.

In networking, your web browser \(Chrome, Firefox, etc\.) is the client asking for data\. A remote machine in a data centre is the server: it processes the request and sends data back\.

The big advantage of this pattern is that the two sides are decoupled\. For instance, closing the browser tab where you started a Foundry dataset build doesn’t kill the build\. The build runs on a server\.
]

#lesson-row(id: 4, run: [So, why care?], head-toc: [So, why care?], level: 2, num: none, head: [So, why care?], cues: ())[
Your terminal is not decoupled\. In a normal terminal, closing the window kills everything running inside it\.

#lead-in[tmux \(terminal multiplexer) brings the client\-server pattern to your terminal:]

#bullet-list(([#strong[tmux server:] a background process that runs your programs and holds your shells\.], [#strong[tmux client:] the terminal window on your screen, acting purely as a viewer\.],))

Closing your terminal window only kills the viewer \(the client)\. The tmux server keeps your programs running in the background, and you can reconnect later\.

#lead-in[The main advantage is #strong[persistence]\. Your work survives:]

#bullet-list(([closing a terminal window by accident, or the terminal app crashing], [a dropped SSH connection to a remote machine: the program keeps running on that machine, and you reattach when you reconnect],))

#callout("warning", "Warning", title: [What tmux does not survive], folded: false, depth: 0)[
The tmux server is still a process on the machine\. A restart or shutdown, including one forced by an OS update, kills it along with everything inside it\.
]
]

#lesson-row(id: 5, run: [Core concepts], head-toc: [Core concepts], level: 2, num: none, head: [Core concepts], cues: ())[
#lead-in[tmux runs inside your terminal, so normal keypresses go to your shell \(bash, zsh)\. To send a command to tmux instead, press the #strong[prefix key] first: #icode("Ctrl+b")\. Press #icode("Ctrl+b"), let go, then press the command key\.]

#md-table(("left", "left", "left",), (40.5, 55.7, 35.4,), (([Concept], [Meaning], [How],), ([#strong[Session]], [The overall workspace\. It is what stays alive in the background\.], [#icode("tmux new -s name")],), ([#strong[Window]], [A full screen inside a session, like a browser tab\. The status bar at the bottom lists your windows\.], [#icode("Ctrl+b"), then #icode("c")],), ([#strong[Pane]], [A split section within a window, like splitting a browser tab into side\-by\-side views\.], [#icode("Ctrl+b"), then #icode("%") or #icode("\"")],), ([#strong[Move between panes]], [Put your cursor in another pane\.], [#icode("Ctrl+b"), then an arrow key],), ([#strong[Detach]], [Disconnect from a session without killing it\.], [#icode("Ctrl+b"), then #icode("d")],), ([#strong[List sessions]], [See which sessions are running, and their names\.], [#icode("tmux ls")],), ([#strong[Attach]], [Reconnect to a running session\.], [#icode("tmux attach -t name")],),), words: ((("l", "Concept"), ("t", "sessions")), (("l", "Meaning"), ("t", "background.")), (("l", "How"), ("m", "attach"), ("t", "Ctrl+b,")),), can-flip: false)

Every #icode("Ctrl+b") shortcut also has a typed form: press #icode("Ctrl+b"), then #icode(":"), and type the command \(for example, #icode("split-window -h"))\. The steps below list both\.
]

#lesson-row(id: 6, run: [Hands on], head-toc: [Hands on], level: 2, num: none, head: [Hands on], cues: ())[
#strong[Goal:] Build a multi\-window, multi\-pane tmux session, then prove it keeps running after you close the terminal\.
]

#lesson-row(id: 7, head-toc: [1\. Create a named session], level: 3, num: "1", head: [Create a named session], cues: ())[
#bullet-list(([#icode("tmux new -s work")], [This is your #strong[session]: the workspace that lives in the background\.],))
]

#lesson-row(id: 8, head-toc: [2\. Start something that keeps running], level: 3, num: "2", head: [Start something that keeps running], cues: ())[
#bullet-list(([#icode("while true; do date; sleep 1; done")], [The time prints once a second\. You will use it later to check whether the session kept running while you were away\.],))
]

#lesson-row(id: 9, head-toc: [3\. Split into left and right], level: 3, num: "3", head: [Split into left and right], cues: ())[
#bullet-list(([#icode("Ctrl+b"), then #icode("%")], [You now have two #strong[panes]\. Your cursor is in the new one on the right, and the clock keeps ticking on the left\.], [#emph[Alternative:] #icode("Ctrl+b"), then #icode(":"), and type #icode("split-window -h")],))
]

#lesson-row(id: 10, head-toc: [4\. Split the right pane into top and bottom], level: 3, num: "4", head: [Split the right pane into top and bottom], cues: ())[
#bullet-list(([#icode("Ctrl+b"), then #icode("\"")], [Three panes\. Your layout is complete\.], [Try #icode("Ctrl+b"), then an arrow key, to move between panes\.], [#emph[Alternative:] #icode("Ctrl+b"), then #icode(":"), and type #icode("split-window -v")],))
]

#lesson-row(id: 11, head-toc: [5\. Create a second window], level: 3, num: "5", head: [Create a second window], cues: ())[
#bullet-list(([#icode("Ctrl+b"), then #icode("c")], [A fresh full screen, like opening a new browser tab inside your session\. The status bar now shows two windows: #icode("0") and #icode("1")\.], [#emph[Alternative:] #icode("Ctrl+b"), then #icode(":"), and type #icode("new-window")],))
]

#lesson-row(id: 12, head-toc: [6\. Switch back to your first window], level: 3, num: "6", head: [Switch back to your first window], cues: ())[
#bullet-list(([#icode("Ctrl+b"), then #icode("p") \(for previous)], [Your three\-pane layout is still there\.], [#emph[Alternative:] #icode("Ctrl+b"), then #icode(":"), and type #icode("select-window -t 0")],))
]

#lesson-row(id: 13, head-toc: [7\. Detach from the session], level: 3, num: "7", head: [Detach from the session], cues: ())[
#bullet-list(([#icode("Ctrl+b"), then #icode("d")], [You are back in your normal terminal\. The #strong[server] keeps everything alive\.], [#emph[Alternative:] #icode("Ctrl+b"), then #icode(":"), and type #icode("detach")],))
]

#lesson-row(id: 14, head-toc: [8\. Close the terminal window], level: 3, num: "8", head: [Close the terminal window], cues: ())[
#bullet-list(([Quit the terminal window completely\. Wait a few seconds\.], [Open a new terminal window and run #icode("tmux ls")\. You should see #icode("work") listed\.],))
]

#lesson-row(id: 15, head-toc: [9\. Reattach], level: 3, num: "9", head: [Reattach], cues: ())[
#bullet-list(([#icode("tmux attach -t work")], [Both windows, all three panes, exactly as you left them\. The clock kept printing the whole time, with no gap in the timestamps\.],))
]

#lesson-row(id: 16, head-toc: [10\. Clean up], level: 3, num: "10", head: [Clean up], cues: ())[
#bullet-list(([#icode("tmux kill-session -t work")], [Sessions stay alive until you end them, so close the ones you no longer need\. Typing #icode("exit") in every pane also ends the session\.],))
]

#lesson-row(id: 17, run: [Knowledge check], head-toc: [Knowledge check], level: 2, num: none, head: [Knowledge check], cues: ())[

]

#lesson-qa(id: 18, "1", "Answer", [
Nothing\. The tmux server is a local process, so Wi\-Fi is irrelevant\. Your program keeps running\.
])[
You are running a Python program on your laptop through tmux, and your laptop loses Wi\-Fi\. What happens to the program?
]

#lesson-qa(id: 19, "2", "Answer", [
It keeps running\. The tmux server runs on the remote machine\; only your SSH connection \(the client side) dropped\. SSH back in and run #icode("tmux attach") to see it\.
])[
You connect to a remote server over SSH, start a long job inside tmux, and your Wi\-Fi drops\. What happens to the job?
]

#lesson-qa(id: 20, "3", "Answer", [
tmux runs inside your terminal alongside your shell\. Without a prefix, it cannot tell its own commands apart from normal keypresses meant for bash or zsh\.
])[
Why is the prefix key necessary?
]

#lesson-qa(id: 21, "4", "Answer", [
No\. Closing the terminal kills the client \(the viewer)\. The tmux server and your session keep running in the background\.
])[
You close your terminal without detaching first\. Is your session dead?
]

#lesson-qa(id: 22, "5", "Answer", [
Run #icode("tmux ls")\. It lists every running session by name\.
])[
You come back after a weekend and cannot remember what you named your session\. How do you find it?
]

#lesson-qa(id: 23, "6", "Answer", [
It is gone\. The tmux client and server both run as processes on the machine, and shutting down kills every process\.
])[
What happens to the tmux session when your machine is switched off?
]
