" Right-hand toggleable terminal; hidden buffers keep the shell / Claude alive.
let g:vw_terminal_bufnr = -1
let g:vw_terminal_width = 70

function! VWTerminalToggle() abort
  if !has('terminal')
    echohl WarningMsg | echom 'This Vim lacks +terminal. Use an external terminal.' | echohl None
    return
  endif

  if g:vw_terminal_bufnr > 0 && bufexists(g:vw_terminal_bufnr)
    let l:wins = win_findbuf(g:vw_terminal_bufnr)
    let l:here = win_getid()
    " A terminal could have been opened in another tab; hide only in this tab.
    for l:w in l:wins
      if win_id2tabwin(l:w)[0] == tabpagenr()
        call win_gotoid(l:w)
        hide
        if win_id2win(l:here) > 0
          call win_gotoid(l:here)
        endif
        return
      endif
    endfor
    execute 'botright ' . g:vw_terminal_width . 'vsplit'
    execute 'buffer ' . g:vw_terminal_bufnr
    startinsert
    return
  endif

  execute 'botright ' . g:vw_terminal_width . 'vnew'
  execute 'terminal ++curwin'
  let g:vw_terminal_bufnr = bufnr('%')
endfunction
nnoremap <silent> <leader>t :call VWTerminalToggle()<CR>
" Vim terminal-mode maps may be unavailable on very old Vim builds.
if has('terminal')
  tnoremap <silent> <C-t> <C-w>:call VWTerminalToggle()<CR>
endif
