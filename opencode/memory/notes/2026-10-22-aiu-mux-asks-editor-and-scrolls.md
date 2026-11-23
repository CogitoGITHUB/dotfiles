# 2026-10-22 — the multiplexer asks the editor, the page keys scroll, the tier-1 checklist tells the truth

## Landed and pushed (mux gate green at 8 stages; cargo test green; 46 + 17 + 18 tests)
- `7343c416` mux asks the editor for what it owns (TODO 16, D-028): the holder spawns the editor's own
  MCP server and asks the read-only `dashboard` capability over the editor's own wire; the answer is the
  editor's own words. The command is given at run time (`--editor-mcp-arg`, one word at a time) so no Rust
  file names a `.rkt` path. Proof: `tools/editor-probe/probe.nu`, six checks; the ask takes ~10 s here.
- `69056e2a` the page keys scroll, and the pick restarts over the fresh text (TODO 18, D-029): the wheel is
  refused, so PageUp/PageDown scroll the focused pane's view by one page; the pick's marks are dropped.
  Proof: `tools/screen-probe/probe.nu`, 47 checks; plus three unit tests in `screen.rs`.
- `3af5af04` the tier-1 checklist records every item's state honestly (TODO 12): twenty files with their
  hash, the index's state words, and the open ones named in `checklist/DONE-LINE.org`.

## What is owed, and it is not the multiplexer's
- The editor's own halves: its items 4, 6, 10, 12 and 20 (the routing walk with the editor inside a pane,
  the walk inside a live session, the live config reload, the workspace join, the plugin that hosts the
  notation). The owner's deletion of the shared checklist is the owner's to make.

## Gotchas that cost time
- nu's `str replace` is a regex by default and the replacement is a capture-group reference: a literal `(` in
  the replacement became a group. Use a literal replace, or `--no-expand`.
- `str replace` replaces one occurrence unless `--all`; `let mut` is not a keyword in nu 0.116.
- The editor's MCP answer: `result.content[0].text` is the envelope as JSON, and its `data.text` holds the
  editor's own words.
- The tm's client keeps the pane's scroll offset per pane across the state updates, and the drawn window and
  the pick's window are one function — so a line on the screen is a line that can be picked.
