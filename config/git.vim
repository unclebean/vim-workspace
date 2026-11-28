set diffopt+=vertical
function! VWGitStatus() abort
  if exists(':Git') == 2
    Git
    return
  endif
  if !executable('git')
    echohl WarningMsg | echom 'git not found' | echohl None
    return
  endif
  " Scratch buffer; command is fixed (no user-supplied shell input).
  botright new
  setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted
  setlocal modifiable
  silent execute '0read !git status --short --branch'
  silent 1delete _
  setlocal nomodifiable
  file [GitStatus]
endfunction
nnoremap <silent> <leader>g :call VWGitStatus()<CR>
" Also available without fugitive: :!git diff, :!git blame %
