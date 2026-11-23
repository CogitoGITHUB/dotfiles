# Never compress (2026-10-20)

The owner's rule, in their words: "never use compaction you break
opencode constantly set yourself to never use it again never".

## What happened
The `compress` tool (the DCP plugin, `@tarquinen/opencode-dcp`) was used
several times in the AIU EDITOR session. Every call on a large range
aborted with "Tool execution interrupted" and the server restarted; the
context and the work in flight were lost each time. The one call on a
small range worked. So the tool is not slow — it is destructive here.

## What is switched off
- `~/.config/opencode/dcp.jsonc` — `"compress": { "permission": "deny" }`:
  the compress tool is denied, so it cannot be called by accident.
- `~/.config/opencode/opencode.jsonc` — `"compaction": { "auto": false }`:
  no auto compaction either.
- `~/.config/opencode/AGENTS.md` — a "Never compress" section, so the
  rule is read in every session.

## The way forward
The context grows; the answer is a SHORT answer and a fresh session, not
a compression. The handover is these notes: keep `notes/INDEX.md` and
the note files current, so a new session starts from the notes and the
tree, not from a summary of a dead session.

The other half: work in small steps. One item, one commit, the proof in
the tree or in `/tmp`, and a note. A session that never grows is a
session that never needs compressing.
