# Update apt cache and upgrade the system
sudo apt update; sudo apt upgrade -y;

# Install zsh with syntax highlighting plugin first
sudo apt install -y zsh zsh-syntax-highlighting zsh-autosuggestions

# Install additional utilities
sudo apt install -y curl tmux htop xclip git ranger ripgrep build-essential python clang g++ binutils shellcheck

# Create symlinks to zsh dot-files and enjoy
ln -s ~/dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/dotfiles/zsh/.aliases ~/.aliases
ln -s ~/dotfiles/zsh/.zshenv ~/.zshenv

# Install oh-my-zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# install zsh completion plugin for zsh
git clone https://github.com/zsh-users/zsh-completions.git \
	${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions

# install fzf-completion plugin that improves completions for fzf
git clone https://github.com/Aloxaf/fzf-tab \
	${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/fzf-tab

# Install rustup, rust and tooling
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
