# dotfiles

Personal macOS development environment for Zsh, Git, Starship, WezTerm, Ghostty,
Google Japanese Input, Karabiner-Elements, Neovim (LazyVim), VS Code, lazygit, gh,
and macOS defaults. Shell tooling includes fzf, zoxide, and git-delta.

## Setup

Install Homebrew, then clone and bootstrap the repository:

```sh
git clone git@github.com:TaiyoYamada/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

To install only the configuration files without Homebrew packages:

```sh
./install.sh
```

Optional setup steps can also be run independently:

```sh
./vscode/install-extensions.sh
./macos/defaults.sh
```

Existing configuration files are moved to `~/.dotfiles-backup/<timestamp>`
before symbolic links are created.

Ghostty loads its settings and background image from links in
`~/Library/Application Support/com.mitchellh.ghostty/`.

On a new Mac, if Google Japanese Input is missing from the input menu after
bootstrap, add it under System Settings → Keyboard → Text Input → Edit.
Your input source selection, personal dictionary, and conversion history
are stored on each Mac.

After installation, edit `~/.gitconfig.local` with your Git identity. Put
machine-specific configuration and secrets in `~/.zshrc.local`; neither local
file is tracked by this repository.

VS Code settings intentionally exclude temporary paths, account data, and
project identifiers. The extension list is stored in `vscode/extensions.txt`.

Karabiner-Elements rewrites `karabiner.json` on save, so `~/.config/karabiner`
is linked as a directory; its `automatic_backups/` are ignored.

Claude Code and Codex settings live in the separate `agent-harness`
repository, which links them into `~/.claude` and `~/.codex`.

Only `config.yml` is tracked for gh; `~/.config/gh/hosts.yml` holds
authentication tokens and stays out of the repository. Git uses delta as
its pager, so `git-delta` (installed via the Brewfile) is expected on PATH.

## Update packages

Edit `Brewfile`, then run:

```sh
brew bundle --file ~/.dotfiles/Brewfile
```

## Validation

Run the same checks used by GitHub Actions:

```sh
./check.sh
```

Lua files are checked with `luac` (the `lua` formula in the Brewfile); the
check is skipped when it is not installed.
