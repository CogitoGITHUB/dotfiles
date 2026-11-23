# AIU EDITOR: view-first screen, exact cursor, edge scrolling (2026-10-28)

- `drawing/screen.rkt`: `point-line` now counts newlines over the UTF-8 BYTES
  (old `string-split` dropped the trailing empty piece, so every line start
  reported one line up and the cursor was drawn on the previous line).
  `paint` takes `top` (first visible line) and `cursor?`; the mode line is
  pinned to the last row; rows pad with blanks; the view has no cursor.
- `entry/live.rkt`: opens in the **visual** layer = view of the page
  (`render-of`, markers gone, no cursor). `space w` enters write; the write
  layer shows raw text with the cursor on the point. Viewport box scrolls only
  when the point leaves the window (`viewport-top`). Mode line reports the
  point in the view too, so arrows give feedback.
- `routes/keymaps.rkt`: `escape` -> `visual-mode` in all three layers. README's
  "no escape" line amended: no modifier CHORD; escape is a plain key.
- Proof (pty, 80x24): view first line `Default page: ...`, cursor hidden;
  `space w` -> raw `title start`, cursor 1;1; typed `XY` at line 3 -> file has
  `XYtags:`; escape -> view, cursor hidden, mode line `3:2`. Gate green 17/17.
- The owner committed the backspace fix in the `update` commits (HEAD 7e992399).
- Gate was red once: the AIU NOTATION starter pages changed 2026-10-28 08:52
  and use `answer` blocks; the hot path binary was stale. Rebuilding the hot
  path (`cargo build ... --target-dir /tmp/editor-target`) fixed `notation-check`.
- `aiutd` is the launcher (`/usr/local/bin/aiutd`); the owner's
  `/root/home/shape/untitled.aiu` is clean starter content.
- 2026-10-28 (second pass, owner: "screen breaks when it tells me the point"):
  `clear-screen` was `\x1b[2J` only, so every frame after the first printed
  from wherever the cursor was (the point, or a printed answer) and the screen
  shifted. It is now `\x1b[2J\x1b[H`. The live session prints NO command
  answers (`point=`, `layer:`, `bytes=` are gone); the paint is the answer.
  Verified on a pty: 12 frames, every one homed, no chatter, 23 text rows +
  mode line on row 24, gate green 17/17.
- 2026-10-28 (third pass, owner: "i cant start type i dont have a cursor"):
  a text key in the VISUAL/SELECT layer now starts the write layer and types
  itself (`act-on`, `live.rkt`); `space` stays the trigger there. Proved on a
  pty: open view -> type `abc` -> mode `write`, cursor (1,3), file `abc...`;
  `\rhello` -> `abc\nhello...`; escape -> view, cursor hidden. Gate 17/17.
  The owner's `untitled.aiu` is full of stray letters; delete it and `aiutd`
  recreates it from `AIU NOTATION/types/default.aiu`.
