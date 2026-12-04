#!/usr/bin/env bash
# Set up a new Mac from this repo. Safe to re-run: every step skips what is already done.
set -euo pipefail
cd "$(dirname "$0")"

PACKAGES=(zsh starship nvim lazygit rex)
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
# a Rex installed from its website is not a cask yet, and bundle would fail on it;
# --adopt hands the existing app to Homebrew, or skip it if the versions differ
if [ -d /Applications/Rex.app ] && ! brew list --cask rex-app >/dev/null 2>&1; then
  brew install --cask --adopt rex-app || export HOMEBREW_BUNDLE_CASK_SKIP=rex-app
fi
brew bundle --file=Brewfile

echo "==> stow"
# a stock ~/.zshrc would make stow refuse; keep it as a backup
[ -f ~/.zshrc ] && [ ! -L ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.pre-dotfiles.bak
stow --restow --target="$HOME" "${PACKAGES[@]}"
# --no-folding: link only settings.json, or a missing ~/Library/Application Support/Code
# would become one symlink and VS Code would write its caches into this repo
VSCODE_USER="$HOME/Library/Application Support/Code/User"
[ -f "$VSCODE_USER/settings.json" ] && [ ! -L "$VSCODE_USER/settings.json" ] \
  && mv "$VSCODE_USER/settings.json" "$VSCODE_USER/settings.json.pre-dotfiles.bak"
stow --restow --no-folding --target="$HOME" vscode

echo "==> Rust"
# the installer adds ~/.cargo/env to ~/.zshenv itself
command -v rustup >/dev/null 2>&1 || [ -x ~/.cargo/bin/rustup ] \
  || curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
# nvim's rust extra expects rust-analyzer on PATH, not from Mason
~/.cargo/bin/rustup component add rust-analyzer

echo "==> Python $PYTHON and tools (uv)"
# --default also provides `python3`/`python`; without it a new Mac's python3 is Apple's 3.9.
# Skipped next to a python.org install: a second copy would split python3 from its pip3.
[ -d /Library/Frameworks/Python.framework ] || uv python install "$PYTHON" --default
for t in "${UV_TOOLS[@]}"; do uv tool install "$t"; done   # no-op when already installed

echo "==> VS Code extensions"
CODE="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
if [ -x "$CODE" ]; then
  while read -r ext; do "$CODE" --install-extension "$ext" >/dev/null; done < vscode-extensions.txt
else
  echo "VS Code not installed; install it, then re-run ./install.sh for its extensions"
fi

echo "==> done. Open a new terminal; the first zsh start downloads its plugins, the first nvim start its plugins."
