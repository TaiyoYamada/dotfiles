# Homebrew on Apple Silicon
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi


# Added by Antigravity CLI installer
export PATH="/Users/yamadataiyou/.local/bin:$PATH"
