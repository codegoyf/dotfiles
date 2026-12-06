# Michael's dotfiles

Personal dotfiles for my own macOS setup, managed with [yadm](https://yadm.io/). Not intended as a general-purpose template — feel free to borrow from it, but expect things tailored to my machine and preferences.

## Quick start

On a fresh Mac, nothing needs to be installed first:

```sh
xcode-select --install   # git; wait for the dialog to finish
curl -fLo /tmp/yadm https://github.com/yadm-dev/yadm/raw/master/yadm && chmod a+x /tmp/yadm
/tmp/yadm clone --bootstrap https://github.com/codegoyf/dotfiles.git
```

The throwaway `/tmp/yadm` is only used for the clone; bootstrap installs Homebrew, and the Brewfile installs a permanent `yadm`.

Reopen your terminal when bootstrap finishes.

## What's tracked

| Tool | Config |
|------|--------|
| [fish](https://fishshell.com) | `~/.config/fish/` |
| [starship](https://starship.rs) | `~/.config/starship.toml` |
| [ghostty](https://ghostty.org) | `~/.config/ghostty/config.ghostty` |
| [mise](https://mise.jdx.dev) | `~/.config/mise/config.toml` |
| [lsd](https://github.com/lsd-rs/lsd) | `~/.config/lsd/` |
| [git](https://git-scm.com) | `~/.gitconfig` |
| ssh (config only, not keys) | `~/.ssh/config` |
| [homebrew](https://brew.sh) | `~/.Brewfile` |

VSCode settings are synced via Settings Sync — not in this repo.

## Bootstrap

`~/.config/yadm/bootstrap` does the following:

1. Installs Homebrew if missing
2. Runs `brew bundle install --global` from `~/.Brewfile`
3. Sets fish as the default shell (adds to `/etc/shells`, runs `chsh`)
4. Runs `mise install` to install configured runtimes (Node, pnpm, etc.)
5. Installs Claude Code (native installer) if missing
6. Installs the `gh-poi` gh extension if missing

## Secrets

Nothing in this repo contains secrets. Any machine-specific or sensitive values should be handled outside version control.

## Apps to install manually

These are installed with their official installers rather than Homebrew, so bootstrap doesn't install them:

| App | Download | Notes |
|-----|----------|-------|
| [OrbStack](https://orbstack.dev) | orbstack.dev/download | Docker and Linux VMs. `config.fish` and `~/.ssh/config` include OrbStack's integration, which does nothing until it's installed |
| [1Password](https://1password.com) | 1password.com/downloads/mac | |
| [Google Chrome](https://www.google.com/chrome/) | google.com/chrome | |
| [Claude](https://claude.ai/download) | claude.ai/download | Desktop app (Claude Code is installed by bootstrap) |
| [Visual Studio Code](https://code.visualstudio.com) | code.visualstudio.com | Then sign into Settings Sync |
| [Linear](https://linear.app/download) | linear.app/download | |
| [Notion](https://www.notion.com/desktop) | notion.com/desktop | |
| [Raycast](https://www.raycast.com) | raycast.com | Set the launcher hotkey on first run |
| [Proton Mail](https://proton.me/mail/download) | proton.me/mail/download | |
| Logic Pro | App Store | |

## Manual steps

Things bootstrap doesn't cover:

- Install the apps listed above
- Generate a new SSH key and add it to GitHub
- Sign into VSCode Settings Sync
- Other App Store apps
