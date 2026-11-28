#!/bin/sh
# Review each source and check company policy before executing.
set -eu
root="$HOME/.vim/pack/review/start"
mkdir -p "$root"
install_plugin() {
  name="$1"; repo="$2"
  if [ -d "$root/$name/.git" ]; then
    printf 'Already installed: %s\n' "$name"
  elif [ -e "$root/$name" ]; then
    printf 'Existing non-Git directory, skipping: %s\n' "$name"
  else
    git clone --depth=1 "https://github.com/$repo.git" "$root/$name"
  fi
}
install_plugin nerdtree preservim/nerdtree
install_plugin ctrlp ctrlpvim/ctrlp.vim
install_plugin grepper mhinz/vim-grepper
install_plugin fugitive tpope/vim-fugitive
install_plugin gitgutter airblade/vim-gitgutter
install_plugin typescript-vim leafgarland/typescript-vim
install_plugin vim-jsx-typescript peitalin/vim-jsx-typescript
printf '\nInstalled. Restart Vim; run :helptags ALL if help is not yet indexed.\n'
