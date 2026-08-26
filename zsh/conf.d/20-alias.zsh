# binds
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-delete-char

# zsh alias
alias reload="source ~/.zshrc"

# xdg
alias open="xdg-open"

# configs alias
alias wmconfig="$EDITOR ~/.config/niri"
alias zconfig="$EDITOR ~/.zshrc"
alias vconfig="$EDITOR ~/.config/nvim"
alias kconfig="$EDITOR ~/.config/kitty"
alias promptconfig="p10k configure"

# develop alias
alias v="nvim"
alias docker="podman"
alias nd='nix develop -c $SHELL'

# list alias
alias ls='eza --icons=always --oneline'
alias ll='eza -lh --icons=always --git --group-directories-first'
alias la='eza -lah --icons=always --git --group-directories-first'
alias lt='eza --tree --level=2 --icons=always --git-ignore'

alias cat='bat'

# hash -d
hash -d d=~/development
hash -d w=~/writting
hash -d notes=~/org
