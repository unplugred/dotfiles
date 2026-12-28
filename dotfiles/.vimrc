" vimplug
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
	silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
	autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.local/share/nvim/plugged')
" ctrl n fern
Plug 'lambdalisue/nerdfont.vim', { 'on': 'Fern' }
Plug 'lambdalisue/glyph-palette.vim', { 'on': 'Fern' }
Plug 'lambdalisue/fern.vim', { 'on': 'Fern' }
Plug 'lambdalisue/fern-renderer-nerdfont.vim', { 'on': 'Fern' }
Plug 'lambdalisue/fern-git-status.vim', { 'on': 'Fern' }
" ctrl p to look for files
Plug 'ctrlpvim/ctrlp.vim'
" recent files
Plug 'gpanders/vim-oldfiles'
" focus mode
Plug 'junegunn/limelight.vim', { 'on': 'Goyo' }
Plug 'junegunn/goyo.vim', { 'on': 'Goyo' }
" css colors highlighted
Plug 'ap/vim-css-color'
" color theme
Plug 'danilo-augusto/vim-afterglow'
" git diff
Plug 'mhinz/vim-signify'
" rainbow parentheses
Plug 'junegunn/rainbow_parentheses.vim'
" ale
Plug 'dense-analysis/ale'
" airline
Plug 'vim-airline/vim-airline'
Plug 'preservim/tagbar'
call plug#end()

" root directory to current file
set autochdir

" wild menu
set wildmenu

" hide unnecessary bottom bar
set cmdheight=1
"lua vim.o.ls=0
lua vim.o.ch=0

" airline
let g:airline_theme='meltheme'
let g:airline_powerline_fonts=1
let g:airline_mode_map = {
	\ 't' : 'T',
	\ 'c' : 'C',
	\ 'n' : 'N',
	\ 'R' : 'R',
	\ 'v' : 'V',
	\ 'V' : 'V',
	\ '': 'V',
	\ 'i' : 'I'}
let g:airline_detect_spell=0
let g:airline_detect_spelllang=0
let g:airline_section_c = '%<%f%m %#__accent_red#%{airline#util#wrap(airline#parts#readonly(),0)}%#__restore__# %{airline#extensions#tagbar#currenttag()}%'
let g:airline_section_x=''
let g:airline#parts#ffenc#skip_expected_string='utf-8[unix]'
let g:airline_symbols={}
let g:airline_symbols.linenr=' '
let g:airline_symbols.colnr=' '
let g:airline_symbols.maxlinenr=''
let g:airline#extensions#whitespace#mixed_indent_algo=2
let g:airline#extensions#ale#enabled=0
let g:airline_skip_empty_sections=1
let g:airline#extensions#tagbar#enabled = 1
let g:airline#extensions#tagbar#flags = 'f'

" window title
set title titlestring=%t\ \ %m
set noicon

" line numbers
set nu
set rnu

" show current line
set cursorline

" show whitespace
set listchars=tab:>-,trail:~,extends:>,precedes:<,space:·
set list

" font
if has("macunix")
	set guifont=IBM\ 3270\ Nerd\ Font:h15:#h-slight
else
	set guifont=IBM\ 3270\ Nerd\ Font:h12:#h-slight
endif
" set guifont=FiraCode\ Nerd\ Font\ Mono\ Med:h18
set encoding=UTF-8

" rainbow parentheses
let g:rainbow#pairs=[['(', ')'], ['[', ']']]
au VimEnter * RainbowParentheses

" zoom hotkeys
let g:neovide_scale_factor=1.0
function! ChangeScaleFactor(delta)
	let g:neovide_scale_factor=g:neovide_scale_factor * a:delta
	redraw!
endfunction
nnoremap <expr><C-ScrollWheelUp> ChangeScaleFactor(1.05)
nnoremap <expr><C-ScrollWheelDown> ChangeScaleFactor(1/1.05)

" transparency hotkeys
function! ChangeTransparency(delta)
	let g:neovide_opacity=g:neovide_opacity + a:delta
	redraw!
endfunction
noremap <expr><C-S-ScrollWheelUp> ChangeTransparency(0.02)
noremap <expr><C-S-ScrollWheelDown> ChangeTransparency(-0.02)

" scroll speed
let g:neovide_scroll_animation_length=0.2

" spell check
setlocal spell spelllang=en_us

" focus mode
set scrolloff=5
function! s:goyo_enter()
	Limelight
	set scrolloff=20
endfunction
function! s:goyo_leave()
	Limelight!
	set scrolloff=5
endfunction
autocmd! User GoyoEnter nested call <SID>goyo_enter()
autocmd! User GoyoLeave nested call <SID>goyo_leave()

" tabs superiority
set tabstop=4
set shiftwidth=4
set noexpandtab
autocmd FileType python setlocal noexpandtab

" color theme
let g:afterglow_blackout=1
color habamax
highlight Normal guibg=black
set background=dark
let g:terminal_color_0 ='#4e4e4e'
let g:terminal_color_1 ='#d68787'
let g:terminal_color_2 ='#5f865f'
let g:terminal_color_3 ='#d8af5f'
let g:terminal_color_4 ='#85add4'
let g:terminal_color_5 ='#d7afaf'
let g:terminal_color_6 ='#87afaf'
let g:terminal_color_7 ='#d0d0d0'
let g:terminal_color_8 ='#626262'
let g:terminal_color_9 ='#d75f87'
let g:terminal_color_10='#87af87'
let g:terminal_color_11='#ffd787'
let g:terminal_color_12='#add4fb'
let g:terminal_color_13='#ffafaf'
let g:terminal_color_14='#87d7d7'
let g:terminal_color_15='#e4e4e4'
"highlight Terminal guibg='#3a3a3a'
"highlight Terminal guifg='#d0d0d0'

" transparency
let g:neovide_opacity=0.9
set pumblend=40
set winblend=40
if !exists("g:neovide")
	highlight Normal guibg=none
	highlight NonText guibg=none
	highlight Normal ctermbg=none
	highlight NonText ctermbg=none
endif
highlight StatusLineTerm cterm=NONE gui=NONE
highlight StatusLineTermNC cterm=NONE gui=NONE
highlight StatusLine cterm=NONE gui=NONE
highlight StatusLineNC cterm=NONE gui=NONE

" fern binding
let g:fern#renderer="nerdfont"
let g:fern#default_hidden=1
map <C-n> :Fern . -reveal=% -drawer -toggle<CR>

" ctrlp ignore
set wildignore+=.git,.git/*,.vscode,.vscode/*
let g:ctrlp_custom_ignore = '\v[\/]build(_windows|_linux|_mac|)$'

" recent files
map <C-o> <Plug>(Oldfiles)
augroup oldfiles
	autocmd!
	autocmd FileType qf if get(w:, 'quickfix_title') =~# 'Oldfiles' | nnoremap <buffer> <CR> <CR>:cclose<CR> | endif
augroup END

" disable bells
set noerrorbells

" auto indent
set autoindent

" no new line at end of file
set nofixendofline

" correct syntax highlighting
au BufNewFile,BufRead *.ejs set filetype=html
au BufNewFile,BufRead *.pyon set filetype=python

" ale
let g:ale_linters = {
\	'text': ['cspell','languagetool','proselint'],
\	'cpp': ['ccls', 'clazy', 'cppcheck', 'cpplint', 'cquery', 'cspell', 'flawfinder']
\}
let g:ale_warn_about_trailing_whitespace=1

" smart case searching
set ignorecase
set smartcase

" enable mouse cuz im not a nerd
set mouse=a
aunmenu PopUp.How-to\ disable\ mouse
aunmenu PopUp.-1-

" neovide settings
let g:neovide_remember_window_size=v:true
let g:neovide_hide_mouse_when_typing=v:true
let g:neovide_theme='dark'
let g:neovide_progress_bar_height = 2
let g:neovide_progress_bar_animation_speed = 15000
let g:neovide_progress_bar_hide_delay = 0

" particles dont judge
let g:neovide_cursor_vfx_mode="pixiedust"
let g:neovide_cursor_vfx_particle_density=0.7
let g:neovide_cursor_vfx_particle_lifetime=0.6

" zsh
set shell=zsh
if has("win32")
	let $CHERE_INVOKING=1
	set shellcmdflag=--login\ -c
	set shellxquote=\"
"	set shellslash
	let $PATH.=';C:\cygwin64\bin'
endif
