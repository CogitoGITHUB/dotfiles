# 2026-10-21 — the AIU workspace join, the mode-line levels, the hot-reload TODO

## What landed (pushed)
- `b785b72b` mux: the workspace engine joins the multiplexer (holder seam `src/holder/workspace.rs`,
  client panel `src/client/workspace.rs`, key group `w`, the mode line names `ws:`/`pr:`,
  D-021, TODO item 16 PARTLY DONE; the screen probe 36 checks).
- `5c1f1ccb` mux: the mode line is rows and the levels say how many (D-022, TODO item 22 DONE,
  probe 41 checks). `l` hides one level, `L` shows one more; level 0 = no furniture at all.
- `29396a76` todo: the config is reloaded live, in the dev-mode work of both
  (mux TODO item 7, editor TODO item 24, checklist item 10).

## What is in the tree but NOT committed
- The editor's levels (uncommitted): `pieces.rkt` (the piece gains a level, `pieces-at`),
  `dashboard.rkt` (`piece-content` takes the level, `modeline` is rows),
  `dispatch.rkt` (`dashboard-verb` takes the level, `dashboard-level`),
  `commands.rkt` (the session keeps the level, `level-down`/`level-up`),
  `keymaps.rkt` (`space d` / `space u`), `gate/dashboard-check.rkt` (the level faults).
  The editor's gate was still running when the context ran out: check `/tmp/opencode/editor-gate.log`.

## What landed after that
- `9b888397` editor: the mode line is rows, and the levels say how many (D-023, editor TODO 25 DONE):
  the pieces carry the level they are drawn at, level 0 draws nothing, the keys `space d`/`space u`
  hide and show one level, the dashboard verb takes the level as its second argument. The editor's
  gate is green at 16 stages.
- The editor's gate takes ~4 minutes on this phone (16 stages, 53 modules loaded); the mux gate is
  seconds and the screen probe ~10s. Run it in the background with a start and an end marker:
  `(echo "GATE START $(date +%T)"; nu gate/check.nu; echo "GATE END rc=$? $(date +%T)") > log 2>&1 &`
  — nu buffers its output when it is redirected, so the log stays empty until the gate ends.

## Still owed
- The editor's workspace join (editor TODO 20): the editor's Rust seam `workspace-facts.rs`,
  the Cargo path dep on `shared-layers/workspace`, the modeline shows ws/pr, a key opens the
  project context, a gate stage.
- The mux's kit-check (mux TODO 11 / checklist 19) and the done line (mux TODO 12 / checklist 20):
  `checklist/tier-1/INDEX.org` still says TODO for all twenty.
- Mux TODO 8 (select and send to both agents) and the routing walk (item 6).

## Gotchas that cost time
- The engine's answer is `{protocol,request,op,state,data,reason}` — the facts are under `data`.
- The engine knows a project by its id; the name the owner types must be resolved to the id.
- The command line took the whole buffer at once: a command after the first Enter was lost.
  Now it takes one key at a time, and Enter arrives as CR or LF.
- The pre-filled command lines carried a leading colon, so `:tab rename` never matched.
- The pane frames shared row 1 with the tab bar, so the tab bar was drawn over.
- The screen draws again after every event: read the LAST drawing (`split row "\u{1b}[?25l"`).
- The Racket comment-lint wants a comment above every definition, starting with its name.
