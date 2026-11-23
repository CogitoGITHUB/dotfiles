# Multiplexer: holder, agent surface, panes (2026-10-21)

State at the end of this session, all pushed to origin/main:

- item 3 DONE `abab3340` — the holder (a shell on a pty that outlives its
  client), the log flushed per record, the client screen, `src/holder/wire.rs`.
- item 4 DONE `88ce654c` — the agent surface: the MCP server over stdio
  (`src/agents/`), the skill (`ai/skills/multiplexer/SKILL.md`), the
  read-only watcher (`ai/opencode-plugin/session-watch.js`).
  The phone proof: `tools/mcp-probe/probe.nu`.
- item 5 PARTLY `b9541c94` — the panes and the layout file
  (`src/holder/layout.rs`, `--layout FILE`); the DRAWING is what is left.
- item 9 is the plan only: `plan/agent-opens-here.org` (the key that opens
  OpenCode with the pane's context). The plan for item 5: `plan/panes-design.org`.

On THIS phone (outside the vault, so not in git):

- `opencode mcp add multiplexer --global -- <target>/debug/mux-mcp --sessions-dir
  ~/.local/state/aiu-multiplexer/sessions` and the same for the editor's
  `editor/src/entry/mcp.rkt`. Both are connected; the skills are copied into
  `~/.config/opencode/skills/{multiplexer,editor}/SKILL.md`.
- The multiplexer builds to `~/.local/state/aiu-multiplexer/target` (the
  registration points there); the probes build to `/tmp/opencode/mux-target`.

Gotchas that cost time here:

- fixer/explorer subagent lanes die with "Rate limit exceeded" — take the
  work directly instead of dispatching.
- Nu 0.116: `out>` does not exist; `| lines` does not split a string (use
  `split row (char newline)`); a comparison in a call argument needs its own
  parentheses; `$"..."` is the interpolating string.
- The client must not read stdin for a one-shot request: a closed stdin ended
  the request before the answer arrived. Only an attached client watches it.
- Every record the holder writes to a client needs its trailing newline, or
  the client waits forever for a line that never ends.
