status is-interactive; or exit

# Keep Starship's Catppuccin palette in sync with the terminal's light/dark
# theme (which Ghostty switches automatically with macOS appearance).
#
# The tracked ~/.config/starship.toml is never modified. Instead, a copy with
# the right palette is generated in ~/.cache/starship/ and pointed to via
# STARSHIP_CONFIG. Copies are regenerated whenever starship.toml is newer.
function __starship_catppuccin_sync --on-variable fish_terminal_color_theme
    switch $fish_terminal_color_theme
        case light
            set flavor latte
        case dark
            set flavor macchiato
        case '*'
            return
    end

    set -l src ~/.config/starship.toml
    set -l dest ~/.cache/starship/$flavor.toml
    if not test -f $dest; or test $src -nt $dest
        mkdir -p (path dirname $dest)
        sed "s/^palette = .*/palette = \"catppuccin_$flavor\"/" $src >$dest
    end
    set -gx STARSHIP_CONFIG $dest
end

__starship_catppuccin_sync
