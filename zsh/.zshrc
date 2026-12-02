# Keep PATH entries unique while allowing path=(...) additions below.
typeset -U path PATH

for bin_dir in "$HOME/.npm-global/bin" "$HOME/.mint/bin" "$HOME/.local/bin"; do
  [[ -d "$bin_dir" ]] && path=("$bin_dir" "$path[@]")
done
unset bin_dir

export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
[[ -d "$PNPM_HOME" ]] && path=("$PNPM_HOME" "$path[@]")

if [[ -d "$HOME/.antigravity/antigravity/bin" ]]; then
  path=("$HOME/.antigravity/antigravity/bin" "$path[@]")
fi

if [[ -d "/Applications/Android Studio.app/Contents/jbr/Contents/Home" ]]; then
  export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
  path=("$JAVA_HOME/bin" "$path[@]")
fi

source "$HOME/.config/zsh/aliases.zsh"

command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# fzf: Ctrl+R history search, Ctrl+T file search, Alt+C directory jump.
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

# zoxide: smarter cd; jump with `z <keyword>`.
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"

# Machine-specific settings and secrets belong here, outside Git.
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

autoload -Uz compinit && compinit -C

# study の補完
_study() {
  local -a commands
  commands=(add append search cat list move done orphans sync open init completion help)
  if (( CURRENT == 2 )); then
    compadd -- ${commands[@]}
  else
    compadd -- ${(f)"$(study __slugs 2>/dev/null)"}
  fi
}
compdef _study study
alias homescreen='open vnc://taiyoyamada@ichironomacbook-pro'

# Unity CLI
. "/Users/yamadataiyou/.unity/env"

alias claude='MCP_PROTOCOL_NEGOTIATION=legacy claude --dangerously-load-development-channels server:jobneko-channel'
