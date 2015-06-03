#!/bin/sh

# there should be a section about system setup, as in install packages
# install fonts, etc... should at least have a list of needed software.

# install:
# vim, terminator, chromium

# setup:
# chromium --new-window --incognito

echo "setting up fonts"
ln -s ~/dotfiles/.fonts ~/.fonts
fc-cache -fv

echo "creating symlinks for dotfiles"
#ln -s ~/dotfiles/.bashrc ~/.bashrc
ln -s ~/dotfiles/terminator_config ~/.config/terminator/config

echo "setting up .vim and .vimrc with vundle"
git clone https://github.com/gmarik/Vundle.vim.git .vim/bundle/Vundle.vim
ln -s ~/dotfiles/.vimrc ~/.vimrc
ln -s ~/dotfiles/.vim ~/.vim
vim +PluginInstall +qall

