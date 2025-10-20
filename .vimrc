" ============================================================================
" general settings:
set nocompatible
set nobackup
set noswapfile
set nowrap

set lazyredraw
set ttyfast

set noexpandtab
set shiftwidth=8
set tabstop=8

set history=500
set autowrite
set splitright
set splitbelow

" ============================================================================
" search settings:
set gdefault
set ignorecase
set smartcase
set hlsearch
set incsearch

" ============================================================================
" UI settings:
colorscheme morning
set background=light
syntax on
syntax enable
set number
set relativenumber
set cursorline
set cc=80
set showtabline=2
set laststatus=2
set ruler
set nohidden
set mouse=a
set backspace=indent,eol,start
" Show tabs and trailing whitespace.
set list
set listchars=tab:»\ ,extends:#,nbsp:.
" possible tab symbols: → ⇢ → ↦ ⤏ ⇢
" Use the below highlight group when displaying bad whitespace is desired.
highlight BadWhitespace ctermbg=red guibg=#A70606

" make quickfix window occupy the whole width
au FileType qf wincmd K

" ============================================================================
" key bindings:
" jj == ESC, leader - SPACE
inoremap jj <ESC>

" break a line by hitting K in normal mode.
nnoremap K i<CR><Esc>

" Save/save and close buffer/save and close vim shortcuts
noremap <C-s> :update<CR>
vnoremap <C-s> <C-C>:update<CR>
inoremap <C-s> <C-O>:update<CR>

map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

" Automatically insert a closing brace if {<cr> is typed.
inoremap {<cr> {<cr>}<esc>O

" Clear highlighting done by search.
map <silent> \ :let @/=""<cr>

" Leader related convinience shortcuts
let mapleader=" "

" common leader usages: window splits, sizes, etc.
nnoremap <leader>f :file<CR>
nnoremap <leader>l /\%>80v.\+<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>\ :vsplit<CR>
nnoremap <leader>- :split<CR>
nnoremap <leader>c :copen 6<CR>
nnoremap <leader>C :cclose<CR>

nnoremap <leader><Up> <C-w>-
nnoremap <leader><Down> <C-w>+
nnoremap <leader><Left> <C-w><
nnoremap <leader><Right> <C-w>>
nnoremap <leader>= <C-w>=

" remove trailing whitespaces with leader+rw
nnoremap <silent> <leader>rw :let _s=@/<Bar>:%s/\s\+$//e<Bar>:let @/=_s<Bar>:nohl<CR>

" Open my vimrc file to quickly edit it
nnoremap <silent> <leader>ev :e $MYVIMRC<CR>
nnoremap <silent> <leader>sv :source $MYVIMRC<CR>

" 'quote' a word
nnoremap '' :silent! normal mpea'<Esc>bi'<Esc>`pl<Esc><Esc>
" double "quote" a word
nnoremap "" :silent! normal mpea"<Esc>bi"<Esc>`pl<Esc><Esc>

" Cool tab completion stuff
set wildmenu
set wildmode=list:longest,full

" In normal and visual mode use Tab to move around
nnoremap <tab> %
vnoremap <tab> %

