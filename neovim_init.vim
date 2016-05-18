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

" get git plug to install plugins
call plug#begin('~/.config/nvim/plugged')

Plug 'scrooloose/nerdtree'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'octol/vim-cpp-enhanced-highlight'
Plug 'majutsushi/tagbar'
Plug 'simplyzhao/cscope_maps.vim'
Plug 'moll/vim-bbye'
"Plug 'Valloric/YouCompleteMe', { 'do': './install.py' }
"Plug 'tpope/vim-fugitive'
Plug 'chriskempson/vim-tomorrow-theme'
Plug 'therubymug/vim-pyte'
Plug 'morhetz/gruvbox'
Plug 'mkarmona/materialbox'
Plug 'NLKNguyen/papercolor-theme'
Plug 'kristijanhusak/vim-hybrid-material'
Plug 'scwood/vim-hybrid'
Plug 'daddye/soda.vim'
Plug 'jonathanfilip/vim-lucius'
Plug 'reedes/vim-colors-pencil'
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'junegunn/fzf.vim'

call plug#end()

" general settings
set nobackup
set noswapfile

" Always show the status bar, and use a particular format.
set laststatus=2
set ruler

" global is the default for replace
set gdefault

" ignore case during search, but not if one of the letters is upper case
set ignorecase
set smartcase

" make quickfix window occupy the whole width
au FileType qf wincmd K

" editor settings
set guifont=DejaVu\ Sans\ Mono\ for\ Powerline\ 9
set background=light
colorscheme lucius
let g:airline_theme='hybrid'
hi SpecialKey ctermbg=254 ctermfg=248
hi Cursor ctermbg=18 ctermfg=254
hi Normal ctermbg=none

set cc=80

" autosave on :make, etc.
set autowrite
set splitright
set splitbelow
set nowrap

" Show tabs and trailing whitespace.
set list
set listchars=tab:»\ ,extends:#,nbsp:.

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

" key bindings
nnoremap <c-t> :FZF<CR>
nnoremap <c-b> :Buffers<CR>

inoremap jj <ESC>

" Save/save and close buffer/save and close vim shortcuts
noremap <c-s> :update<CR>
vnoremap <c-s> <C-C>:update<CR>
inoremap <c-s> <C-O>:update<CR>

map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

" Moving around
nnoremap <silent> <F2> :tabnew<CR>
nnoremap <silent> <F3> :tabprevious<CR>
nnoremap <silent> <F5> :tabnext<CR>
nnoremap <silent> <F8> :bp<CR>
nnoremap <silent> <F9> :bn<CR>

" Automatically insert a closing brace if {<cr> is typed.
inoremap {<cr> {<cr>}<esc>O

" Clear highlighting done by search.
map <silent> \ :let @/=""<cr>

"source ~/.vim/plugin/cscope_maps.vim
set cscopequickfix=s-,g-,t-,f-,i-,c-,d-,e-

" Leader related convinience shortcuts
let mapleader=" "
nnoremap <leader>q :q<CR>
nnoremap <leader>v :vsplit<CR>
nnoremap <leader>s :split<CR>
nnoremap <leader>c :copen 6<CR>
nnoremap <leader>C :cclose<CR>
nnoremap <leader>if :e ~/.config/nvim/init.vim<CR>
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

" 'quote' a word
nnoremap '' :silent! normal mpea'<Esc>bi'<Esc>`pl<Esc><Esc>
" double "quote" a word
nnoremap "" :silent! normal mpea"<Esc>bi"<Esc>`pl<Esc><Esc>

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

" buffer and Tagbar navigation
let g:tagbar_compact = 1
let g:tagbar_left = 1
nnoremap <leader>g :TagbarOpen fj<CR>

