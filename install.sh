#!/bin/bash

# ==========================================================
# Bootstrap script for this LazyVim config.
# Run AFTER cloning this repo into ~/.config/nvim:
#
#   git clone git@github.com:mbarradev-debug/lazyvim-config.git ~/.config/nvim
#   ~/.config/nvim/install.sh
#
# Safe to re-run (idempotent).
#
# Author: Miguel Barra <mbarra.git@gmail.com>
# ==========================================================

set -e

NVIM_CONFIG="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "Setting up LazyVim from $NVIM_CONFIG..."
echo ""

# ----------------------------------------------------------
# 1. Homebrew (in case this runs standalone on a fresh Mac)
# ----------------------------------------------------------
if ! command -v brew &> /dev/null; then
  echo "Homebrew not found. Installing..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [[ $(uname -m) == "arm64" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
else
  echo "Homebrew is already installed."
fi

# ----------------------------------------------------------
# 2. Neovim
# ----------------------------------------------------------
if ! command -v nvim &> /dev/null; then
  echo "Installing Neovim..."
  brew install neovim
else
  echo "Neovim is already installed ($(nvim --version | head -1))."
fi

# ----------------------------------------------------------
# 3. Clear stale plugin/state dirs so lazy-lock.json below is
#    applied cleanly instead of merging with old state.
# ----------------------------------------------------------
rm -rf "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"

# ----------------------------------------------------------
# 4. Install/sync plugins headlessly
# ----------------------------------------------------------
echo "Installing plugins (headless sync, this can take a minute)..."
nvim --headless "+Lazy! sync" +qa

# ----------------------------------------------------------
# 5. Symlink the keybindings cheat sheet into $HOME
# ----------------------------------------------------------
if [ -L "$HOME/LazyVim-Atajos.md" ]; then
  echo "~/LazyVim-Atajos.md symlink already in place."
elif [ -e "$HOME/LazyVim-Atajos.md" ]; then
  echo "~/LazyVim-Atajos.md exists and is not a symlink — leaving it as is."
  echo "(the canonical copy lives at $NVIM_CONFIG/LazyVim-Atajos.md)"
else
  ln -s "$NVIM_CONFIG/LazyVim-Atajos.md" "$HOME/LazyVim-Atajos.md"
  echo "Symlinked ~/LazyVim-Atajos.md -> $NVIM_CONFIG/LazyVim-Atajos.md"
fi

echo ""
echo "Done. Open nvim and run :Lazy to confirm plugin status, and :checkhealth to check for issues."
