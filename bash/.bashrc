# ~/.bashrc: minimal, self-contained bash for servers (no plugins, no extra tools)

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export EDITOR=vim
export PATH="$PATH:$HOME/.local/bin"

# aliases
alias v='vim'
alias ll='ls -lah'
alias grep='grep --color=auto'
alias rm='rm -I'
alias gl="git log --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
alias share='python3 -m http.server'
alias calc='python3 -ic "from math import *"'
alias private_mode='unset HISTFILE'
if ls --color=auto / >/dev/null 2>&1; then alias ls='ls --color=auto'; else alias ls='ls -G'; fi  # GNU vs BSD ls

# prompt: blank line, user@host (host only over ssh), short path
PROMPT_DIRTRIM=2
if [[ -n $SSH_CONNECTION ]]; then host='\[\e[33m\]\h\[\e[0m\] '; else host=''; fi
PS1="\n${host}\[\e[34m\]\w\[\e[0m\] \$ "
unset host

# history: big, shared between sessions, no duplicates, timestamped
shopt -s histappend cmdhist
PROMPT_COMMAND='history -a'
HISTSIZE=500000
HISTFILESIZE=100000
HISTCONTROL="erasedups:ignoreboth"
HISTIGNORE="&:[ ]*:exit:ls:bg:fg:history:clear"
HISTTIMEFORMAT='%F %T '

# shell behaviour (some need bash 4+, so errors are silenced)
shopt -s checkwinsize
shopt -s globstar autocd dirspell cdspell 2>/dev/null
shopt -s nocaseglob

# readline: case-insensitive completion, up/down search history by prefix
bind "set completion-ignore-case on"
bind "set show-all-if-ambiguous on"
bind "set mark-symlinked-directories on"
bind Space:magic-space
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# bash-completion, if the system has it
for f in /usr/share/bash-completion/bash_completion /opt/homebrew/etc/profile.d/bash_completion.sh; do
    [[ -r $f ]] && . "$f" && break
done
unset f

# coloured man pages
man() {
    LESS_TERMCAP_mb=$'\e[01;31m' LESS_TERMCAP_md=$'\e[01;38;5;74m' \
    LESS_TERMCAP_me=$'\e[0m' LESS_TERMCAP_se=$'\e[0m' LESS_TERMCAP_so=$'\e[38;5;246m' \
    LESS_TERMCAP_ue=$'\e[0m' LESS_TERMCAP_us=$'\e[04;38;5;146m' command man "$@"
}
