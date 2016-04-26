set nobackup
set history=500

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
"set autoindent
syntax on
syntax enable

" get vundle to install plugins
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

" vundle to manage vundle
Plugin 'gmarik/Vundle.vim'
Plugin 'scrooloose/nerdtree'
Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'
Plugin 'octol/vim-cpp-enhanced-highlight'
Plugin 'majutsushi/tagbar.git'
"Plugin 'tpope/vim-fugitive'
Plugin 'ctrlpvim/ctrlp.vim'
Plugin 'JazzCore/ctrlp-cmatcher'
"Plugin 'd11wtq/ctrlp_bdelete.vim'
"Plugin 'godlygeek/csapprox'
"Plugin 'vim-scripts/saturn.vim'
Plugin 'chriskempson/vim-tomorrow-theme'
"Plugin 'vim-scripts/donbass.vim'
"Plugin 'atelierbram/vim-colors_atelier-schemes'
Plugin 'therubymug/vim-pyte'
Plugin 'morhetz/gruvbox'
Plugin 'mkarmona/materialbox'
Plugin 'NLKNguyen/papercolor-theme'
Plugin 'kristijanhusak/vim-hybrid-material'
Plugin 'scwood/vim-hybrid'
Plugin 'daddye/soda.vim'
Plugin 'jonathanfilip/vim-lucius'
Plugin 'reedes/vim-colors-pencil'
"Plugin 'chriskempson/base16-vim'

call vundle#end()
filetype plugin on
filetype plugin indent on

if has("gui_running")
    set guioptions-=m  "remove menu bar
    set guioptions-=T  "remove toolbar
    set guioptions-=r  "remove right-hand scroll bar
    set guioptions-=L  "remove left-hand scroll bar
    "set guifont=Iosevka\ Term\ 10
    set guifont=DejaVu\ Sans\ Mono\ for\ Powerline\ 9

    set background=light
    colorscheme lucius
    let g:airline_theme='hybrid'
    "colorscheme hybrid_material
    "colorscheme materialbox
    "let g:airline_theme='hybrid'
    "let g:materialbox_contrast_light='soft'

    " XXX need to check if the background is actually light
    highlight Cursor guibg=#2C3D4C guifg=#CFCFCF

    "" alternatives:
    "set guifont=Ubuntu\ Mono\ derivative\ Powerline\ 11.24
    "set guifont=Inconsolata\ for\ Powerline\ 11.2
    "set guifont=Source\ Code\ Pro\ for\ Powerline\ 9.4
    "set guifont=Source\ Code\ Pro\ for\ Powerline\ Medium\ 10
    "set guifont=Menlo:h13
    "set guifont=Consolas:h13
    "set guifont=PT\ Mono:h13
    "set guifont=Consolas:h13
    "set guifont=DejaVu\ Sans\ Mono:h12
    "set guifont=Source\ Code\ Pro:h13
    "set guifont=Meslo\ LG\ S\ DZ\ for\ Powerline\ 9.8
    "set guifont=DejaVu\ Sans\ Mono\ for\ Powerline\ 9.3
    "set guifont=Inconsolata\ 10
    "set guifont=Hack\ 10
    "colorscheme Tomorrow
    "colorscheme donbass
    "colorscheme base16-atelierforest
    "colorscheme base16-google
    "colorscheme hybrid_material
    "colorscheme peaksea
    "colorscheme gruvbox
    "colorscheme codeschool
    "colorscheme lucius
    "let g:airline_theme='lucius'
    "let g:airline_theme='hybrid'

    " works for peaksea theme:
    "hi ColorColumn guibg=#CFC8C8
    "hi SpecialKey guibg=#CFC8C8

    " works for PaperColor, hybrid theme:
    "hi ColorColumn guibg=#E5E5E5
    "hi SpecialKey guibg=#E0E0E5
    " for dark themes use this color
    "hi SpecialKey guibg=#212D32

else
    set background=light
    colorscheme lucius
    "colorscheme hybrid_material
    let g:airline_theme='hybrid'

    "" alternatives:
    "colorscheme Tomorrow
    "colorscheme soda
    "colorscheme base16-atelierforest
    "colorscheme hybrid-light
    "colorscheme base16-google
    "colorscheme soda
    "colorscheme lucius
    "colorscheme solarized
    "colorscheme earthburn
    "colorscheme gruvbox
    "colorscheme peaksea
    "let g:airline_theme='silver'
    "let g:airline_theme='PaperColor'
    "let g:airline_theme='kalisi'
    "let g:airline_theme='lucius'
endif

set mouse=a

" highlight all strings that match search pattern
set hlsearch

" to move to the first occurence of search pattern
set incsearch

" to search without wrapping
" set nowrapscan
set nocompatible
set cc=80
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
"set number
"set relativenumber
"set nonumber
"set norelativenumber

" tmux slow scroll
set ttyfast

set backspace=indent,eol,start

inoremap jj <ESC>

" NERDtree options
map <F8> <Esc>:NERDTree<CR><Esc>
let NERDTreeIgnore = ['\.o$', '\.d$']

" netrw hide .d and .o files from the explorer
let g:netrw_list_hide= '.*\.d$,.*\.o$'

"ctrlp settings
nnoremap <C-B> :CtrlPBuffer<CR>
nnoremap <C-P> :CtrlP<CR>
set runtimepath^=~/.vim/bundle/ctrlp.vim
let g:ctrlp_match_func = {'match' : 'matcher#cmatch' }
let g:ctrlp_switch_buffer = 0
let g:ctrlp_custom_ignore = {'dir':  '\.git$\|\.hg$\|\.svn$', 'file': '\.o$\|\.so$\|\.d$'}
" OneFS has 137000 files, see if they all can be scanned
let g:ctrlp_by_filename = 1
let g:ctrlp_max_files = 150000
let g:ctrlp_working_path_mode = 'ra'
let g:ctrlp_match_window = 'bottom,order:ttb,min:1,max:16,results:64'

" tabline settings (always show, format)
set showtabline=2

" vim airline status line settings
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
nnoremap <silent> <F2> :tabprevious<CR>
nnoremap <silent> <F3> :tabnext<CR>
nnoremap <silent> <F4> :bp<CR>
nnoremap <silent> <F5> :bn<CR>
nnoremap <silent> <F6> :wincmd f<CR>
nnoremap <silent> <F7> :vertical wincmd f<CR>

" Show tabs and trailing whitespace.
set list
set listchars=tab:»\ ,extends:#,nbsp:.
" possible tab symbols: → ⇢ → ↦ ⤏ ⇢

" Automatically insert a closing brace if {<cr> is typed.
inoremap {<cr> {<cr>}<esc>O

" Always show the status bar, and use a particular format.
set laststatus=2
set ruler

" Clear highlighting done by search.
map <silent> \ :let @/=""<cr>

source ~/.vim/plugin/cscope_maps.vim
set cscopequickfix=s-,g-,t-,f-,i-,c-,d-,e-

" buffer and Tagbar navigation
let g:tagbar_compact = 1
let g:tagbar_left = 1
nnoremap <leader>g :TagbarOpen fj<CR>

" Leader related convinience shortcuts
let mapleader=" "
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

nmap <leader>o :E.<CR>
nmap <leader>so :Se.<CR>
nmap <leader>vo :Vex.<CR>
nmap <leader>b :Bclose<CR>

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

"" Add highlighting for function definition in C++
"function! EnhanceCppSyntax()
"    syn match cppFuncDef "::\~\?\zs\h\w*\ze([^)]*\()\s*\(const\)\?\)\?$"
"    hi def link cppFuncDef Special
"endfunction
"autocmd Syntax cpp call EnhanceCppSyntax()

" Use the below highlight group when displaying bad whitespace is desired.
highlight BadWhitespace ctermbg=red guibg=#A70606

" Display tabs at the beginning of a line in Python mode as bad.
au BufRead,BufNewFile *.py,*.pyw match BadWhitespace /^\t\+/
" Make trailing whitespace be flagged as bad.
au BufRead,BufNewFile *.py,*.pyw,*.c,*.cxx,*.cpp,*.h match BadWhitespace /\s\+$/

if has("gui_running")
    "hi ColorColumn guibg=#F0F0F0
    hi SpecialKey guibg=#E4E4E4 guifg=#999999
    "hi Search guibg=#CBE82A guifg=#4D4D4D
    "hi Normal guibg=#F8F8F8
else
    "hi ColorColumn ctermbg=253
    hi SpecialKey ctermbg=254 ctermfg=248
    "hi Search guibg=#CBE82A guifg=#4D4D4D
    "hi Normal guibg=#F8F8F8
endif
