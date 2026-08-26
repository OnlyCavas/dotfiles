if [[ -z "$TMUX" && -n "$KITTY_WINDOW_ID" ]]; then
  exec tmux new-session -A -s "${TMUX_SESSION:-main}"
fi

if [[ -n "$TMUX" && "$(tmux display-message -p '#S')" == scratch* ]]; then
  if ! tmux show-environment FF_SHOWN &>/dev/null; then
    fastfetch
    tmux set-environment FF_SHOWN 1
  fi
fi

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

for file in ~/.config/zsh/conf.d/*.zsh(N); do
  source "$file"
done

setopt AUTO_CD
autoload -Uz compinit && compinit

eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"
