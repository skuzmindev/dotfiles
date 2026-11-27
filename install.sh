#!/usr/bin/env bash
# Set up a new Mac from this repo. Safe to re-run: every step skips what is already done.
set -euo pipefail
cd "$(dirname "$0")"

PACKAGES=(zsh starship ghostty nvim lazygit tmux)
PYTHON=3.13
UV_TOOLS=(ruff mypy pre-commit)

echo "==> Xcode Command Line Tools"
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish the Command Line Tools installer, then re-run ./install.sh"
  exit 1
fi

echo "==> Homebrew"
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv bash)"
# login shells need brew on PATH too, so it goes in .zprofile, not the stowed .zshrc
# shellcheck disable=SC2016 # written literally, expanded when .zprofile runs
grep -qs 'brew shellenv' ~/.zprofile || echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile

echo "==> brew bundle"
# a Ghostty installed from its website is not a cask, and bundle would fail on it
[ -d /Applications/Ghostty.app ] && ! brew list --cask ghostty >/dev/null 2>&1 && export HOMEBREW_BUNDLE_CASK_SKIP=ghostty
brew bundle --file=Brewfile

echo "==> stow"
# a stock ~/.zshrc would make stow refuse; keep it as a backup
[ -f ~/.zshrc ] && [ ! -L ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.pre-dotfiles.bak
stow --restow --target="$HOME" "${PACKAGES[@]}"

echo "==> Rust"
# the installer adds ~/.cargo/env to ~/.zshenv itself
command -v rustup >/dev/null 2>&1 || [ -x ~/.cargo/bin/rustup ] \
  || curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

echo "==> Python $PYTHON and tools (uv)"
# --default also provides `python3`/`python`; without it a new Mac's python3 is Apple's 3.9.
# Skipped next to a python.org install: a second copy would split python3 from its pip3.
[ -d /Library/Frameworks/Python.framework ] || uv python install "$PYTHON" --default
for t in "${UV_TOOLS[@]}"; do uv tool install "$t"; done   # no-op when already installed

echo "==> done. Open a new terminal; the first zsh start downloads its plugins, the first nvim start its plugins."
