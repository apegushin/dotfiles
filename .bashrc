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

#PS1='\u@\h:\w\$ '
export PROMPT_DIRTRIM=2

if [ -f ~/.sh_aliases ]; then
    . ~/.sh_aliases
fi

# this is to ensure Ctrl-S is passed to the app (vim)
stty -ixon

ulimit -c unlimited

