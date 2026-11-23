# AIU EDITOR — the plugin system and the finished dev mode

Date: 2026-10-20

## The plugin system (TODO item 17, owner addition)

The editor asks pm; it never installs anything itself.

- `editor/src/notation/seam.rkt` — the seam: the calls the editor makes across
  the boundary (`describe`, `read-file`, `insert-text`, `save-file`). One JSON
  request and one JSON answer, both through files. No session crosses.
- `editor/src/notation/manifest.rkt` — what the editor knows about one plugin:
  name, version, the pm package, the spec, the command that starts it, the
  calls it provides. The manifest is the EDITOR's shape, not pm's.
- `editor/src/notation/pm.rkt` — the pm seam. `pm apply SPEC --confirm` only
  with the human's word; `pm verify VAULT LOCKFILE NAME` is free to read.
  pm's path comes from `AIU_PM_CLI`, else it is found by walking up the tree.
- `editor/src/notation/loader.rkt` — loads a plugin. Not installed → refused
  BY NAME. Fails to load → the editor runs without it.
- Verbs: `plugin`, `plugin-register`, `plugin-install`, `plugin-call`.
- Gate stage: `gate/plugin-check.rkt` (five proofs).

## Gotchas on this phone (slim Racket)

- `path->string` needs a path, not a string. `file-name-from-path` returns a
  path. `path-replace-extension` refuses `#f`.
- `system` answers yes/no; `system*` answers nothing about the code. The code
  is asked through a file (`machine/run.rkt` does it, with `timeout` as the
  bound: a child that hangs must not hang the editor).
- A child that hits a break raises `exn:break?` in the parent — catch it.
- `current-load-relative-directory` is `#f` here: the crate is found by
  walking up for `Cargo.toml` (`crate-dir`, machine area).
- `tree-root` must take a directory: for a file it takes the parent.

## The dev mode (TODO item 8) is finished

- The bake rebuilds the Rust half (`cargo build`, the target dir comes from the
  hot path's binary) and says what it did: `the hot path was built: yes (in
  1473 ms; ...)`.
- Both halves print a start: the Racket side at startup, the hot path with the
  first answer (`the hot path's first call took 75 ms`).
- `pm`'s own CLI breaks on this phone (its Racket package DB cannot be read
  here). The editor's install verb says so and installs nothing.
