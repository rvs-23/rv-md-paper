---
title: A guitar app that knows when to stop
subtitle: Diagrams, charts and code on two or three pages
date: 2026-12-28
locator: Projects
series: Notes
author: Neo
---

Neo practises every evening and gets worse after forty minutes. The app should notice before Neo does. This note shows how it works, and ==the one number it watches is wrong notes per minute==. The idea comes from [spaced practice](https://en.wikipedia.org/wiki/Spaced_repetition).

## 1. How a session runs

The app listens, counts and decides. Only one step needs the internet.

```mermaid
---
title: From a note on the guitar to a pause on the screen
---
flowchart LR
  mic[Microphone] --> pitch[Find the note]
  pitch --> check{Right note?}
  check -- yes --> count[Count it]
  check -- no --> wrong[Count a mistake]:::accent
  count --> rate[Mistakes per minute]
  wrong --> rate
  rate --> pause[Suggest a pause]
```

```mermaid
---
title: Who talks to whom
---
sequenceDiagram
  participant N as Neo
  participant A as App
  participant S as Server
  N->>A: plays a scale
  A->>A: finds 48 notes
  A->>S: sends the counts
  S-->>A: best pause: 25 min
  A-->>N: shows a timer
```

## 2. What the numbers say

Mistakes stay low for half an hour, and then they double.

```mermaid
---
title: Wrong notes per minute in one evening
---
xychart-beta
  x-axis ["0", "10", "20", "30", "40", "50", "60"]
  y-axis "Wrong notes" 0 --> 14
  bar [3, 2, 3, 4, 8, 11, 13]
```

```mermaid
---
title: The same evening as a line
---
xychart-beta
  x-axis "Minutes" 0 --> 60
  y-axis "Wrong notes" 0 --> 14
  line [3, 2, 3, 4, 8, 11, 13]
```

```mermaid
---
title: Where the hour goes
---
pie showData
  "Scales" : 25
  "Songs" : 20
  "Tuning" : 10
  "Looking for the pick" : 5
```

| Minutes | Notes played | Wrong | Per minute |
|---|---|---|---|
| 0 to 20 | 960 | 50 | 2.5 |
| 20 to 40 | 910 | 120 | 6.0 |
| 40 to 60 | 850 | 240 | 12.0 |

## 3. The code

The rule is short enough to read aloud.

```py title="pause.py"
from dataclasses import dataclass

@dataclass
class Minute:
    played: int
    wrong: int

def needs_pause(minutes: list[Minute], limit: float = 0.1) -> bool:
    """True when the last five minutes went badly."""
    recent = minutes[-5:]
    played = sum(m.played for m in recent)
    wrong = sum(m.wrong for m in recent)
    return played > 0 and wrong / played > limit  # 10 wrong in 100
```

```ts title="timer.ts"
export function label(seconds: number): string {
  const minutes = Math.floor(seconds / 60);
  return minutes === 0 ? "Pause now" : `Pause in ${minutes} min`;
}
```

```sql
SELECT day, SUM(wrong) * 1.0 / SUM(played) AS mistakes
FROM sessions
WHERE player = 'neo'
GROUP BY day
ORDER BY day;
```

> [!tip] Try it with a metronome
> Start at 60 beats and set `limit` to `0.05`.

> [!warning] It can't hear chords yet
> Six strings at once count as one wrong note.

## 4. What comes next

```mermaid
---
title: The plan for January
---
gantt
  dateFormat YYYY-MM-DD
  axisFormat %d %b
  section App
  Hear chords     :a1, 2027-01-04, 10d
  Better timer    :a2, after a1, 5d
  section Test
  Play every day  :b1, 2027-01-08, 14d
```

1. Record ten evenings.
2. Compare them with what Neo felt.
3. Change the limit, once.
