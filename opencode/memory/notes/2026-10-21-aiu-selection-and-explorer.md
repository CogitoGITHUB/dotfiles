# The multiplexer's selection and the editor's explorer (2026-10-21)

One job: what landed after the Git integration, and the phone gotchas that cost time.

## What landed (commits `e8a35fe6`, `d9dc79a8`)

- The multiplexer's selection: `v` opens it (`Mode::Select`), the arrows move the point,
  `w b`/`w f` move by word, `m` pushes a mark on a ring, `M` pops it, `y` copies the region
  into the client's own ring, `Y` copies the line, `s` sends the region to the agent in the
  bundle, `p o` opens the agent beside the pane, escape leaves and does nothing.
  New file `multiplexer/src/client/select.rs` (6 tests). Decision D-020.
- The editor's keymap explorer: `src/dashboard/explorer.rkt` draws the panel from the
  editor's own tables; `space ?` opens it; the gate stage `explorer-check` holds the line.
- The editor's Git bar (the branch, the file's state, the counts) and the three named
  comparisons (`unstaged`, `staged`, `all`).
- The third television channel `tm-sessions` (the live sessions of the multiplexer).

## Gotchas that cost time

- The keymap's `hit()` prefers an exact match: a one-byte `Escape` binding kills the arrow
  keys (`\x1b[D`), because the first byte of the sequence matches exactly. The escape is now
  the byte stream's rule (the screen reads whole keys), not a binding.
- The mode line is cut at the right edge: a long hint hides the message. The message now
  stands next to the mode name.
- A fresh client knows no pane text: the holder's state now carries each pane's recent
  words (`pane_log_tail`), and the client shows them.
- In Racket, a `define` that holds a list is not a function: `(define x (for/list ...))`
  then `(x)` fails with "not a procedure, given: '()" when the list is empty.
- A gate stage ends with `(module+ main (main))`; a bare top-level `(main)` misbehaves.
- `command-names` is a snapshot taken when `commands.rkt` loads: a command added later (the
  explorer's own) is missing from it. Read `(hash-keys commands)` when the live table matters.
