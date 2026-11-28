# vim-workspace

One modular **classic Vim 8+** workspace for reading, editing and reviewing code alongside Claude CLI. **No Personal/Corporate profiles.** Plugins are detected automatically, with built-in fallback functionality when absent.

**Layout:** left file explorer · center editor · toggleable right-side terminal.

## Install

```sh
./scripts/install.sh
cd /path/to/project && vim
```

The installer backs up `~/.vimrc`, copies configuration and theme files into `~/.vim/vim-workspace`, and writes a small `.vimrc` loader. It does **not** download plugins or modify existing installed plugins.

Run without installing from the repository root: `vim -Nu "$PWD/vimrc"`.

The theme is bundled in `colors/` and is installed automatically. Third-party plugins are **not** bundled.

## Optional plugins

| Plugin | When installed | Without plugin |
| --- | --- | --- |
| [NERDTree](https://github.com/preservim/nerdtree) | Left file tree | Vim netrw `:Lexplore` |
| [CtrlP](https://github.com/ctrlpvim/ctrlp.vim) | Fuzzy file finder | `:VWFiles` keyword search |
| [Fugitive](https://github.com/tpope/vim-fugitive) | Git status/diff/blame | Git CLI status and `:!git diff` |
| [Grepper](https://github.com/mhinz/vim-grepper) | Optional stand-alone plugin | Built-in `:VWSearch` remains default |
| [GitGutter](https://github.com/airblade/vim-gitgutter) | Line-change gutter markers | No gutter marks |
| [typescript-vim](https://github.com/leafgarland/typescript-vim) | Fast TypeScript syntax (recommended for large files) | Built-in Vim 9.1 TypeScript syntax |
| [vim-jsx-typescript](https://github.com/peitalin/vim-jsx-typescript) | JSX syntax in `.tsx` files (requires typescript-vim) | Built-in typescriptreact syntax |

Vim plugins can generally be installed under `~/.vim/pack/plugins/start/<plugin-name>/`, preserving their whole directory trees. No downloaded plugin code is included in this repository. Some features also require external `git` / `rg` and compatible Vim compile features. **Open source does not mean that employer policy authorizes manually copying or installing executable plugin code.** Use approved company distribution processes.

## Keybindings

| Keys | Function |
| --- | --- |
| `Space e` or `F2` | Toggle file explorer |
| `Ctrl-p` or `Space f` | File-name search |
| `Space s` | Search file contents |
| `Space q`, `]q`, `[q` | Open quickfix / next / previous result |
| `Space t` | Open/hide right-hand terminal |
| `Ctrl-t` in terminal mode | Hide terminal; keep CLI running |
| `Ctrl-w N` in terminal mode | Enter terminal Normal mode |
| `Space g` | Git status |
| `Space r` | Check external file modifications |
| `Space w` | Save |
| `Ctrl-h/j/k/l` | Navigate windows (Normal mode) |

## Commands

- `:VWFiles fx` searches matching **filenames** recursively and lists them in quickfix.
- `:VWSearch calculatePrice` searches project contents with `rg`, fallback `git grep`, then `vimgrep`.
- `:Git diff` and `:Gdiffsplit` work when Fugitive is installed; otherwise use `:!git diff`.
- `:pwd` checks the search root; `:cd /path/to/project` changes it.

The built-in terminal needs Vim compiled with `+terminal`. The terminal buffer is hidden rather than killed so Claude can keep running. `autoread` / `checktime` refresh buffers with no unsaved local changes when Vim checks for external updates; this is not continuous filesystem watching. TypeScript and TSX syntax highlighting uses the built-in Vim runtime by default; installing `typescript-vim` and `vim-jsx-typescript` is recommended for large files to avoid scroll lag.

## Test

```sh
vim --version | grep -E 'terminal|syntax|packages'
./tests/smoke.sh
```

Smoke testing checks config load and basic search, **not** interactive layout or live Claude terminal behavior.

## Structure

```text
vimrc
config/base.vim
config/explorer.vim
config/search.vim
config/terminal.vim
config/git.vim
scripts/install.sh
tests/smoke.sh
```

## Theme: Midnight Workspace

This project includes `colors/midnight_workspace.vim` (pure Vimscript).
The `vimrc` loads it automatically; no extra plugin is needed.
For closest colors, use a true-color terminal (`:set termguicolors?`) and a dark terminal background.
Vim cannot always paint the terminal pane a different background from the editor; terminal output and window appearance vary with the terminal emulator.
To revert in the current session: `:colorscheme default`.

