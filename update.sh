#!/usr/bin/env bash
# Update everything this repo manages. Does not commit: review `git status`, then commit lazy-lock.json.
set -euo pipefail
cd "$(dirname "$0")"

echo "==> brew"
brew update
# installs missing and upgrades outdated Brewfile entries only, casks included
brew bundle --file=Brewfile
# bundle leaves the libraries those formulae link against stale (an old libgit2 broke eza);
# guarded because `brew upgrade` with no names upgrades everything on the machine
# shellcheck disable=SC2046 # one argument per formula is the point
deps=$(comm -12 <(brew deps --union --installed $(brew bundle list --formula --file=Brewfile) | sort -u) \
  <(brew outdated --formula --quiet | sort))
# shellcheck disable=SC2086 # same
[ -z "$deps" ] || brew upgrade $deps
brew cleanup

echo "==> rust and uv tools"
rustup update
uv tool upgrade --all

echo "==> zsh plugins"
for d in ~/.zsh/plugins/*/; do git -C "$d" pull --ff-only; done

echo "==> nvim plugins and treesitter parsers"
nvim --headless "+Lazy! sync" "+lua require('nvim-treesitter').update():wait(300000)" +qa
echo

echo "==> done; changes in the repo:"
git status --short
