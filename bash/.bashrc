# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# History
HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# Better default navigation
shopt -s autocd
shopt -s cdspell

# Useful aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'

# Git shortcuts
alias gs='git status'
alias gl='git log --oneline --decorate --graph --all'
alias gd='git diff'
alias ga='git add'
alias gc='git commit'
alias gp='git push'

# Prefer readable output where supported
alias grep='grep --color=auto'

# mise provides the tools used by the integrations below.
eval "$(~/.local/bin/mise activate bash)"

# fzf: Ctrl-R history, Ctrl-T files, Alt-C directories
if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
fi

# Better cat when available
if command -v bat >/dev/null 2>&1; then
    alias cat='bat --paging=never'
fi

# zoxide: z jumps to a remembered directory; zi selects one with fzf.
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
fi

# Starship prompt
eval "$(starship init bash)"
