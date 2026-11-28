" Only one startup handler, so an extra navigation pane is not created.
let g:NERDTreeWinPos = 'left'
let g:NERDTreeWinSize = 30
let g:NERDTreeShowHidden = 1
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 25

function! VWExplorerToggle() abort
  if exists(':NERDTreeToggle') == 2
    NERDTreeToggle
  else
    Lexplore
  endif
endfunction
function! VWExplorerStart() abort
  " `vim .` creates a netrw directory buffer; replace it first.
  if argc() == 1 && isdirectory(argv(0))
    enew
  endif
  call VWExplorerToggle()
  " Return focus to the editor, if a separate window exists.
  if winnr('$') > 1
    wincmd p
  endif
endfunction
nnoremap <silent> <leader>e :call VWExplorerToggle()<CR>
nnoremap <silent> <F2> :call VWExplorerToggle()<CR>
augroup VimWorkspaceExplorer
  autocmd!
  autocmd VimEnter * call VWExplorerStart()
augroup END
