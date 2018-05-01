" Ignore indents caused by parentheses in FreeBSD style.
function! IgnoreParenIndent()
    let indent = cindent(v:lnum)

    if indent > 4000
        if cindent(v:lnum - 1) > 4000
            return indent(v:lnum - 1)
        else
            return indent(v:lnum - 1) + 4
        endif
    else
        return (indent)
    endif
endfun

set cindent
set cinoptions=(4200,u4200,+0.5s,*500,:0,t0,U4200
set indentexpr=IgnoreParenIndent()
set indentkeys=0{,0},0),:,0#,!^F,o,O,e
set noexpandtab
set shiftwidth=8
set tabstop=8

set cursorline

syntax on
syntax enable

" get vundle to install plugins
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

Plugin 'gmarik/Vundle.vim'
Plugin 'scrooloose/nerdtree'
Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'
Plugin 'octol/vim-cpp-enhanced-highlight'
Plugin 'majutsushi/tagbar.git'
Plugin 'simplyzhao/cscope_maps.vim'
Plugin 'moll/vim-bbye'
Plugin 'tpope/vim-fugitive'
Plugin 'ctrlpvim/ctrlp.vim'
Plugin 'junegunn/fzf'
Plugin 'junegunn/fzf.vim'
Plugin 'rking/ag.vim'
Plugin 'tpope/vim-surround'
Plugin 'tpope/vim-repeat'
Plugin 'flazz/vim-colorschemes'
Plugin 'scrooloose/nerdcommenter'
Plugin 'xolox/vim-colorscheme-switcher'
Plugin 'xolox/vim-misc'
Plugin 'morhetz/gruvbox'

" these are all superseeded by the vim-colorschemes plugin above
"Plugin 'therubymug/vim-pyte'
"Plugin 'morhetz/gruvbox'
"Plugin 'mkarmona/materialbox'
"Plugin 'NLKNguyen/papercolor-theme'
"Plugin 'kristijanhusak/vim-hybrid-material'
"Plugin 'scwood/vim-hybrid'
"Plugin 'daddye/soda.vim'
"Plugin 'jonathanfilip/vim-lucius'
"Plugin 'reedes/vim-colors-pencil'

call vundle#end()
filetype plugin on
filetype plugin indent on

" favorite schemes are: gruvbox, codeschool, lucius, soda, kalisi
" biogoo, blueshift, cascadia, colorsbox-faff, hybrid-light, ironman
" kaltex, kalt, lightning, louver, moria, osx_like, simpleandfriendly
" simplon
if has("gui_running")
    set guioptions-=m  "remove menu bar
    set guioptions-=T  "remove toolbar
    set guioptions-=r  "remove right-hand scroll bar
    set guioptions-=L  "remove left-hand scroll bar
    set guifont=Droid\ Sans\ Mono\ for\ Powerline\ 9
    "set guifont=DejaVu\ Sans\ Mono\ for\ Powerline\ 9
    colorscheme donbass
    "colorscheme seoul256-light
    "colorscheme colorzone
    "colorscheme google
    let g:airline_theme='sol'
    let g:airline_powerline_fonts = 1
else
    " Nice liht theme
    "colorscheme reliable
    colorscheme morning
    "colorscheme herokudoc
    "colorscheme manxome

    " Nice dark theme
    "colorscheme ekvoli

    "colorscheme dusk
    "colorscheme donbass
    "colorscheme DevC++
    "colorscheme morning
    "colorscheme clarity
    "colorscheme doriath
    "colorscheme eclipse
    "let g:airline_theme='gruvbox'
    "colorscheme osx_like
    "let g:airline_theme='molokai'
    let g:airline_theme='sol'
    "let g:airline_powerline_fonts = 0
endif

" highlight the active split/window
augroup BgHighlight
    autocmd!
    autocmd WinEnter * set cursorline
    autocmd WinEnter * set cc=80
    autocmd WinLeave * set nocursorline
    autocmd WinLeave * set cc=0
augroup END

" highlight system.types/stat files as C-files
augroup StatTypesHighlight
	au BufRead,BufNewFile *.stat setfiletype cpp
	au BufRead,BufNewFile *.types setfiletype cpp
augroup END
" general settings
set nobackup
set nocompatible
set ttyfast
set lazyredraw
set noswapfile
set history=500

" Always show the status bar, and use a particular format.
set laststatus=2
set ruler

" global is the default for replace
set gdefault
" ignore case during search, but not if one of the letters is upper case
set ignorecase
set smartcase

"set mouse=a

" highlight all strings that match search pattern
set hlsearch
" to move to the first occurence of search pattern
set incsearch

" make quickfix window occupy the whole width
au FileType qf wincmd K

" to search without wrapping
" set nowrapscan
set cc=80

" autosave on :make, etc.
set autowrite
set splitright
set splitbelow
set nowrap

" when closing tab, remove the buffer
set nohidden

" line numbers
"set number
"set relativenumber
"set nonumber
"set norelativenumber

set backspace=indent,eol,start

" key bindings
nnoremap <c-t> :FZF<CR>
nnoremap <c-b> :CtrlPBuffer<CR>

inoremap jj <ESC>

" NERDtree options
map <F8> <Esc>:NERDTree<CR><Esc>
let NERDTreeIgnore = ['\.o$', '\.d$']

" netrw hide .d and .o files from the explorer
let g:netrw_list_hide= '.*\.d$,.*\.o$'

" tabline settings (always show, format)
set showtabline=2

" vim airline status line settings
let g:airline_left_sep=''
let g:airline_right_sep=''
let g:airline_section_warning = 0
let g:airline_section_c = '%t'
let g:airline#extensions#branch#enabled = 1
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_nr_show = 0
" configure the formatting of filenames (see |filename-modifiers|)
let g:airline#extensions#tabline#fnamemod = ':t'
let g:airline#extensions#tabline#show_buffers = 1
" tab_nr_type 0 is for #splits and >0 for tab-number
let g:airline#extensions#tabline#tab_nr_type = 1
" so ask for tab number but then specify that you don't want it :)
let g:airline#extensions#tabline#show_tab_nr = 0
let g:airline#extensions#tabline#left_sep = ' '
let g:airline#extensions#tabline#left_alt_sep = '|'
" don't want a function name at expense of a git branch or filename
let g:airline#extensions#tagbar#enabled = 0

" ctrlp extension settings
let g:ctrlp_match_window = 'bottom,order:btt,min:3,max:30,results:50'
let g:ctrlp_switch_buffer = 0

" Save/save and close buffer/save and close vim shortcuts
noremap <C-s> :update<CR>
vnoremap <C-s> <C-C>:update<CR>
inoremap <C-s> <C-O>:update<CR>

nnoremap <M-p> "0p
vnoremap <M-p> "0p

map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

" break a line by hitting K in normal mode.
nnoremap K i<CR><Esc>

" Moving around
nnoremap <silent> <F2> :tabnew<CR>
nnoremap <silent> <F3> :tabprevious<CR>
nnoremap <silent> <F5> :tabnext<CR>
nnoremap <silent> <F8> :bp<CR>
nnoremap <silent> <F9> :bn<CR>

" Show tabs and trailing whitespace.
set list
set listchars=tab:»\ ,extends:#,nbsp:.
" possible tab symbols: → ⇢ → ↦ ⤏ ⇢

" Automatically insert a closing brace if {<cr> is typed.
inoremap {<cr> {<cr>}<esc>O

" Clear highlighting done by search.
map <silent> \ :let @/=""<cr>

" Leader related convinience shortcuts
let mapleader=" "
nnoremap <leader>a :Ag 
nnoremap <leader>f :file<CR>
nnoremap <leader>l /\%>80v.\+<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>v :vsplit<CR>
nnoremap <leader>s :split<CR>
nnoremap <leader>c :copen 6<CR>
nnoremap <leader>C :cclose<CR>
nnoremap <leader><TAB> <C-w><C-w>
nnoremap <leader>y :cd %:p:h<CR>

nnoremap <leader><Up> <C-w>-
nnoremap <leader><Down> <C-w>+
nnoremap <leader><Left> <C-w><
nnoremap <leader><Right> <C-w>>
nnoremap <leader>= <C-w>=

nnoremap <leader><Tab> :bn<CR>
nnoremap <leader>ls :set cc=80<CR>

nmap <leader>o :Explore<CR>
nmap <leader>so :Se.<CR>
nmap <leader>vo :Vex.<CR>
nmap <leader>b :Bdelete<CR>

nnoremap <leader>ic i/*  */<ESC>hhi

" add cscope db
nmap <leader>cs :cs add cscope.out<CR>

set cscopequickfix=s-,g-,t-,f-,i-,c-,d-,e-

" buffer and Tagbar navigation
let g:tagbar_compact = 1
let g:tagbar_left = 1
let g:tagbar_vertical = 0
let g:tagbar_width = 28
nnoremap <leader>g :TagbarOpen fj<CR>

" 'quote' a word
nnoremap '' :silent! normal mpea'<Esc>bi'<Esc>`pl<Esc><Esc>
" double "quote" a word
nnoremap "" :silent! normal mpea"<Esc>bi"<Esc>`pl<Esc><Esc>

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

" Use the below highlight group when displaying bad whitespace is desired.
highlight BadWhitespace ctermbg=red guibg=#A70606

" Display tabs at the beginning of a line in Python mode as bad.
au BufRead,BufNewFile *.py,*.pyw match BadWhitespace /^\t\+/
" Make trailing whitespace be flagged as bad.
au BufRead,BufNewFile *.py,*.pyw,*.c,*.cxx,*.cpp,*.h match BadWhitespace /\s\+$/

if has("gui_running")
    hi ColorColumn guibg=#DADADA
    "hi SpecialKey guibg=#DADADA guifg=#A8A8A8
    hi VertSplit guibg=#B0B0B0 guifg=#333333
    hi CursorLine guibg=#FFFFD7
    "hi Search guibg=#CBE82A guifg=#4D4D4D
    "hi Normal guibg=#2D2D2D
else
" light background schemes additional settings
    hi Normal ctermfg=238 ctermbg=none
    hi ColorColumn ctermbg=253
    hi CursorLine ctermbg=253 ctermfg=none cterm=none
    hi Special ctermfg=13
    hi SpecialKey ctermfg=244
    hi VertSplit ctermbg=238 ctermfg=255
    hi Search ctermbg=180 ctermfg=239
" for dark backgrounds use the following settings:
"   hi Normal ctermfg=250
   "hi ColorColumn ctermbg=239
   "hi CursorLine ctermbg=0 ctermfg=none cterm=none
"   hi Special ctermfg=13
"   hi SpecialKey ctermfg=244
"   hi VertSplit ctermbg=none ctermfg=250
"   hi Search ctermbg=180 ctermfg=239
"   hi Normal ctermbg=none
endif
