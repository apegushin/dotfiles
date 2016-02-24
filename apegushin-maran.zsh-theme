# Theme with full path names and hostname
# Handy if you work on different servers all the time;
PROMPT='%{$fg[cyan]%}ap%{$reset_color%}@%{$fg[blue]%}%m:%{$fg[magenta]%}%~%{$reset_color%}$(git_prompt_info) %(!.#.$) '

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg[cyan]%} ("
ZSH_THEME_GIT_PROMPT_SUFFIX=")%{$reset_color%}"
