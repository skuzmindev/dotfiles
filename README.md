# dotfiles

Built around [Rex](https://www.superlogical.com/rex/) as the terminal. Managed with [GNU stow](https://www.gnu.org/software/stow/). Each top-level folder is a package that mirrors `$HOME`.

## Setup

```sh
xcode-select --install   # git comes with the Command Line Tools
git clone https://github.com/skuzmindev/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` is safe to re-run. It installs Homebrew and everything in `Brewfile` (shell and dev CLI tools plus Rex; a Rex already installed from its website is adopted by Homebrew, not replaced), stows every package, installs Rust with rustup, and Python 3.13 plus ruff, mypy and pre-commit with uv. Node, Go and the rest come from Homebrew; Python deliberately does not (no python.org installer). The first zsh start downloads its plugins; the first `nvim` launch installs plugins, parsers and Mason tools. Machine-specific config (PATH etc.) goes in `~/.zshrc.local`, which is not tracked.

New to these tools? Follow `ROADMAP.md` (7-week plan) and use `GUIDE.md` as the key reference.

Update everything (brew, rustup, uv tools, zsh plugins, nvim plugins) with `dotup`, which runs `update.sh`. It does not commit; see `GUIDE.md`.

## Layout

| Package | Links to |
|---|---|
| `zsh` | `~/.zshrc` (sets `EDITOR=nvim`, `LG_CONFIG_FILE`, aliases `vi`, `vim`, `lg`) |
| `nvim` | `~/.config/nvim` (LazyVim starter) |
| `lazygit` | `~/.config/lazygit` (zsh points `LG_CONFIG_FILE` here; macOS default is elsewhere) |
| `rex` | `~/.config/rex/init.lua` (cmd+k clears the terminal; the session picker is on shift+cmd+k) |
| `starship` | `~/.config/starship.toml` |
| `vscode` | `~/Library/Application Support/Code/User/settings.json` (file only, stowed with `--no-folding`). Extensions are listed in `vscode-extensions.txt`; after installing or removing one, refresh it with `code --list-extensions > vscode-extensions.txt` |

## Cheat sheet

**Shell**

| Command | Action |
|---|---|
| `z dotf` | jump to the best-matching directory you have visited (zoxide) |
| `zi` | pick a visited directory from a list |
| `bat file` | show a file with syntax highlighting and line numbers |

**Rex** (config: `~/.config/rex/init.lua`; after editing it, choose Reload Config in Rex)

| Key | Action |
|---|---|
| `cmd+k` | clear the terminal |
| `shift+cmd+k` | session picker |

**Neovim / LazyVim** (`<leader>` = `Space`; press it and wait for the which-key menu)

| Key | Action |
|---|---|
| `Space Space` | find files |
| `Space /` | grep project |
| `Space e` | file tree |
| `Space g g` | lazygit |
| `Space l` | plugin manager |
| `:Tutor` | built-in tutorial |
| `:LazyVim` | docs / extras |

**Lazygit** (`lg`; press `?` in any panel)

| Key | Action |
|---|---|
| `space` | stage / unstage |
| `c` | commit |
| `P` / `p` | push / pull |
| `Enter` | open file or commit |
| `e` | edit in nvim |
