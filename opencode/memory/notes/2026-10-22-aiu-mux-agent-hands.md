# 2026-10-22 — the mux gets the agent's hands; the plan files go

## What landed
- `589cc315` — the lists are true; the agent's hands are on both lists (mux TODO 23, editor TODO 26).
- `c04427b6` — the mux `plan/` directory is deleted (18 files); every name now points at `multiplexer/INDEX.org`.
- `64f6cf88` — the agent's hands (D-030): the agent sends the owner's own command-line words
  (`tab new`, `pane new`, `scroll up`, `copy PANE FIRST LAST`, `paste PANE`, `paste agent`, `focus PANE`),
  the screen runs them, the holder checks the human's token itself. New MCP tools:
  `multiplexer_control` (mutates) and `multiplexer_view` (read). New files:
  `multiplexer/src/client/control.rs`, `tools/control-probe/probe.nu`.
- `6a6c6bdf` — the tree is clean: the four empty area stubs (architecture/, decisions/, dev-mode/, ui/) are gone,
  the handoff is true, the list says it is done.

## How the agent's hands work (for a fresh session)
MCP tool → holder op `control`/`view` → the holder relays to the attached screen (the screen attaches with
`"role": "screen"`) → the screen runs the words → it asks the holder for the state → the screen answers
`control-result` → the holder answers the agent. The holder keeps `pending` (id → requester fd).
The holder's token: `AIU_MULTIPLEXER_TOKEN`, else `<session-dir>/token`, else `<sessions-dir>/token`.

## Gotchas that cost time
- Nu 0.116 `to json` prints several lines → build JSON arrays by hand; only `$(...)` interpolates in a Nu
  string (a bare `$name` stays literal).
- A screen that must stay attached needs a pipe that is never closed: a fifo nothing writes to.
- `pkill -f "pattern"` kills the calling shell when the pattern is in its own command line → use `pkill -x`.

## Next
The text editor, in its own session: its item 26 (the agent's hands on the editor), item 18 (the agent opens
beside the editor), item 20 (the workspace join), item 24 (the config reloaded live).
