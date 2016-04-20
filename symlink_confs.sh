#!/bin/sh

# there should be a section about system setup, as in install packages
# install fonts, etc... should at least have a list of needed software.

# install:
# vim, terminator, chromium, openssh

# setup:
# chromium --new-window --incognito

# chromium sometimes uses 'standard' mouse cursor instead of selected one
# in which case go to /usr/share/icons/default/index and change the name

#mkdir ~/.weechat
#copy content/history, etc into ~/.weechat and backup the weechat.conf
# ln -s ~/dotfiles/weechat.conf ~/.weechat/weechat.conf

echo "setting up fonts"
ln -s ~/dotfiles/.fonts ~/.fonts
fc-cache -fv

echo "creating symlinks for dotfiles"
#ln -s ~/dotfiles/.bashrc ~/.bashrc
ln -s ~/dotfiles/terminator_config ~/.config/terminator/config

cp -r mouse/Breeze-Obsidian /usr/share/icons
# and don't forget to change /usr/share/icons/default/index.theme file to name
# the cursor theme of choice - to make it work correctly with Chromium

ln -s ~/cinnamon_extensions/...maximus ~/.cinnamon/configs/...maximus

tar zxf icons/clarity.tgz ~/.icons

echo "setting up .vim and .vimrc with vundle"
git clone https://github.com/gmarik/Vundle.vim.git .vim/bundle/Vundle.vim
ln -s ~/dotfiles/.vimrc ~/.vimrc
ln -s ~/dotfiles/.vim ~/.vim
vim +PluginInstall +qall

# for ctrlp-cmatcher plugin follow https://github.com/JazzCore/ctrlp-cmatcher

# install urxvt and after that install tabbedex:
git clone https://github.com/shaggytwodope/tabbedex-urxvt.git
cd tabbedex-urxvt
sudo cp tabbedex /usr/lib/urxvt/perl/tabbedex
