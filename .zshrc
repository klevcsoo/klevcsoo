# path to oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# zsh theme
ZSH_THEME="gallois"

# automatically update without asking
zstyle ':omz:update' mode auto

# update every week
zstyle ':omz:update' frequency 7

# plugins (custom: autosuggestions, syntax highlighting)
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# aliases
alias sizes="du -sh ./* | sort -h"
alias airport="/System/Library/PrivateFrameworks/Apple80211.framework/Versions/A/Resources/airport"
alias drink="time (mas update && brew update && brew upgrade -y && brew autoremove && brew cleanup --prune=all)"
alias port="sudo lsof -i -P | grep LISTEN | grep"
alias docker-cleanup="time (docker system df && docker system prune -a)"
alias podman-cleanup="time (podman builder prune -a -f && podman system prune -a -f)"
alias rcp="rsync -chavzP"

# NVM
export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

# set default editor to Nano
export VISUAL="nano"
export EDITOR="nano"
