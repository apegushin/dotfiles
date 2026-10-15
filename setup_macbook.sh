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

# Install Homebrew if not already installed
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "Homebrew already installed"
fi

# Update Homebrew
brew update

# Install formulas
echo "Installing Homebrew formulas..."
brew install \
    abseil \
    aws-login \
    aws-session-manager-plugin \
    awsappleconnect \
    awscli \
    bash-completion \
    bottom \
    certificatemanager \
    coreutils \
    docker \
    docker-buildx \
    docker-completion \
    docker-compose \
    docker-credential-helper \
    eza \
    fd \
    fzf \
    gh \
    gnupg \
    gradle \
    gradle-completion \
    htop \
    jenv \
    jq \
    k9s \
    kcli \
    kubernetes-cli \
    lazygit \
    neovim \
    node \
    openjdk \
    ripgrep \
    rubix \
    shellcheck \
    sops \
    tmux \
    ugab-cli \
    vessel \
    whisperctl \
    xclip \
    yazi

# Install casks
echo "Installing Homebrew casks..."
brew install --cask \
    applejdk-11 \
    applejdk-17 \
    applejdk-21 \
    iterm2 \
    neovide \
    sky

echo "Homebrew installations complete!"

# Install uv for Python package management
if ! command -v uv &> /dev/null; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
fi

# Install oh-my-zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing oh-my-zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install zsh plugins
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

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

# Setup tmux
echo "Setting up tmux..."
link_it ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

# Install fonts
echo "Setting up fonts..."
mkdir -p ~/Library/Fonts
cp ~/dotfiles/fonts/*.ttf ~/Library/Fonts/

# Show backup files created during setup
echo ""
echo "Review these backup files and remove unneeded:"
find ~ -maxdepth 3 -name "*.bak" 2>/dev/null

echo ""
echo "Setup complete! Open a new terminal to apply changes."
