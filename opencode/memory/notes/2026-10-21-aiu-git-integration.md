# The Git integration and the television picker (2026-10-21)

One job: what the shared Git layer, the multiplexer panel, the editor seam and
the television channels are, and the phone gotchas that cost time.

## The shared layers

- Both live in `AIU-ECOSYSTEM/shared-layers/`: `workspace/` and
  `git-inspection/`. The multiplexer links `git-inspection` by path
  (`../../shared-layers/git-inspection`); the editor links it in its own
  crate and answers over the join seam.
- `git-inspection`: 51 cargo tests (real temp repositories, one test that
  the inspection changes nothing). `workspace`: 20 cargo tests.
- The layer only reads: the command is a typed enum, no mutating variant,
  no shell, `-c core.quotePath=false`, a 20 s guard.

## The multiplexer

- The key group `g`: `g o` overview, `g c` changed, `g d` diff, `g h`
  history, `g b` branches, `g w` the worktree browser.
- The holder's `git` op asks the layer; the client's `src/client/git.rs`
  turns the answer into lines. The screen probe: 26 checks green.
- `cargo test` in `multiplexer/`: 19 client + 8 holder = 27.

## The editor

- The verbs `git`, `git-diff`, `git-history` ask the hot path
  (`OP_GIT`, `OP_GIT_DIFF`, `OP_GIT_HISTORY` in `src/join/rust-exports.rs`);
  the facts cross the seam as names and values, all strings.
- The gate stage `gate/git-check.rkt` proves it: a real temporary
  repository, the facts, the diff, the refusal outside a repository, and
  the repository untouched. The gate is green at 15 stages.
- The stage needs the built hot path at `/tmp/editor-target/debug/hot-path`
  (`cargo build --manifest-path editor/Cargo.toml --target-dir
  /tmp/editor-target --offline`).

## Television

- The phone runs television 0.15.9, built from the local clone at
  `/tmp/opencode/television` (branch `main`); 36 minutes of build. The
  older v0.4.21 has five built-in channels and reads no cable: the
  channels in `AIU TERMINAL MULTIPLEXER/picker/` need v0.15 or later.
- `tv list-channels` lists them; `tv tm-records --take-1` proves a channel
  runs and hands a selection back as a value.
- The install script `tools/install-tv-channels.nu` only prints the
  commands; the channels are symlinked into `~/.config/television/cable`.

## Gotchas that cost time

- Racket's `system*/exit-code` does not search PATH here: name the
  program (`git-bin` in `src/machine/directories.rkt`).
- `directories.rkt` has an explicit `provide` list: a new function must be
  added there or it is unbound.
- The comment lint wants a comment above *every* definition, each one
  starting with the name.
- The television template engine parses `{split:\t:0}`; a nushell closure
  brace in the same command would break the parse, so the channel commands
  carry no braces except the placeholder.
