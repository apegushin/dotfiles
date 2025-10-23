# TODO: install dev software using homebrew to follow the setup from the Linux Mint script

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

