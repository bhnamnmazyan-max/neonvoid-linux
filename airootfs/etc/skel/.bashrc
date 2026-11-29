# NeonVoid shell - neon green hacker prompt
[[ $- != *i* ]] && return

HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend checkwinsize

PS1='\[\e[38;5;46m\]┌──[\[\e[1;38;5;46m\]\u@\h\[\e[0;38;5;46m\]]─[\[\e[38;5;51m\]\w\[\e[0;38;5;46m\]]\n└─\[\e[1;38;5;46m\]λ\[\e[0m\] '

alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lah'
alias grep='grep --color=auto'
alias ff='fastfetch'
alias top='btop'
alias vi='vim'
alias update='sudo pacman -Syu'
alias theme-import='cosmic-settings appearance import /usr/share/neonvoid/theme/neonvoid-dark.ron'

export EDITOR=vim
export STARSHIP_CONFIG=/dev/null

if command -v fastfetch >/dev/null 2>&1 && [ -z "${NEONVOID_NO_FETCH:-}" ]; then
  fastfetch --config "$HOME/.config/fastfetch/config.jsonc" 2>/dev/null || true
fi
