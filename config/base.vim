set nocompatible
set encoding=utf-8
syntax enable
filetype plugin indent on
let mapleader = ' '
set number relativenumber cursorline showmatch laststatus=2 scrolloff=4
set hidden confirm splitright splitbelow mouse=a
set backspace=indent,eol,start
set expandtab tabstop=2 shiftwidth=2 softtabstop=2 autoindent
set ignorecase smartcase incsearch hlsearch
set wildmenu wildmode=longest:full,full
set autoread updatetime=1000 lazyredraw redrawtime=500
set path+=**
set wildignore+=*/.git/*,*/node_modules/*,*/dist/*,*/build/*,*/target/*,*/.venv/*,*/__pycache__/*
if has('persistent_undo')
  set undofile
endif
augroup VimWorkspaceLanguages
  autocmd!
  autocmd BufRead,BufNewFile *.tsx setfiletype typescriptreact
  autocmd FileType java,python setlocal tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType javascript,typescript,typescriptreact,json,html,css setlocal tabstop=2 shiftwidth=2 softtabstop=2
augroup END
augroup VimWorkspaceReload
  autocmd!
  autocmd FocusGained,BufEnter,CursorHold * silent! checktime
augroup END
nnoremap <silent> <leader>w :write<CR>
nnoremap <silent> <leader>h :nohlsearch<CR>
nnoremap <silent> <leader>r :checktime<CR>
nnoremap <silent> <C-h> <C-w>h
nnoremap <silent> <C-j> <C-w>j
nnoremap <silent> <C-k> <C-w>k
nnoremap <silent> <C-l> <C-w>l
augroup TSXPerformance
  autocmd!
  autocmd FileType typescript,typescriptreact
        \ setlocal synmaxcol=120 nocursorline norelativenumber
augroup END
