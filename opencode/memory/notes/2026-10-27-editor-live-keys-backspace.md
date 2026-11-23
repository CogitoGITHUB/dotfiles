# AIU EDITOR: live keyboard verified on a pty; backspace deletes forward (2026-10-27)

- Verified on a real pty (python pty.fork, 80x24), work mode, hot path
  `/tmp/editor-target/debug/hot-path`: letters, space, return, arrows,
  a whole pasted chunk all land as written, in order; `tab s` saves,
  `tab q` quits with `bye`; alt-screen entered and left, terminal restored.
- Proof files: `/tmp/aiu-live/typing.txt` = `one two\nthrXee` (letters,
  return, two left arrows, X); `/tmp/aiu-live/paste.txt` =
  `hello world\nsecond line\n` from ONE write.
- Open defect: **backspace deletes AT the point, not before it**.
  `command-delete` (`editor/src/commands/commands.rkt:121-127`) asks
  `delete-at at=<point>`; `buffer::delete_at` (`buffer/buffer.rs:55`)
  removes `at..at+count`. At end of text it is a no-op: typed `three`,
  pressed backspace, file still `three`. Scripted proof: `abc`, point 2,
  `delete` -> `ab` (want `ac`).
- The command's own comment says "before the cursor", so the fix belongs
  in the meaning side (delete at point-1, on a char boundary) or a new
  `delete-before` op in the hot path; `delete-at` itself is fine.
- Everything else in the write layer registers correctly (d0b6d1f7 fix
  holds, gate `key-check` covers text of space/return/tab).
