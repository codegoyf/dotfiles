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

## Manual steps

Things bootstrap doesn't cover:

- Generate a new SSH key and add it to GitHub
- Sign into VSCode Settings Sync
- App Store apps
