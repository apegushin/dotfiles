#!/bin/bash

# Backup existing file/dir and create symlink
link_it() {
    local src="$1" dst="$2"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        echo "  backing up $dst"
        mv "$dst" "${dst}.bak"
    fi
    ln -s "$src" "$dst"
}

### Install required packages

# Update apt cache and upgrade the system
sudo apt update
sudo apt upgrade -y

## CLI utils

# essentials
sudo apt install -y zsh fzf ssh curl tmux htop ripgrep fd-find 7zip eza
sudo apt install -y debianutils diffutils debconf spellcheck hardinfo

# dev tools and libraries
sudo apt install -y git vim jq xclip python3 g++ clang binutils build-essential cmake
sudo apt install -y bison flex postgresql postgresql-contrib sqlite3
sudo apt install -y libjsoncpp-dev libsnmp-dev libsqlite3-dev
sudo apt install -y nodejs npm

# neovim (AppImage — pinned version, no PPA dependency)
curl -Lo /tmp/nvim.appimage "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage"
chmod u+x /tmp/nvim.appimage
sudo mv /tmp/nvim.appimage /usr/local/bin/nvim

# lazygit
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | \grep -Po '"tag_name": *"v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
tar xf lazygit.tar.gz lazygit
sudo install lazygit -D -t /usr/local/bin/
rm -f lazygit lazygit.tar.gz

# k9s
K9S_VERSION=$(curl -s "https://api.github.com/repos/derailed/k9s/releases/latest" | \grep -Po '"tag_name": *"v\K[^"]*')
curl -Lo k9s.tar.gz "https://github.com/derailed/k9s/releases/download/v${K9S_VERSION}/k9s_Linux_amd64.tar.gz"
tar xf k9s.tar.gz k9s
sudo install k9s -D -t /usr/local/bin/
rm -f k9s k9s.tar.gz

# bottom (system monitor)
cargo install bottom

# Install uv for Python package management
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install rustup, rust and tooling
if ! command -v rustup &> /dev/null; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
fi

# yazi (file manager — not packaged in apt, install via cargo)
cargo install --locked yazi-fm yazi-cli

# Install oh-my-zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install zsh plugins
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

sudo apt install -y zsh-syntax-highlighting zsh-autosuggestions

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-completions" ]; then
    git clone https://github.com/zsh-users/zsh-completions.git "$ZSH_CUSTOM/plugins/zsh-completions"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/fzf-tab" ]; then
    git clone https://github.com/Aloxaf/fzf-tab "$ZSH_CUSTOM/plugins/fzf-tab"
fi

# Symlink zsh config files
echo "Setting up zsh config..."
link_it ~/dotfiles/zsh/.zshenv ~/.zshenv
link_it ~/dotfiles/zsh/.zshrc ~/.zshrc
link_it ~/dotfiles/zsh/.aliases ~/.aliases

# Change default shell to zsh
chsh -s "$(which zsh)"

# Symlink custom zsh theme
echo "Setting up custom zsh theme..."
mkdir -p "$ZSH_CUSTOM/themes"
link_it ~/dotfiles/zsh/custom/themes/gnzh.zsh-theme "$ZSH_CUSTOM/themes/gnzh.zsh-theme"

# Symlink vim config
echo "Setting up vim config..."
link_it ~/dotfiles/.vimrc ~/.vimrc

# Symlink xdg_config entries
echo "Setting up XDG config symlinks..."
mkdir -p ~/.config
link_it ~/dotfiles/xdg_config/nvim ~/.config/nvim
link_it ~/dotfiles/xdg_config/neovide ~/.config/neovide
link_it ~/dotfiles/xdg_config/k9s ~/.config/k9s
link_it ~/dotfiles/xdg_config/yazi ~/.config/yazi
link_it ~/dotfiles/xdg_config/ideavim ~/.config/ideavim
link_it ~/dotfiles/xdg_config/lazygit ~/.config/lazygit
link_it ~/dotfiles/xdg_config/terminator ~/.config/terminator

# Install and configure GUI apps
sudo apt install -y terminator meld vlc

# Install Brave Browser
curl -fsS https://dl.brave.com/install.sh | sh

# Brave browser fails to close cleanly during system restart
sudo ln -sf ~/dotfiles/systemd-units/kill-brave-cleanly.service /etc/systemd/system/kill-brave-cleanly.service
sudo systemctl daemon-reload
sudo systemctl enable kill-brave-cleanly

# Setup tmux
echo "Setting up tmux..."
link_it ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

# Setup fonts
echo "Setting up fonts..."
if [ -d ~/.fonts ]; then
    mv ~/.fonts ~/.fonts.bak
fi
ln -s ~/dotfiles/fonts ~/.fonts
fc-cache -fv

# Show backup files created during setup
echo ""
echo "Review these backup files and remove unneeded:"
find ~ -maxdepth 3 -name "*.bak" 2>/dev/null

echo ""
echo "Setup complete! Open a new terminal to apply changes."
