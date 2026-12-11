# dotfiles

Personal config installed automatically into every new GitHub
Codespace (Settings → Codespaces → Dotfiles → select this repo +
"Automatically install dotfiles"). `install.sh` is idempotent:

- installs `tmux.conf` (mouse, large history, reload binding)
- appends OpenCode PATH + shell aliases to `~/.bashrc` (once)
- seeds `~/.config/opencode/opencode.json` only if none exists
  (no model/permission defaults forced; no secrets here — use
  Codespace secrets for API keys)
- installs the OpenCode binary if missing (skip with
  `SKIP_OPENCODE_INSTALL=1`)

Also usable on any Linux box / VM:
`curl`-clone this repo and run `./install.sh`.

Related central docs: `~/Online-Build/docs/05-*.md`, `06-*.md`
(01-free-options / codespaces community setups).
