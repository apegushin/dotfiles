setopt appendhistory autocd extendedglob nomatch
bindkey -v
zstyle :compinstall filename '~/.zshrc'

autoload -Uz compinit; compinit

# Uncomment the following line to disable auto-setting terminal title.
DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

fpath=("$HOME/dotfiles/zsh" $fpath)
autoload -Uz zshprompt; zshprompt

# this is to ensure Ctrl-S is passed to the app (vim)
stty -ixon

ulimit -c unlimited
umask 022

# FZF
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/doc/fzf/examples/completion.zsh ] && source /usr/share/doc/fzf/examples/completion.zsh

# MY ALIASES
[ -f ~/.aliases ] && source ~/.aliases

cd "$HOME"
