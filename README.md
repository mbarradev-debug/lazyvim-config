# lazyvim-config

Personal [LazyVim](https://github.com/LazyVim/LazyVim) configuration. Target hardware: **MacBook Air M4, LATAM
keyboard**.

This repo *is* `~/.config/nvim` — it's meant to be cloned directly into place, not copied.

## What's in here

- Stock LazyVim starter layout (`init.lua`, `lua/config/*`, `lua/plugins/*`).
- `lazyvim.json` — extras enabled: `snacks_picker`, `snacks_explorer` (fast file picker + file tree, both built on
  `snacks.nvim`, no extra plugins to install).
- `lazy-lock.json` — exact plugin versions pinned, so a fresh install reproduces this exact working state instead of
  whatever is newest upstream that day.
- `LazyVim-Atajos.md` — personal keybindings cheat sheet (in Spanish), organized around everyday VS Code-style
  workflows (find files, file tree, buffers/tabs, splits, LSP, git, etc.), plus notes on typing `[` `]` `{` `}` `|`
  `^` on a LATAM Mac keyboard, verified against the actual active keyboard layout.
- `install.sh` — bootstraps a fresh Mac: installs Neovim if missing, syncs plugins headlessly, and symlinks
  `LazyVim-Atajos.md` into `$HOME`.

## Fresh machine setup

```bash
git clone git@github.com:mbarradev-debug/lazyvim-config.git ~/.config/nvim
~/.config/nvim/install.sh
```

## Day to day

- Update plugins as usual with `:Lazy` inside nvim, then commit the resulting `lazy-lock.json` when you're happy
  with the new versions.
- Edit `LazyVim-Atajos.md` directly in `~/.config/nvim/` (or via the `~/LazyVim-Atajos.md` symlink) and commit —
  there's no second copy to keep in sync anymore.
