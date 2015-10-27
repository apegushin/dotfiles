" get vundle to install plugins
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

" vundle to manage vundle
Bundle 'gmarik/Vundle.vim'
Plugin 'scrooloose/nerdtree'
Plugin 'bling/vim-airline'
Bundle 'majutsushi/tagbar.git'
Bundle 'kien/ctrlp.vim'
Bundle 'godlygeek/csapprox'
Plugin 'morhetz/gruvbox'
Plugin 'tpope/vim-fugitive'
Plugin 'NLKNguyen/papercolor-theme'
Plugin 'flazz/vim-colorschemes'
Plugin 'kristijanhusak/vim-hybrid-material'

call vundle#end()
filetype plugin indent on

if has("gui_running")
    set background=light
    "set background=dark
    " to see if there are ones you like do :AirlineTheme
    let g:airline_theme='hybrid'
    "let g:airline_theme='lucius'
    colorscheme hybrid-light
    "colorscheme PaperColor
    "colorscheme earthburn
    "colorscheme peaksea
    "colorscheme gruvbox
    "colorscheme codeschool
    set guioptions-=m  "remove menu bar
    set guioptions-=T  "remove toolbar
    set guioptions-=r  "remove right-hand scroll bar
    set guioptions-=L  "remove left-hand scroll bar
    set guifont=Inconsolata\ 10
    "set guifont=Hack\ 10
    "set guifont=Ubuntu\ Mono\ 11
    "hi Cursor guibg=lightgreen guifg=yellow
else
    "set background=dark
    "colorscheme gruvbox
    set background=light
    colorscheme hybrid-light
    "colorscheme PaperColor
    "colorscheme solarized
    "colorscheme earthburn
    "colorscheme peaksea
    " to see if there are ones you like do :AirlineTheme
    let g:airline_theme='silver'
endif

" to search without wrapping
" set nowrapscan
set nocompatible
set cc=79
set noswapfile
" autosave on :make, etc.
set autowrite
set splitright
set splitbelow
set nowrap

" global is the default for replace
set gdefault

" ignore case during search, but not if one of the letters is upper case
set ignorecase
set smartcase

" when closing tab, remove the buffer
set nohidden

" line numbers
set number
set relativenumber

" tmux slow scroll
set ttyfast

inoremap jj <ESC>

set backspace=indent,eol,start

" To ignore plugin indent changes, instead use:
" filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" NERDtree options
let NERDTreeIgnore = ['\.o$', '\.d$']

" netrw hide .d and .o files from the explorer
let g:netrw_list_hide= '.*\.d$,.*\.o$'

"ctrlp settings
set runtimepath^=~/.vim/bundle/ctrlp.vim
" OneFS has 137000 files, see if they all can be scanned
let g:ctrlp_by_filename = 1
let g:ctrlp_max_files = 150000
let g:ctrlp_working_path_mode = 'ra'
let g:ctrlp_match_window = 'bottom,order:ttb,min:1,max:16,results:16'

" tabline settings (always show, format)
set showtabline=2

" vim airline (status line and tab(?) settings
" vim-powerline symbols
"let g:airline_left_sep          = '⮀'
"let g:airline_left_alt_sep      = '⮁'
"let g:airline_right_sep         = '⮂'
"let g:airline_right_alt_sep     = '⮃'
"let g:airline_branch_prefix     = '⭠'
"let g:airline_readonly_symbol   = '⭤'
"let g:airline_linecolumn_prefix = '⭡'
let g:airline_powerline_fonts = 1
let g:airline_section_warning = 0
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_nr_show = 0
" configure the formatting of filenames (see |filename-modifiers|)
let g:airline#extensions#tabline#fnamemod = ':t'
let g:airline#extensions#tabline#show_buffers = 1
" tab_nr_type 0 is for #splits and >0 for tab-number
let g:airline#extensions#tabline#tab_nr_type = 1
" so ask for tab number but then specify that you don't want it :)
let g:airline#extensions#tabline#show_tab_nr = 0

" make quickfix window occupy the whole width
au FileType qf wincmd K

" Save/save and close buffer/save and close vim shortcuts
noremap <c-s> :update<CR>
vnoremap <c-s> <C-C>:update<CR>
inoremap <c-s> <C-O>:update<CR>

map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

" break a line by hitting K in normal mode.
nnoremap K i<CR><Esc>

" Moving around
nnoremap <C-T> :tabnew<CR>
nnoremap <silent> <F2> :tabnext<CR>
nnoremap <silent> <F3> :tabprevious<CR>
nnoremap <silent> <F4> :bp<CR>
nnoremap <silent> <F5> :bn<CR>
nnoremap <silent> <F6> :wincmd f<CR>
nnoremap <silent> <F7> :vertical wincmd f<CR>

" Show tabs and trailing whitespace.
set list
set listchars=tab:⇢\ ,extends:#,nbsp:.
" possible tab symbols: → ⇢ → ↦ ⤏

" Automatically insert a closing brace if {<cr> is typed.
"inoremap {<cr> {<cr>}<esc>O<tab>

" Always show the status bar, and use a particular format.
set laststatus=2
set ruler

" Clear highlighting done by search.
map <silent> \ :let @/=""<cr>

set cscopequickfix=s-,g-,t-,f-,i-,c-,d-,e-

" buffer and Tagbar navigation
nnoremap <leader>g :TagbarOpenAutoClose<CR>

" Leader related convinience shortcuts
let mapleader=" "
nnoremap <leader>q :q<CR>
nnoremap <leader>v :vsplit<CR>
nnoremap <leader>s :split<CR>
nnoremap <leader>c :copen 6<CR>
nnoremap <leader>C :cclose<CR>
nnoremap <leader><TAB> <C-w><C-w>
nnoremap <leader>y :cd %:p:h<CR>
"nnoremap <leader>m :make!<CR>

nnoremap <leader><Up> <C-w>-
nnoremap <leader><Down> <C-w>+
nnoremap <leader><Left> <C-w><
nnoremap <leader><Right> <C-w>>
nnoremap <leader>= <C-w>=

nnoremap <leader><Tab> :bn<CR>
nnoremap <leader>ls :set cc=79<CR>
nnoremap <leader>lh :set cc=800<CR>

nmap <leader>o :E.<CR>
nmap <leader>so :Se.<CR>
nmap <leader>vo :Vex.<CR>
nmap <leader>b :Bclose<CR>

" Open my vimrc file to quickly edit it
nnoremap <silent> <leader>ev :e $MYVIMRC<CR>
nnoremap <silent> <leader>m :source $MYVIMRC<CR>

" remove trailing whitespaces with leader+rw
nnoremap <silent> <leader>rw :let _s=@/<Bar>:%s/\s\+$//e<Bar>:let @/=_s<Bar>:nohl<CR>
" Cool tab completion stuff
set wildmenu
set wildmode=list:longest,full

" In normal and visual mode use Tab to move around
nnoremap <tab> %
vnoremap <tab> %

" The default vimrc file for Isilon IQ nodes.

" When started as "evim", evim.vim will already have done these settings.
if v:progname =~? "evim"
  finish
endif

" Use Vim settings, rather then Vi settings (much better!).
" This must be first, because it changes other options as a side effect.
set bs=2
set autoindent		" always set autoindenting on

" allow backspacing over everything in insert mode
set backspace=indent,eol,start

if has("vms")
  set nobackup		" do not keep a backup file, use versions instead
else
"  set backup		" keep a backup file
  set nobackup		" keep a backup file
endif
set history=50		" keep 50 lines of command line history
set ruler		" show the cursor position all the time
set showcmd		" display incomplete commands
set incsearch		" do incremental searching

let loaded_matchparen=1 " do not highlight matching parenthesis
set showmatch           " but jump from one to another to see which one gets closed

" For Win32 GUI: remove 't' flag from 'guioptions': no tearoff menu entries
" let &guioptions = substitute(&guioptions, "t", "", "g")

" Don't use Ex mode, use Q for formatting
" map Q gq

" This is an alternative that also works in block mode, but the deleted
" text is lost and it only works for putting the current register.
"vnoremap p "_dp

if &t_Co > 1
  syntax on
  syntax enable
  set hlsearch
endif
fixdel

" Switch syntax highlighting on, when the terminal has colors
" Also switch on highlighting the last used search pattern.
if &t_Co > 2 || has("gui_running")
  syntax on
  set hlsearch
endif

if &term ==? "xterm"
  set t_Sb=^[4%dm
  set t_Sf=^[3%dm
  set ttymouse=xterm2
endif

" Only do this part when compiled with support for autocommands.
if has("autocmd")

  " Enable file type detection.
  " Use the default filetype settings, so that mail gets 'tw' set to 72,
  " 'cindent' is on in C files, etc.
  " Also load indent files, to automatically do language-dependent indenting.
  " Put these in an autocmd group, so that we can delete them easily.
  augroup vimrcEx
  au!

  " For all text files set 'textwidth' to 78 characters.
  autocmd FileType text setlocal textwidth=78

  " When editing a file, always jump to the last known cursor position.
  " Don't do it when the position is invalid or when inside an event handler
  " (happens when dropping a file on gvim).
  autocmd BufReadPost *
    \ if line("'\"") > 0 && line("'\"") <= line("$") |
    \   exe "normal g`\"" |
    \ endif

  augroup END

" -- Isilon: From http://svn.python.org/projects/python/trunk/Misc/Vim/vimrc

" vimrc file for following the coding standards specified in PEP 7 & 8.
"
" To use this file, source it in your own personal .vimrc file (``source
" <filename>``) or, if you don't have a .vimrc file, you can just symlink to it
" (``ln -s <this file> ~/.vimrc``).  All options are protected by autocmds
" (read below for an explanation of the command) so blind sourcing of this file
" is safe and will not affect your settings for non-Python or non-C files.
"
"
" All setting are protected by 'au' ('autocmd') statements.  Only files ending
" in .py or .pyw will trigger the Python settings while files ending in *.c or
" *.h will trigger the C settings.  This makes the file "safe" in terms of only
" adjusting settings for Python and C files.
"
" Only basic settings needed to enforce the style guidelines are set.
" Some suggested options are listed but commented out at the end of this file.

" Number of spaces that a pre-existing tab is equal to.
" For the amount of space used for a new tab use shiftwidth.
au BufRead,BufNewFile *py,*pyw,*.c,*.cxx,*.cpp,*.h set tabstop=8

" What to use for an indent.
" This will affect Ctrl-T and 'autoindent'.
" Python: 4 spaces
" C: tabs (pre-existing files) or 4 spaces (new files)
au BufRead,BufNewFile *.py,*pyw set shiftwidth=4
au BufRead,BufNewFile *.py,*.pyw set expandtab
fu Select_c_style()
    set shiftwidth=8
    set noexpandtab
"    if search('^\t', 'nw', 500)
"        set shiftwidth=8
"        set noexpandtab
"    el
"        set shiftwidth=4
"        set expandtab
"    en
endf
au BufRead,BufNewFile *.c,*.cxx,*.cpp,*.h,*.hpp,*.diff call Select_c_style()
" Add highlighting for function definition in C++
function! EnhanceCppSyntax()
    syn match cppFuncDef "::\~\?\zs\h\w*\ze([^)]*\()\s*\(const\)\?\)\?$"
    hi def link cppFuncDef Special
endfunction
autocmd Syntax cpp call EnhanceCppSyntax()

au BufRead,BufNewFile Makefile* set noexpandtab

" Use the below highlight group when displaying bad whitespace is desired.
highlight BadWhitespace ctermbg=red guibg=#A70606

" Display tabs at the beginning of a line in Python mode as bad.
au BufRead,BufNewFile *.py,*.pyw match BadWhitespace /^\t\+/
" Make trailing whitespace be flagged as bad.
au BufRead,BufNewFile *.py,*.pyw,*.c,*.cxx,*.cpp,*.h match BadWhitespace /\s\+$/

" Wrap text after a certain number of characters
" Python: 79
" C: 79
au BufRead,BufNewFile *.py,*.pyw,*.c,*.cxx,*.cpp,*.h set textwidth=79

" Turn off settings in 'formatoptions' relating to comment formatting.
" - c : do not automatically insert the comment leader when wrapping based on
"    'textwidth'
" - o : do not insert the comment leader when using 'o' or 'O' from command mode
" - r : do not insert the comment leader when hitting <Enter> in insert mode
" Python: not needed
" C: prevents insertion of '*' at the beginning of every line in a comment
au BufRead,BufNewFile *.c,*.cxx,*.cpp,*.h set formatoptions-=c formatoptions-=o formatoptions-=r

" Use UNIX (\n) line endings.
" Only used for new files so as to not force existing files to change their
" line endings.
" Python: yes
" C: yes
au BufNewFile *.py,*.pyw,*.c,*.cxx,*.cpp,*.h set fileformat=unix


" ----------------------------------------------------------------------------
" The following section contains suggested settings.  While in no way required
" to meet coding standards, they are helpful.

" Set the default file encoding to UTF-8: ``set encoding=utf-8``

" Puts a marker at the beginning of the file to differentiate between UTF and
" UCS encoding (WARNING: can trick shells into thinking a text file is actually
" a binary file when executing the text file): ``set bomb``

" For full syntax highlighting:
"``let python_highlight_all=1``
"``syntax on``

" Automatically indent based on file type: ``filetype indent on``
" Keep indentation level from previous line: ``set autoindent``

" Folding based on indentation: ``set foldmethod=indent``

" -- END Isilon

endif " has("autocmd")

" works for peaksea theme:
"hi ColorColumn guibg=#CFC8C8
"hi SpecialKey guibg=#CFC8C8

" works for PaperColor theme:
hi ColorColumn guibg=#E9E9E9
hi SpecialKey guibg=#E9E9E9
