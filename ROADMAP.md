# Roadmap

An 8-week plan to get fluent with this setup: **Ghostty + zsh, Neovim (LazyVim), lazygit, tmux**. Budget about **20-30 minutes a day**, plus doing your normal work in these tools. Tick boxes as you go (edit this file, it's yours).

`GUIDE.md` is the reference for keys and concepts. This file is the *order* and the *exercises*.

## How this works

- **One focus per week.** Don't skip ahead; each week assumes the last.
- **Every week ends with a checkpoint.** If you can't do it without looking things up, repeat the week. That's fine; it's the normal speed.
- **Daily 5-minute habit:** before you stop for the day, write down the one thing you did clumsily (`NOTES.md` or a scratch file). Look up the better way tomorrow.
- **Real work beats drills.** Edit your actual projects in nvim from week 1. Drills are for the gaps.
- **Slow is fine. Quitting to the old editor "just this once" is the only way to fail.** Keep it installed as a fallback, but use it for emergencies only.

---

## Week 0: Sanity check (10 minutes, once)

- [ ] Open a new terminal. `nvim --version` and `lazygit --version` and `tmux -V` all work.
- [ ] `nvim` opens the LazyVim dashboard with no red errors. `:checkhealth` has no scary errors (the luarocks warning is fine).
- [ ] `lg` opens lazygit inside a repo. `dotup` exists as a command.

If anything fails, fix it now (see README setup and GUIDE "Updating").

---

## Week 1: Vim basics, survive and be slow

**Goal:** edit a file without touching the mouse or panicking.

- [ ] **Day 1:** `:Tutor`, lessons 1-2. Don't rush. Do it twice if needed.
- [ ] **Day 2:** `:Tutor`, lessons 3-4. Learn `d`, `c`, `y`, `p`, `u`, `Ctrl-r`.
- [ ] **Day 3:** `:Tutor`, lessons 5-7 (search, `%`, substitute `:s`).
- [ ] **Day 4:** Edit a real file (a README, a config) using only: `i a o Esc`, `dd yy p`, `w b 0 $`, `:w :q`.
- [ ] **Day 5:** Same, but learn `u` for every mistake instead of retyping, and `.` to repeat a change.
- [ ] **Weekend (optional):** `vimtutor` again. It's faster the second time and shows you what stuck.

**Checkpoint:** open any file, change three things, save, quit, without searching how.

---

## Week 2: Vim fluency, the grammar

**Goal:** stop pressing `h j k l` repeatedly and start composing commands.

- [ ] **Day 1:** Text objects: `diw`, `ciw`, `ci"`, `ci(`, `dap`, `yip`. Practise on real code.
- [ ] **Day 2:** Movement: `{ }`, `Ctrl-d / Ctrl-u`, `gg / G`, `f<char> ; ,`, `%`. Ban holding `j`.
- [ ] **Day 3:** Search: `/`, `n / N`, `*`, then `cgn` + `.` to change every match one at a time. Also `:%s/old/new/gc`.
- [ ] **Day 4:** Visual mode: `v`, `V`, `Ctrl-v` (block select, then `I` or `A` to edit many lines at once). `gv` reselects.
- [ ] **Day 5:** Flash jumps (`s` + 2 chars), jumplist (`Ctrl-o` back, `Ctrl-i` forward), `A` / `I` / `o` / `O` for entering insert smartly.
- [ ] **Optional drill:** install `ThePrimeagen/vim-be-good` for 5 minutes a day, or play vim-adventures.

**Checkpoint:** do this edit without the mouse and without a repeated `j`: change a function's name everywhere in a file, delete a whole argument list, and comment out a block.

---

## Week 3: LazyVim as an editor, navigate like an IDE

**Goal:** open a project and get around it without a file tree or the mouse.

- [ ] **Day 1:** `<Space>` + wait. Read the which-key groups (`f s g c b x u`). Open `<Space>sk` and browse for 5 minutes.
- [ ] **Day 2:** Files and search: `<Space><Space>` (find files), `<Space>/` (grep), `<Space>fr` (recent), `<Space>,` (buffers). Open a project using only these.
- [ ] **Day 3:** Windows and buffers: `<Space>-` and `<Space>|` to split, `Ctrl-h/j/k/l` to move, `Shift-h/l` to switch buffers, `<Space>bd` to close.
- [ ] **Day 4:** File tree `<Space>e` (create, rename, delete files in it), and `<Space>sr` (project-wide search and replace).
- [ ] **Day 5:** Language support. Run `:LazyExtras`, enable the extra for the language you actually write (`lang.typescript`, `lang.python`, `lang.rust`, `lang.go`, etc.), restart nvim, wait for Mason to install the tools.
- [ ] **Day 6-7:** Use LSP in a real project: `gd`, `gr`, `K`, `<Space>cr` (rename), `<Space>ca` (code actions), `<Space>cf` (format), `]d` / `[d`.

**Checkpoint:** in a real project, find a function's definition, see all its callers, rename it, and fix a diagnostic, all by keyboard.

---

## Week 4: Lazygit

**Goal:** do all your git in lazygit and be unafraid of it.

- [ ] **Day 1:** `lg` in a repo. Press `?` in each panel and read it. Learn: `space` (stage), `a` (all), `c` (commit), `P` / `p` (push / pull).
- [ ] **Day 2:** Stage individual lines: select a file, `Enter`, then `space` per line or `v` to select a range. Make a commit with only part of your changes.
- [ ] **Day 3:** Branches: `n` new, `space` checkout, `M` merge, `d` delete. Make a branch, commit, merge it back.
- [ ] **Day 4:** Fix mistakes: `A` (amend), `z` (undo anything), `d` on a file (discard), `r` in commits (reword). Intentionally break something, then undo it with `z`.
- [ ] **Day 5:** Rewrite history on a throwaway branch: reorder commits (`Ctrl-j/k`), squash (`s`), fixup (`f`), drop (`d`).
- [ ] **Day 6:** Open lazygit from nvim with `<Space>gg`; press `e` on a file to edit it back in nvim. Cherry-pick (`C`, then `V`) a commit onto another branch.

**Checkpoint:** make three messy commits, squash them into one clean one, push, and undo a deliberately bad action with `z`, without leaving lazygit.

---

## Week 5: tmux

**Goal:** never lose a terminal session again.

- [ ] **Day 1:** `tmux new -s play`, create windows (`Ctrl-b c`), switch (`Ctrl-b 1..9`, `n`, `p`), rename (`Ctrl-b ,`).
- [ ] **Day 2:** Panes: `Ctrl-b %` and `"`, move with arrows, zoom with `z`, close with `x`. Click around too; mouse is on.
- [ ] **Day 3:** **Detach and reattach:** `Ctrl-b d`, then `tmux a`. Close the terminal window entirely, open a new one, reattach. This is the whole point of tmux.
- [ ] **Day 4:** Multiple sessions: `tmux new -s <project>`, `Ctrl-b s` to switch, `tmux ls`, `tmux kill-session -t <name>`.
- [ ] **Day 5:** Copy mode: `Ctrl-b [`, `/` to search, `Space` to select, `Enter` to copy, `q` to exit. Scroll back through long output.
- [ ] **Day 6:** Layout for a real project: nvim in the big pane, a shell on the side, lazygit in a second window.

**Checkpoint:** start a long command, detach, close the terminal, reattach, and see it still running. Set up a project session in under a minute.

---

## Week 6: Put it together

**Goal:** the three tools feel like one environment.

- [ ] One tmux session per project, always. Start work with `tmux new -s <name>` (or `tmux a -t <name>`).
- [ ] Inside it: window 1 = nvim, window 2 = lazygit (or `<Space>gg` from nvim), window 3 = shell for running things.
- [ ] Do a full feature end-to-end this way: branch in lazygit, code in nvim with LSP, run in the shell pane, commit in lazygit, push.
- [ ] Do it **three times** on three different tasks. By the third, you shouldn't be thinking about the tools.
- [ ] Note what's slow or annoying. That list is your customisation backlog for week 7.

**Checkpoint:** you completed a real task without touching any GUI editor or git client.

---

## Week 7: Customise

**Goal:** make it yours, in small commits, with the repo as a safety net.

Rule: **one change at a time, commit each**, so you can roll back.

- [ ] **Day 1:** `lua/config/options.lua`: change one setting you care about (relative line numbers, wrap, scrolloff).
- [ ] **Day 2:** `lua/config/keymaps.lua`: add one keymap from your annoyance list.
- [ ] **Day 3:** `:LazyExtras`: enable two more extras that match how you work (formatting, linting, test runner, markdown, ...). Read each extra's page on lazyvim.org first.
- [ ] **Day 4:** `lua/plugins/`: add one plugin from the web, or override a LazyVim plugin's options (use `lua/plugins/example.lua` as the template).
- [ ] **Day 5:** tmux: add 1-2 lines to `tmux.conf` (a reload key, a nicer status bar, pane navigation keys). Reload with `Ctrl-b :` then `source-file ~/.config/tmux/tmux.conf`.
- [ ] **Day 6:** lazygit: browse `lazygit -c` (the default config) and set one thing in your `config.yml` (theme, paging, a custom command).
- [ ] **Day 7:** Run `dotup`, check that everything still works, and commit the lockfile.

**Checkpoint:** you made a change, broke something, and rolled it back with git.

---

## Week 8: Level up (pick what fits you)

Choose **three** of these, one every few days:

- [ ] **Macros:** `qa` (record into register a), do something, `q`, then `@a` and `@@`. Apply to 20 lines with `20@a`.
- [ ] **Registers and marks:** `"ayy` then `"ap`; `"+y` copies to the system clipboard. `ma` sets a mark, `'a` jumps back to it.
- [ ] **Global commands:** `:g/pattern/d`, `:g/pattern/normal @a`. A very large number of bulk edits become one line.
- [ ] **Quickfix and search/replace across a project:** `<Space>sg` grep, `<Space>sr`, then work through results.
- [ ] **Debugger and tests:** enable the `dap.core` and `test.core` extras and run a test from nvim.
- [ ] **Lazygit power use:** interactive rebase to clean up a real branch before a PR; use `bisect` or worktrees.
- [ ] **tmux automation:** a shell script that creates your usual project layout in one command.
- [ ] **Read `:help user-manual`** (the first few chapters). It fills the gaps no cheat sheet does.

**Checkpoint:** you taught yourself something that isn't in this roadmap.

---

## After week 8

- Keep the daily "clumsy thing" note going. It's how fluency keeps growing.
- Run `dotup` monthly (see `GUIDE.md`, "Updating").
- Read one chapter of *Practical Vim* (Drew Neil) a week.
- Revisit your `lua/plugins/` and delete what you don't use. A small config is easier to understand.

## When you're stuck

| Problem | Do this |
|---|---|
| Forgot a key | `<Space>sk` (nvim), `?` (lazygit), `Ctrl-b ?` (tmux) |
| Stuck in a weird nvim state | `Esc Esc`, then `:q!` if you must |
| Plugin error | `:Lazy` (look for red), `:checkhealth` |
| Update broke something | `git checkout nvim/.config/nvim/lazy-lock.json`, then `:Lazy restore` |
| Git mess | In lazygit, press `z` before doing anything else |
| tmux won't attach after an upgrade | `tmux kill-server` and start again |
| Don't know what a command does | `:help <thing>`, or search "LazyVim <thing>" |
