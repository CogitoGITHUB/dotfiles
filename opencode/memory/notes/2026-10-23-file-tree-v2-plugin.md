# opencode-file-tree-v2 (TUI sidebar file tree)

Installed 2026-10-23, opencode v2.1.3.

- Repo cloned to `/root/home/shape/.config/opencode/plugins/file-tree`
  (`git clone --depth 1 https://github.com/zemadeiran/opencode-file-tree-v2.git`).
- Two halves, two different loaders:
  - server half `index.ts` — auto-discovered from the `plugins/` dir
    (`opencode plugin list` shows `file-tree.server local .../index.ts`);
  - TUI half `tui.tsx` (plugin id `file-tree.sidebar`) — must be listed in
    `cli.json` `plugins` as the DIRECTORY path; the loader takes its `./tui`
    export. `opencode.jsonc` `plugins` is server-only, adding it there does
    nothing.
- Verify without a real session: `timeout 55 script -qec "opencode --standalone
  --print-logs --log-level debug" /dev/null > /tmp/opencode/tui.log 2>&1`, then
  grep `stage=setup plugin=file-tree.sidebar` — that line means it loaded.
- `opencode plugin add github:...` is broken for this plugin (upstream issue);
  `opencode plugin list/update` will not manage it. Update with git pull.
- The tree renders in the sidebar: this install's cli.json has
  `"sidebar": "hide"`, so nothing shows until that is changed. Clicking needs
  `"mouse": true` in cli.json; `/tree-refresh` and `/tree-move-here` work without.
- A restart of OpenCode is required: the server/TUI started before the clone
  never reload the plugin dir.
