#!/bin/sh

# there should be a section about system setup, as in install packages
# install fonts, etc... should at least have a list of needed software.

# install:
# for google-chrome just go to google.com/chrome, download and install
# vim, terminator, openconnect (vpn client accepted by emc)
# zsh, git
# git clone https://github.com/robbyrussell/oh-my-zsh
# tmux, htop
# neovim

# install newest cinnamon
# sudo add-apt-repository ppa:embrosyn/cinnamon
# sudo apt update
# sudo apt install cinnamon blueberry

# in cinnamon settings add ~/dotfiles/backgrounds to the pictures dir
# and choose whichever the one you like
# themes and icons:
k
# for Arc gtk theme:
# sudo add-apt-repository ppa:noobslab/themes
# sudo apt-get update
# sudo apt-get install arc-theme

# for Moka icon theme:
# sudo add-apt-repository ppa:moka/stable
# sudo apt-get update
# sudo apt-get install moka-icon-theme

# for urxvt as terminal emulator
# rxvt-unicode-256colors
# git clone https://github.com/muennich/urxvt-perls
# sudo mv urxvt-perls/url-select /usr/lib/urxvt/perl/
#
# git clone https://github.com/shaggytwodope/tabbedex-urxvt.git
# sudo mv tabbedex-urxvt/tabbedex /usr/lib/urxvt/perl/

# graphics drivers
# first install hardinfo sw to learn what you have in the box
# sudo apt-get install hardinfo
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

# in vim gui FZF will use xterm to display the list of files. change font in:
# /etc/X11/app-defaults/XTerm to
xterm*faceName: Dejavu Sans Mono for Powerline:size=10

# setup neovim
curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# for ctrlp-cmatcher plugin follow https://github.com/JazzCore/ctrlp-cmatcher
