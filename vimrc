" vim-workspace: one configuration, optional plugins with native fallbacks.
let s:root = fnamemodify(expand('<sfile>:p'), ':h')
for s:module in ['base', 'search', 'explorer', 'terminal', 'git']
  execute 'source' fnameescape(s:root . '/config/' . s:module . '.vim')
endfor
unlet s:module
