# oh-my-zsh setup (theme and plugins)
export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="$ZSH/custom"

#ZSH_THEME="flazz"
#ZSH_THEME="aussiegeek"
#ZSH_THEME="awesomepanda"
#ZSH_THEME="candy"
ZSH_THEME="gnzh"
plugins=(aliases alias-finder command-not-found git kubectl minikube docker)

DISABLE_AUTO_TITLE="true" # disable auto-setting terminal title

fpath+=${ZSH_CUSTOM}/plugins/zsh-completions/src
fpath+=${ZSH_CUSTOM}/plugins/fzf-tab

source "$ZSH/oh-my-zsh.sh"
source "$ZSH_CUSTOM/plugins/fzf-tab/fzf-tab.plugin.zsh"

# enable colors and completion
zmodload zsh/complist
autoload -Uz colors && colors
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then compinit; else compinit -C; fi
autoload -Uz tetriscurses

# cmp opts
zstyle ':completion:*' menu no # for fzf-tab to work correctly
zstyle ':completion:*' special-dirs true # force . and .. to show in cmp menu
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} # use ls-colors in completion menus

zstyle ':fzf-tab:*' use-fzf-default-opts yes # for fzf-tab to pick up fzf colors

zstyle ':omz:plugins:alias-finder' autoload yes # disabled by default
zstyle ':omz:plugins:alias-finder' longer yes # disabled by default
zstyle ':omz:plugins:alias-finder' exact yes # disabled by default
zstyle ':omz:plugins:alias-finder' cheaper yes # disabled by default

zstyle ':completion:*:*:docker:*' option-stacking yes
zstyle ':completion:*:*:docker-*:*' option-stacking yes
zstyle ':omz:plugins:docker' legacy-completion yes

# main zsh opts
setopt auto_menu menu_complete # autocmp first menu match
setopt autocd # type a dir to cd
setopt auto_param_slash # when a dir is completed, add a / instead of a trailing space
setopt no_case_glob no_case_match # make cmp case insensitive
setopt globdots # include dotfiles
setopt extended_glob # match ~ # ^
setopt nomatch
setopt interactive_comments # allow comments in shell
unsetopt prompt_sp # don't autoclean blanklines
unset zle_bracketed_paste # paste into terminal without capitalized last letter
stty -ixon # ensure Ctrl-S is passed to the app (vim)

# history opts
HISTSIZE=1000000
SAVEHIST=$HISTSIZE
setopt sharehistory # history shared across sessions; implies appendhistory + incappendhistory
setopt histfindnodups
setopt histignorealldups
setopt histsavenodups

# Source aliases file
[ -f ~/.aliases ] && source ~/.aliases

ulimit -c unlimited
umask 022

# Set keybindings to vim and use hjkl in autocomplete
bindkey -v
export KEYTIMEOUT=1

bindkey -M menuselect "h" vi-backward-char
bindkey -M menuselect "k" vi-up-line-or-history
bindkey -M menuselect "l" vi-forward-char
bindkey -M menuselect "j" vi-down-line-or-history
bindkey -v '^?' backward-delete-char

# Change cursor shape for different vi modes.
function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]] ||
     [[ $1 = 'block' ]]; then
    echo -ne '\e[1 q'
  elif [[ ${KEYMAP} == main ]] ||
       [[ ${KEYMAP} == viins ]] ||
       [[ ${KEYMAP} = '' ]] ||
       [[ $1 = 'beam' ]]; then
    echo -ne '\e[5 q'
  fi
}
zle -N zle-keymap-select
zle-line-init() {
    zle -K viins # initiate `vi insert` as keymap (can be removed if `bindkey -V` has been set elsewhere)
    echo -ne "\e[5 q"
}
zle -N zle-line-init
echo -ne '\e[5 q' # Use beam shape cursor on startup.
preexec() { echo -ne '\e[5 q' ;} # Use beam shape cursor for each new prompt.

# Integrate utils: fzf, uv
source <(fzf --zsh) # integrate fzf into zsh
[ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env" && eval "$(uv generate-shell-completion zsh)"
[ -f "/opt/homebrew/bin/brew" ] && eval "$(/opt/homebrew/bin/brew shellenv)"

# Source ZSH highlighting and autosuggestions plugins
[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# JAVA dev at Apple — lazy-load jenv on first use to keep shell startup fast
if [ -d "$HOME/.jenv" ]; then
    export PATH="$HOME/.jenv/bin:$PATH"
    _jenv_lazy_init() {
        unfunction jenv java javac mvn gradle 2>/dev/null
        eval "$(command jenv init -)"
    }
    jenv()   { _jenv_lazy_init && jenv "$@" }
    java()   { _jenv_lazy_init && java "$@" }
    javac()  { _jenv_lazy_init && javac "$@" }
    mvn()    { _jenv_lazy_init && mvn "$@" }
    gradle() { _jenv_lazy_init && gradle "$@" }
fi

# source Ugab CLI completion for zsh
source <(ugab --show-completion zsh)

[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"

# BIN PATH
export USERBIN="$HOME/bin"
export USERLOCALBIN="$HOME/.local/bin"
export USRLOCALBIN="/usr/local/bin"

# GOLANG dev
export GOOS="linux"
export GOBIN="$HOME/go/bin"
export GOPATH=$USERBIN

# PATH
export PATH="$GOBIN:$PATH"
export PATH="$USERBIN:$PATH"
export PATH="$USERLOCALBIN:$PATH"
export PATH="$USRLOCALBIN:$PATH"
