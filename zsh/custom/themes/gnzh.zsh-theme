# Based on bira theme (modified gnzh)

setopt prompt_subst

# Abbreviate pwd: first letter of each parent dir, full current dir name
_abbrev_pwd() {
  local p="${(%):-%~}"
  [[ "$p" != */* ]] && echo "$p" && return
  local parts=("${(@s:/:)p}")
  local len=${#parts}
  local result=""
  for (( i=1; i<len; i++ )); do
    if [[ -n "${parts[$i]}" ]]; then
      result+="${parts[$i][1]}/"
    else
      result+="/"
    fi
  done
  result+="${parts[$len]}"
  echo "$result"
}

() {

local PR_USER PR_USER_OP PR_PROMPT PR_HOST

# Check the UID
if [[ $UID -ne 0 ]]; then # normal user
  PR_USER='%F{green}ap%f'
  PR_USER_OP='%F{green}%#%f'
  PR_PROMPT='%f➤ %f'
else # root
  PR_USER='%F{red}ap%f'
  PR_USER_OP='%F{red}%#%f'
  PR_PROMPT='%F{red}➤ %f'
fi

# Check if we are on SSH or not
if [[ -n "$SSH_CLIENT"  ||  -n "$SSH2_CLIENT" ]]; then
  PR_HOST='%F{red}%M%f' # SSH
else
  PR_HOST='%F{green}%m%f' # no SSH
fi

local user_host="${PR_USER}%F{cyan}@${PR_HOST}"
local current_dir='%B%F{blue}$(_abbrev_pwd)%f%b'
local git_branch='$(git_prompt_info)'
local venv_prompt='$(virtualenv_prompt_info)'

PROMPT="╭─${venv_prompt}${user_host} ${current_dir} ${git_branch}
╰─$PR_PROMPT "
RPROMPT=""

ZSH_THEME_GIT_PROMPT_PREFIX="%F{yellow}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_RUBY_PROMPT_PREFIX="%F{red}‹"
ZSH_THEME_RUBY_PROMPT_SUFFIX="›%f"
ZSH_THEME_VIRTUALENV_PREFIX="%F{red}("
ZSH_THEME_VIRTUALENV_SUFFIX=")%f "

}
