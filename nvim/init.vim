if !exists('g:vscode')
	set runtimepath^=~/.vim runtimepath+=~/.vim/after
	let &packpath = &runtimepath
	source ~/.vimrc
else
	set runtimepath^=~/.vim runtimepath+=~/.vim/after
	set clipboard^=unnamed,unnamedplus
	let &packpath = &runtimepath

	set shiftwidth=4
	set tabstop=4

	" general settings
	set nobackup
	set nocompatible
	set ttyfast
	set lazyredraw
	set noswapfile
	set history=500

	" global is the default for replace
	set gdefault

	" ignore case during search, but not if one of the letters is upper case
	set ignorecase
	set smartcase

	" highlight all strings that match search pattern
	set hlsearch
	" to move to the first occurence of search pattern
	set incsearch
endif
