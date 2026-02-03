#!/bin/bash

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
    ranger \
    ripgrep \
    rubix \
    shellcheck \
    sops \
    ugab-cli \
    whisperctl \
    xclip \
    zoxide

# Install casks
echo "Installing Homebrew casks..."
brew install --cask \
    applejdk-11 \
    applejdk-17 \
    applejdk-21 \
    iterm2 \
    sky

echo "Homebrew installations complete!"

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

