COMPLETION_WAITING_DOTS="true"
DISABLE_MAGIC_FUNCTIONS=true
# mise bootstrap --update keeps ~/.oh-my-zsh current.
zstyle ':omz:update' mode disabled

plugins=(
    brew
    bundler
    color-ssh
    docker
    fzf
    gh
    kubectl
    macos
    mise
)

fpath=(${HOME}/.zfunc $fpath)

ZSH=${HOME}/.oh-my-zsh
source ${ZSH}/oh-my-zsh.sh

alias ls='ls -aFGl'

setopt nobeep
setopt   braceccl
setopt noclobber
setopt   completealiases
setopt   cshjunkiehistory
setopt   extendedglob
setopt   globcomplete
setopt   globsubst
setopt   histallowclobber
setopt nohup
setopt nolistambiguous
setopt nolistbeep
setopt   magicequalsubst
setopt   monitor
setopt   numericglobsort
setopt   pathdirs
setopt   posixbuiltins
setopt nopromptcr
setopt   pushdsilent
setopt   pushdtohome
setopt   rcexpandparam
setopt   shoptionletters
setopt   zle

autoload -U promptinit
promptinit
prompt clint

# clint renders $WINDOW only when the prompt is set up, so rebuild it on change.
update_aws_window() {
    local window="${AWS_PROFILE:+${AWS_PROFILE} [${AWS_REGION:-${AWS_DEFAULT_REGION:-No region}}]}"
    [[ "${window}" == "${WINDOW}" ]] && return
    WINDOW="${window}"
    prompt clint
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd update_aws_window

eval "$(/opt/homebrew/bin/zsh-patina activate)"
