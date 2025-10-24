#!/bin/sh

### TODOs!!!!!:
# Look for what's missing, add here


### install required packages:
### TODO: is there a way to choose a closer mirror in CLI?

# update apt cache and upgrade the system
sudo apt update; sudo apt upgrade -y;

## install CLI utils:

# essentials:
sudo apt install -y zsh fzf ssh curl tmux htop ranger ripgrep fd-find 7zip zoxide
sudo apt install -y debianutils diffutils debconf spellcheck hardinfo
# install dev tools and libraries
sudo apt install -y git vim jq xclip python3 g++ clang binutils build-essential cmake
sudo apt install -y bison flex postgresql postgresql-contrib sqlite3
sudo apt install -y libjsoncpp-dev libsnmp-dev libsqlite3-dev

LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | \grep -Po '"tag_name": *"v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
tar xf lazygit.tar.gz lazygit
sudo install lazygit -D -t /usr/local/bin/

# Create symlinks to zsh dot-files and enjoy
if [ -e ~/.zshenv ]; then
	mv ~/.zshenv ~/.zshenv.bak
fi
ln -s ~/dotfiles/zsh/.zshenv ~/.zshenv

if [ -e ~/.zshrc ]; then
	mv ~/.zshrc ~/.zshrc.bak
fi
ln -s ~/dotfiles/zsh/.zshrc ~/.zshrc

if [ -e ~/.aliases ]; then
	mv ~/.aliases ~/.aliases.bak
fi
ln -s ~/dotfiles/zsh/.aliases ~/.aliases

# change default shell to zsh
chsh -s $(which zsh)

# source zsh user environment
source ~/.zshrc

# install zsh syntax highlighting, autosuggestions, completions and fzf-tab plugins
sudo apt install -y zsh-syntax-highlighting zsh-autosuggestions

# oh-my-zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# zsh completion plugin for zsh
git clone https://github.com/zsh-users/zsh-completions.git \
	${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions

# fzf-tab plugin that uses fzf for completions
git clone https://github.com/Aloxaf/fzf-tab \
	${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/fzf-tab


# install UV for python package management
curl -LsSf https://astral.sh/uv/install.sh | sh

# install rustup, rust and tooling
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# install and configure GUI apps
sudo apt install -y terminator meld vlc

if [ -d ~/.config/terminator ]; then
	mv ~/.config/terminator ~/.config/terminator.bak
fi
ln -s ~/dotfiles/xdg_config/terminator ~/.config/terminator

if [ -d ~/.config/ranger ]; then
	mv ~/.config/ranger ~/.config/ranger.bak
fi
ln -s ~/dotfiles/xdg_config/ranger ~/.config/ranger

if [ -d ~/.config/ideavim ]; then
	mv ~/.config/ideavim ~/.config/ideavim.bak
fi
ln -s ~/dotfiles/xdg_config/ideavim ~/.config/ideavim


# install Brave Browser
curl -fsS https://dl.brave.com/install.sh | sh

# configure vim. use vimrc only. if need plugins, go with neovim
if [ -e ~/.vimrc ]; then
	mv ~/.vimrc ~/.vimrc.bak
fi
ln -s ~/dotfiles/.vimrc ~/.vimrc

# configure neovim
ln -s ~/dotfiles/xdg_config/nvim ~/.config/nvim

# after installing VS Code run:
ln -s ~/dotfiles/vscode_settings.json ~/.config/Code/User/settings.json
ln -s ~/dotfiles/vscode_keybindings.json ~/.config/Code/User/keybindings.json

# Brave browser fails to close cleanly during system restart. Add systemd unit to force cleanup
sudo ln -s ~/dotfiles/systemd-units/kill-brave-cleanly.service /etc/systemd/system/kill-brave-cleanly.service
sudo systemctl daemon-reload
sudo systemctl enable kill-brave-cleanly

# setup fonts
echo "setting up fonts"
if [ -d ~/.fonts ]; then
	mv ~/.fonts ~/.fonts.bak
fi
ln -s ~/dotfiles/fonts ~/.fonts
fc-cache -fv

# show the list of backup files that were created during installation and config
echo "review these files and remove unneeded"
find ~ -name "*.bak"

