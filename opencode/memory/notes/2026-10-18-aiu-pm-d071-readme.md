# 2026-10-18 — AIU-PM: D-071 lint + README status; full gate green

- D-071 =ca4ed730=: text-lint covers .md; README + agent/skills/aiu-pm/SKILL.md
  wrapped to <=102; bite proved (a 151-char .md line fails, naming the file).
- README status =1091a6b6=: "Working now" = everyday commands except `pm backup`,
  the why/owner surface, profiles and generations, the machine surface;
  "Still to land" = `pm backup`, amplifications, acceptance. Heading is now
  "(still to land)".
- =b67bcba6=: PROGRESS records 1091a6b6 and the full-gate run.
- Full gate on 1091a6b6: ALL GREEN (parked: 2) — 101 files, 1371 checks,
  0 failed, rc=0, 29 min; text-lint 184 files 0 violations; parks P-01 vault
  large-blob, P-03 jobs e2e.
- Next: TODO.org phase A "the two renames" (run-command -> spawn-and-wait,
  run-result-exit -> result-exit; src/install/local-perform.rkt + callers,
  comments, contract rows; done when grep finds neither old name).
- Gotcha: long gate runs go to background + log file; a foreground run with
  `| tail` swallowed 10+ min of output at the 600s timeout.
- Gotcha: --changed does NOT run text-lint; run
  `CYBERDECK_STAGES="text-lint" nu --no-config-file gate/check.nu` before
  committing .md edits.
