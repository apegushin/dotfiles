export TERM=xterm-256color

export DOTFILES="$HOME/dotfiles"
export SRC="$HOME/src"

export EDITOR="nvim"
export VISUAL="nvim"

export MANPAGER="nvim +Man!"
# in case nvim does not work as man pager, uncomment the 'less' option
#export MANPAGER="less"

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export VIMCONFIG="$XDG_CONFIG_HOME/nvim"

export FZF_CTRL_R_OPTS="--style minimal --color 16 --info inline --no-sort --no-preview" # separate opts for history widget

# history opts
HISTSIZE=1000000
SAVEHIST=1000000
HISTCONTROL=ignoreboth # consecutive duplicates & commands starting with space are not saved

# history files
HISTFILE="$XDG_CACHE_HOME/zsh_history" # move histfile to cache
export LESSHISTFILE="$XDG_CACHE_HOME/less_history"
export PYTHON_HISTORY="$XDG_DATA_HOME/python_history"

# BIN PATH
export USERBIN="$HOME/bin"
export USERLOCALBIN="$HOME/.local/bin"

# GOLANG dev
export GOOS="linux"
export GOBIN="$HOME/go/bin"
export GOPATH=$USERBIN

# PATH
export PATH="$GOBIN:$PATH"
export PATH="$USERBIN:$PATH"
export PATH="$USERLOCALBIN:$PATH"

[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
. "$HOME/.cargo/env"
