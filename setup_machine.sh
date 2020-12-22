#!/bin/sh

# install required packages:
# maybe open software sourcese first and choose a mirror that's closer?

sudo apt update

# essentials
sudo apt install zsh git tmux xclip htop vim terminator openconnect weechat curl nfs-kernel-server ssh ranger

# rdp
sudo apt install remmina remmina-common remmina-plugin-rdp

# dev
sudo apt install python clang g++ binutils build-essential meld

# statview/statgen dependencies
sudo apt install bison flex libcurl4-openssl-dev libjsoncpp-dev libncurses5-dev libsnmp-dev libreadline-dev postgresql libpq-dev postgresql-contrib sqlite3 libsqlite3-dev python-nose

# generate docs
sudo apt install doxygen texlive latexmk

# are there fonts that I *need*?
sudo apt install fonts-noto-mono

# media and misc
sudo apt install vlc

# in homedir
cd ~

# clone oh-my-zsh for cool aliases and prompts and such
git clone https://github.com/robbyrussell/oh-my-zsh

# create symlinks to dot-files, rename existing ones to .file.orig of course
# terminator config
if [ -e ~/.config/terminator/config ]
then
	mv ~/.config/terminator/config ~/.config/terminator/config.orig
fi
ln -s ~/dotfiles/terminator_config ~/.config/terminator/config

# zshrc
if [ -e .zshrc ]
then
	mv .zshrc .zshrc.orig
fi
ln -s ~/dotfiles/.zshrc .zshrc

# aliases
if [ -e .aliases ]
then
	mv .aliases .aliases.orig
fi
ln -s ~/dotfiles/.aliases .aliases

# Xdefaults
if [ -e .Xdefaults ]
then
	mv .Xdefaults .Xdefaults.orig
fi
ln -s ~/dotfiles/.Xdefaults .Xdefaults

# tmux
if [ -e .tmux.conf ]
then
	mv .tmux.conf .tmux.conf.orig
fi
ln -s ~/dotfiles/.tmux.conf .tmux.conf

# byobu-tmux keybindings
#if [ -e .byobu/keybindings.tmux ]
#then
#	mv .byobu/keybindings.tmux .byobu/keybindings.tmux.orig
#fi
#ln -s ~/dotfiles/keybindings.tmux .byobu/keybindings.tmux

# vimrc and vim
if [ -e .vimrc ]
then
	mv .vimrc .vimrc.orig
fi
ln -s ~/dotfiles/.vimrc .vimrc

if [ -d .vim ]
then
	mv .vim .vim.orig
fi
ln -s ~/dotfiles/.vim ~/.vim

# setup vim by cloning vundle and installing required plugins
echo "setting up .vim and .vimrc with vundle"
git clone https://github.com/gmarik/Vundle.vim.git .vim/bundle/Vundle.vim
vim +PluginInstall +qall

# in .vim install FZF integration for shell
~/.vim/bundle/fzf/install

# setup fonts
echo "setting up fonts"
if [ -d .fonts ]
then
	mv .fonts .fonts.orig
fi
ln -s ~/dotfiles/.fonts ~/.fonts
fc-cache -fv

# install neovim 0.55 version from pre-built package (unless available in package manager)
ln -s ~/dotfiles/nvim ~/.config/nvim

# after installing VS Code run:
ln -s ~/dotfiles/vscode_settings.json ~/.config/Code/User/settings.json
ln -s ~/dotfiles/vscode_keybindings.json ~/.config/Code/User/keybindings.json

VS Code list of extensions:



# graphics drivers
# first install hardinfo sw to learn what you have in the box
sudo apt-get install hardinfo
# then go download the driver and follow instructions... and cross fingers!

# minimal manual install:
# for google-chrome just go to google.com/chrome, download and install

# in vim gui FZF will use xterm to display the list of files. change font in:
# /etc/X11/app-defaults/XTerm to
# xterm*faceName: Dejavu Sans Mono for Powerline:size=10


