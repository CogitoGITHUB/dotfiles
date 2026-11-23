# 2026-10-21 — the multiplexer: the dev mode, the kit check, the send to both agents, the routing walk

## Landed and pushed (all with the mux gate green at 8 stages, cargo test green)
- `ff0497ea` mux dev mode (TODO 7): `src/devloop/`, the `mux-bake` bin, the config reloaded live (D-024).
- `1c3b645a` mux kit conformance (TODO 11): `gate/kit-check.nu` is a gate stage; the six proofs green (D-025).
- `e9d572e0` mux select and send to both agents (TODO 8): the command record in the bundle, the holder
  sends one bundle to every agent pane (`agent`, `editor-agent`), the seam asked twice (D-026).
  Proof: `tools/send-probe/probe.nu`, nine checks.
- `980fcf5a` mux key routing (TODO 6): the reserved prefix Ctrl-b works in every mode; the run of keys
  is split at it (D-027). Proof: `tools/routing-probe/probe.nu`, nine checks.

## Still owed in the multiplexer
- TODO 16 tail: the mux asks the editor for what the editor owns. The seam is the editor's MCP server
  (`racket .../AIU EDITOR/editor/src/entry/mcp.rkt`, registered in `~/.config/opencode/opencode.jsonc`);
  its read-only capability is `dashboard`. The mux must not name a `.rkt` file in Rust (language-split lint).
- TODO 18 tm half: close it on the design's refusal of the wheel (keys scroll; the tm has no mouse).
- TODO 12: the done line — every one of the twenty `checklist/tier-1` items recorded honestly in
  `checklist/tier-1/INDEX.org` (DONE + hash, BLOCKED + blocker, SKIPPED by the owner).

## Gotchas that cost time
- A holder from an earlier run owns the session dir: the next holder refuses ("a holder already holds
  the session"), and the MCP then waits on a dead socket forever. Every fixture needs a fresh dir.
- nu buffers its output when it is redirected: the log stays empty until the script ends.
- The MCP's `wire::wait_for_socket` blocks until the holder's socket appears — the fixture must wait
  for the socket, not only for the log.
- A pty is line buffered: a probe's capture program sees nothing until a newline arrives.
- The redaction seam is not idempotent: a marked line still names a credential, so the "does this
  text carry a secret" question is "names a credential AND does not end with `[redacted]`".
