# AIU EDITOR: gate locale fix + live typing defects (2026-10-25)

- `nu gate/check.nu` used to lie: red 11/16 with LANG unset. Cause: the project
  path holds `Æ`; Nu's spawn and Racket's `system` encode a non-ASCII path with
  the locale charset, so children received `??therion`. Fixed in
  `text-editor/gate/check.nu`: `ensure-utf8-locale` sets LANG/LC_ALL once before
  stages, refuses with exit 3 if the machine has no UTF-8 locale, and prints a
  failing stage's stderr instead of a blank line. Now green 16/16 with no env.
- Editor core verified: open/insert/show/save + journal; hot path binary at
  `/tmp/editor-target/debug/hot-path` (env override `AIU_HOT_PATH_BIN`).
- Live keyboard defects (unfixed, uncommitted): `entry/live.rkt` write layer
  sends key NAMES to `type`, so space types "space" and return types "return";
  several keys in one read reorder ("one two" -> "onespacet wo"). Scripted
  `insert` path is fine. TODO item 6 proved only "hello" (no space/return).

## 2026-10-26 — AIU NOTATION built into the editor (3a493712, d213e990)
- The notation crate is a path dep of the editor crate (`../../../AIU NOTATION/notation system/notation`); hot path op `notation` returns NOTATION-DOCUMENT 1. The git-inspection path in Cargo.toml had been one level short since the tree moved.
- `editor/src/notation/` = document.rkt (reader), host.rkt (seam call + version guard), where.rkt (point→block, text). Commands: blocks/block/check/next-block/prev-block/block-end/kind; keys space b/k/n/p/e.
- Gate stage `notation-check` proves the 4 starter pages, a planted stray-text fault, and the version guard. Gate: 17 stages green.
- Still owed: checker as authority, render view, new page from kinds, completion, hidden end lines, one address shape.
