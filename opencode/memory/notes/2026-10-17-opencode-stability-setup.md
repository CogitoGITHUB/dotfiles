# 2026-10-17 — OpenCode stability setup

- Root cause of mid-run stops: paid OMO preset models failed with
  "Insufficient account funds" (QuotaExceeded).
- Fix: `~/.config/opencode/oh-my-opencode-slim.jsonc` termux preset now uses
  free-model chains (all `opencode/*-free`) + `fallback {enabled, maxRetries: 3}`
  for every role, incl. elisp-reviewer / nu-fixer.
- Plugins (local-only policy): `oh-my-opencode-slim`, `@tarquinen/opencode-dcp`.
  Removed: `opencode-supermemory` (cloud service). `@bybrawe` goal/loop descoped
  — installer unpacks a huge dep tree (@aws-sdk, …), too slow on the phone today.
- Presentations: skill at `~/.config/opencode/skills/presentations/SKILL.md`.
- Backups of pre-change configs: `/tmp/opencode/backup-*.20261017` (tmp — move if wanted).
- OMO update available 3.0.1 → 3.0.4 (not applied).
