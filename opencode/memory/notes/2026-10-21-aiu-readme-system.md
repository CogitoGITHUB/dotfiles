# The ecosystem's README system — 2026-10-21

One `README.md` per package, Markdown, one standard, written for an external AI that
starts with no memory of the work.

The packages (all under `AIU-ECOSYSTEM/`):

- `README.md` — the root: the ecosystem, the laws, the architecture, the package
  directory, the capability map, the roadmap, the contracts.
- `AIU TERMINAL MULTIPLEXER/README.md` — the holder, the client, the keymap, the
  explorer, the agent surface, the agent-opens-here key.
- `AIU EDITOR/README.md` — the three modes, the journal, the routes, the send, the
  checkpoint, the tasks, the dashboard, the plugin system.
- `AIU NOTATION/README.md` — the three-line block, the engine, the model, the
  diagnostics, the tables, the JSON both ways.
- `AIU BROWSER/README.md` — planned: the panel, the tree, the picker.
- `AIU-OS/AIU-PM/README.md` — the package manager: the commands, the machine surface,
  the eleven planned amplifications.
- `workspace/README.md` — the shared workspace engine (D-018).
- `git-inspection/README.md` — the shared read-only Git layer (D-019).
- `AIU-WORKFLOW-ENGINE-FOR-AI/README.md` — the planned workflow engine.

The old files were renamed, not copied: `ReadMe.md` became `README.md` at the root and in
AIU BROWSER, and `README.org` became `README.md` in the editor, the notation and the
multiplexer.

**The gotcha to remember:** each program's gate has a `naming-register` stage that
requires every file in its tree to be listed in the package's `INDEX.org`. The rename
therefore leaves that stage red until the `README.org` line in each `INDEX.org` becomes
`README.md` — one word in three files (the mux, the editor, the notation), plus the
mux's `HANDOFF.org` mention and the `plan/package-tree.org` entries.

**Another:** the mux, the editor and the notation gates lint `.org`, `.rkt` and `.nu`,
**not** `.md`, so a Markdown file in those trees is not length-linted. PM's gate does
lint `**/*.md` at 102 columns, so PM's README must stay under that.
