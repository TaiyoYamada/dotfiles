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

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/yamadataiyou/.local/share/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/yamadataiyou/.local/share/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/yamadataiyou/.local/share/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/yamadataiyou/.local/share/google-cloud-sdk/completion.zsh.inc'; fi


# Added by Antigravity CLI installer
export PATH="/Users/yamadataiyou/.local/bin:$PATH"
