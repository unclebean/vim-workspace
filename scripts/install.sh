#!/bin/sh
set -eu
if [ "$#" -ne 0 ]; then
  echo 'Usage: ./scripts/install.sh' >&2
  exit 2
fi
BASE="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
DEST="$HOME/.vim/vim-workspace"
mkdir -p "$DEST/config" "$DEST/colors"
cp "$BASE"/config/*.vim "$DEST/config/"
cp "$BASE"/colors/*.vim "$DEST/colors/"
cp "$BASE/vimrc" "$DEST/vimrc"
if [ -f "$HOME/.vimrc" ]; then
  BACKUP="$HOME/.vimrc.backup.$(date +%Y%m%d%H%M%S)"
  cp "$HOME/.vimrc" "$BACKUP"
  echo "Backed up existing vimrc to $BACKUP"
fi
cat > "$HOME/.vimrc" <<'END'
" vim-workspace loader
execute 'source' fnameescape(expand('~/.vim/vim-workspace/vimrc'))
END
printf 'Installed vim-workspace at %s\n' "$DEST"
