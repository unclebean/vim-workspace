#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
TEMP="$(mktemp -d)"
trap 'rm -rf "$TEMP"' EXIT HUP INT TERM
mkdir -p "$TEMP/src/deep"
printf 'searchable value\n' > "$TEMP/src/deep/fx-context-mcp.md"
cat > "$TEMP/test.vim" <<END
execute 'source' fnameescape('$ROOT/vimrc')
if !exists('*VWFiles') || !exists('*VWSearch') || !exists('*VWTerminalToggle') || !exists('*VWExplorerToggle')
  cquit 11
endif
execute 'cd' fnameescape('$TEMP')
call VWFiles('fx')
if len(getqflist()) != 1
  cquit 12
endif
call VWSearch('searchable')
if empty(getqflist())
  cquit 13
endif
qall!
END
vim -Nu NONE -n -es -S "$TEMP/test.vim" > "$TEMP/output" 2>&1 || { cat "$TEMP/output"; echo 'FAILED'; exit 1; }
echo 'PASS: single vim-workspace configuration'
