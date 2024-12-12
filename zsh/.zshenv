export TERM=xterm-256color

export DOTFILES="$HOME/dotfiles"
export SRC="$HOME/src"

export EDITOR="nvim"
export VISUAL="nvim"

export MANPAGER="nvim +Man!"
# in case nvim does not work as man pager, uncomment the 'less' option
#export MANPAGER="less"

export HISTFILE=~/.zsh_histfile
export HISTSIZE=10000
export SAVEHIST=10000

export XDG_CONFIG_HOME=$HOME/.config
export VIMCONFIG="$XDG_CONFIG_HOME/nvim"

# BIN PATH
export USERBIN="$HOME/bin"
export USERLOCALBIN="$HOME/.local/bin"

# GOLANG dev
#export GOOS="windows"
export GOOS="linux"
export GOBIN="$HOME/go/bin"
export GOPATH=$USERBIN
export GOPRIVATE=github.com/microsoft/*,dev.azure.com/*,msazure.visualstudio.com/*,github.com/anpegush*

# PATH
export PATH="$GOBIN:$PATH"
export PATH="$USERBIN:$PATH"
export PATH="$USERLOCALBIN:$PATH"

[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
. "$HOME/.cargo/env"
