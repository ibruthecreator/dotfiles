alias src='cd ~/src && cd "$(ls | gum filter)"'
alias lsc='cd "$(ls | gum filter)"'
alias cursor-cd='cursor cd "$(ls | gum filter)"'

# Prompt
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

function parse_git_branch() {
    git branch 2> /dev/null | sed -n -e 's/^\* \(.*\)/[\1]/p'
}

COLOR_DEF=$'%f'
COLOR_DIR=$'%F{44}'
COLOR_GIT=$'%F{10}'
setopt PROMPT_SUBST
export PROMPT='${COLOR_DIR}%1~ ${COLOR_GIT}$(parse_git_branch)${COLOR_DEF} > '
export SCRIPT=~/Users/mohammed/src/scripts/new_project.py
export PATH=~/bin:~/Library/Python/3.9/bin:${SCRIPT}:~/.local/bin/:$PATH
export EDITOR=vim

# Choose Repo
clone() {
  local dest
  dest="$(~/bin/choose-repo.sh)"
  # If script failed, don't cd
  if [[ $? -ne 0 || -z "$dest" ]]; then
    return 1
  fi
  cd "$dest" || return 1
}
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

# bun completions
[ -s "/Users/mohammed.ibrahim/.bun/_bun" ] && source "/Users/mohammed.ibrahim/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pick script
source ~/.config/pick-script.zsh
