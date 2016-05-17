# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
export EDITOR=vim

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=10000
HISTFILESIZE=20000

if [ -f ~/.aliases ]; then
    . ~/.aliases
fi

# this is to ensure Ctrl-S is passed to the app (vim)
stty -ixon

ulimit -c unlimited


[ -f ~/.fzf.bash ] && source ~/.fzf.bash
