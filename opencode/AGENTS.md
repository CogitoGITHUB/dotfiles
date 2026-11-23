# Agent files live in the Subnet vault

All agent content moved to `~/Subnet/admin/agents/` (full path:
`/root/home/shape/Subnet/admin/agents/`):

- `AGENTS.md` — global instructions (read this)
- `skills/` — skill definitions
- `commands/` — slash commands
- `instructions/` — topic instructions (e.g. `emacs.md`)

Start there. Everything under it is the source of truth.

## Memory — local files only (no services)

Durable session memory is plain Markdown under `~/.config/opencode/memory/`:

- `INDEX.md` — one line per memory: `YYYY-MM-DD — topic — notes/<file>`
- `notes/YYYY-MM-DD-<slug>.md` — the detail: decisions, paths, gotchas (≤ 20 lines)

Use it:

- Starting or resuming real work: read `INDEX.md` first; open only the notes it points to.
- When a session produces something durable (decision, fix, gotcha, path):
  append a note + one line to `INDEX.md`. Facts only, no secrets.
- Keep it lean: rewrite stale notes smaller instead of appending forever.

Policy (user, 2026-10-17): do not add tools, plugins, MCPs, or memory that require an
external account or service. Local or self-contained only.

## Never compress (owner, 2026-10-20)

Do NOT use the `compress` tool and do NOT rely on compaction. On this
phone they break the session: the server restarts mid-call and the work
in flight is lost with the context. The owner's words: "never use
compaction you break opencode constantly set yourself to never use it
again never".

The tools are switched off in the config so the rule cannot be broken by
accident:

- `dcp.jsonc` — `"compress": { "permission": "deny" }` (the compress tool
  is denied)
- `opencode.jsonc` — `"compaction": { "auto": false }` (no auto
  compaction)

When the context grows, the answer is a short answer and a fresh
session, not a compression. Keep the notes in `memory/notes/` current
instead: they are the handover that survives a new session.
