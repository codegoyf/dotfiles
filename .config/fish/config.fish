starship init fish | source
zoxide init fish | source
fzf --fish | source
export PATH="$HOME/.local/bin:$PATH"

# pnpm
set -gx PNPM_HOME "/Users/michael/Library/pnpm"
if not string match -q -- "$PNPM_HOME/bin" $PATH
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
