" Plugin-free filename search: :VWFiles fx (quickfix with full paths).
function! VWFiles(keyword) abort
  if empty(a:keyword)
    echo 'Usage: :VWFiles keyword'
    return
  endif
  " Treat keyword literally; glob wildcards are intentionally not supported.
  let l:needle = escape(a:keyword, '*?[]\\')
  let l:matches = globpath(getcwd(), '**/*' . l:needle . '*', 0, 1)
  let l:skip = '\v[\\/](\.git|node_modules|dist|build|target|\.venv|__pycache__)[\\/]'
  let l:items = []
  for l:file in l:matches
    if filereadable(l:file) && l:file !~# l:skip
      call add(l:items, {'filename': l:file, 'lnum': 1, 'text': fnamemodify(l:file, ':.')})
    endif
  endfor
  call setqflist([], 'r', {'title': 'Files: ' . a:keyword, 'items': l:items})
  if empty(l:items)
    echo 'No filenames match: ' . a:keyword
  else
    copen
    echo len(l:items) . ' matching files'
  endif
endfunction
command! -nargs=1 VWFiles call VWFiles(<q-args>)

" Project content search: rg (if installed), else git grep, else Vim vimgrep.
function! VWSearch(keyword) abort
  if empty(a:keyword)
    echo 'Usage: :VWSearch keyword'
    return
  endif
  let l:root = getcwd()
  if executable('rg')
    let l:cmd = 'rg --vimgrep --no-heading --smart-case --glob !.git --glob !node_modules --glob !dist --glob !build --glob !target -- ' . shellescape(a:keyword) . ' ' . shellescape(l:root)
    let l:lines = systemlist(l:cmd)
    let l:status = v:shell_error
    if l:status > 1
      echohl ErrorMsg | echom 'rg failed: ' . join(l:lines, ' ') | echohl None
      return
    endif
    call setqflist([], 'r', {'title': 'Search: ' . a:keyword, 'lines': l:lines, 'efm': '%f:%l:%c:%m'})
  elseif executable('git') && !empty(systemlist('git -C ' . shellescape(l:root) . ' rev-parse --show-toplevel 2>/dev/null'))
    let l:cmd = 'git -C ' . shellescape(l:root) . ' grep -n -- ' . shellescape(a:keyword)
    let l:lines = systemlist(l:cmd)
    if v:shell_error > 1
      echohl ErrorMsg | echom 'git grep failed' | echohl None
      return
    endif
    call setqflist([], 'r', {'title': 'Search: ' . a:keyword, 'lines': l:lines, 'efm': '%f:%l:%m'})
  else
    try
      execute 'silent vimgrep /' . escape(a:keyword, '/\\') . '/gj **/*'
    catch /^Vim\%((\a\+)\)\=:E480/
      call setqflist([], 'r')
    endtry
  endif
  if empty(getqflist())
    echo 'No content matches: ' . a:keyword
  else
    copen
  endif
endfunction
command! -nargs=1 VWSearch call VWSearch(<q-args>)

" Use CtrlP when present; otherwise use native search.
function! VWFindPrompt() abort
  let l:q = input('File name contains: ')
  if !empty(l:q) | call VWFiles(l:q) | endif
endfunction
function! VWSearchPrompt() abort
  let l:q = input('Search contents: ')
  if !empty(l:q) | call VWSearch(l:q) | endif
endfunction
function! VWFindAction() abort
  if exists(':CtrlP') == 2
    CtrlP
  else
    call VWFindPrompt()
  endif
endfunction
function! VWSearchAction() abort
  " Native search always works even when Grepper isn't present.
  call VWSearchPrompt()
endfunction
nnoremap <silent> <C-p> :call VWFindAction()<CR>
nnoremap <silent> <leader>f :call VWFindAction()<CR>
nnoremap <silent> <leader>s :call VWSearchAction()<CR>
nnoremap <silent> <leader>q :copen<CR>
nnoremap <silent> ]q :cnext<CR>
nnoremap <silent> [q :cprevious<CR>
