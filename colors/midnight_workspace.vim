" Midnight Workspace — dark blue / lavender / mint, no third-party theme required.
" Designed for terminals supporting true color; 256-color fallback is included.
set background=dark
if exists('syntax_on')
  syntax reset
endif
if has('termguicolors') && ($COLORTERM =~? 'truecolor\|24bit' || $TERM =~? 'direct\|truecolor')
  set termguicolors
endif

hi clear
let g:colors_name = 'midnight_workspace'
hi Normal       guifg=#D9E1ED guibg=#252C36 ctermfg=253 ctermbg=236
hi NonText      guifg=#586579 guibg=#252C36 ctermfg=60 ctermbg=236
hi EndOfBuffer  guifg=#252C36 guibg=#252C36 ctermfg=236 ctermbg=236
hi LineNr       guifg=#64748B guibg=#252C36 ctermfg=67 ctermbg=236
hi CursorLineNr guifg=#B4A7F5 guibg=#2C3542 gui=bold ctermfg=147 ctermbg=237 cterm=bold
hi CursorLine   guibg=#2C3542 ctermbg=237
hi SignColumn   guifg=#8DA1B8 guibg=#252C36 ctermfg=109 ctermbg=236
hi VertSplit    guifg=#151C26 guibg=#151C26 ctermfg=234 ctermbg=234
hi WinSeparator guifg=#151C26 guibg=#151C26 ctermfg=234 ctermbg=234
hi StatusLine   guifg=#D9E1ED guibg=#344253 gui=bold ctermfg=253 ctermbg=239 cterm=bold
hi StatusLineNC guifg=#8F9FB2 guibg=#1C2530 ctermfg=109 ctermbg=235
hi Visual       guibg=#43516B ctermbg=60
hi Search       guifg=#101820 guibg=#E4C48A ctermfg=233 ctermbg=180
hi IncSearch    guifg=#101820 guibg=#8ECFC0 ctermfg=233 ctermbg=115
hi Pmenu        guifg=#D9E1ED guibg=#303B49 ctermfg=253 ctermbg=237
hi PmenuSel     guifg=#101820 guibg=#93C5FD ctermfg=233 ctermbg=117
hi Directory    guifg=#93C5FD ctermfg=117
hi Title        guifg=#B4A7F5 ctermfg=147
hi Comment      guifg=#8494A9 gui=italic ctermfg=103
hi Constant     guifg=#E6BD92 ctermfg=180
hi String       guifg=#85DBB3 ctermfg=114
hi Identifier   guifg=#D9E1ED ctermfg=253
hi Function     guifg=#93C5FD ctermfg=117
hi Statement    guifg=#BDAAF5 ctermfg=183
hi Conditional  guifg=#BDAAF5 ctermfg=183
hi Repeat       guifg=#BDAAF5 ctermfg=183
hi Type         guifg=#7BDAB0 ctermfg=114
hi PreProc      guifg=#86C4E8 ctermfg=110
hi Special      guifg=#E6BD92 ctermfg=180
hi Todo         guifg=#101820 guibg=#E6BD92 ctermfg=233 ctermbg=180
hi Error        guifg=#FCA5A5 guibg=#492E3B ctermfg=217 ctermbg=52
hi ErrorMsg     guifg=#FCA5A5 guibg=#252C36 ctermfg=217 ctermbg=236
hi WarningMsg   guifg=#E6BD92 ctermfg=180
hi Folded       guifg=#9CABC0 guibg=#303B49 ctermfg=110 ctermbg=237
hi FoldColumn   guifg=#9CABC0 guibg=#252C36 ctermfg=110 ctermbg=236
hi DiffAdd      guibg=#24473E ctermbg=23
hi DiffChange   guibg=#293E59 ctermbg=24
hi DiffDelete   guifg=#FCA5A5 guibg=#4C313B ctermfg=217 ctermbg=52
hi DiffText     guibg=#3E5B80 gui=bold ctermbg=60 cterm=bold
hi MatchParen   guifg=#101820 guibg=#8ECFC0 ctermfg=233 ctermbg=115
hi TabLine      guifg=#8F9FB2 guibg=#1C2530 ctermfg=109 ctermbg=235
hi TabLineSel   guifg=#D9E1ED guibg=#344253 gui=bold ctermfg=253 ctermbg=239
hi TabLineFill  guibg=#1C2530 ctermbg=235
hi link NERDTreeDir Directory
hi link NERDTreeFile Normal
hi link NERDTreeCWD Title
hi link netrwDir Directory
hi link netrwClassify Directory

" ANSI colors for newly opened Vim :terminal buffers (shell/Claude colors also depend on the CLI).
let g:terminal_ansi_colors = [
  \ '#101820', '#E88F99', '#85DBB3', '#E4C48A',
  \ '#93C5FD', '#BDAAF5', '#86C4E8', '#D9E1ED',
  \ '#586579', '#FCA5A5', '#9EF0C9', '#F2D8A1',
  \ '#B0D8FF', '#D3C3FF', '#A7DCF3', '#FFFFFF'
  \ ]
