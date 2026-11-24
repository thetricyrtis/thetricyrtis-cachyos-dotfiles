# fzf
if test -f ~/.config/fzf/fzf.conf
    source ~/.config/fzf/fzf.conf
end
 
# Start
tput reset
fastfetch

# Other
set -g fish_greeting
set -gx GTK_CSD 0
set -gx GODOT_DISPLAY_DRIVER wayland
set -gx EDITOR micro
set -gx VISUAL micro

fish_add_path ~/go/bin
fish_add_path ~/.cargo/bin

# Other Alias
alias ls="eza --icons --group-directories-first"
alias ll="eza -lah --icons --group-directories-first"
alias la="eza -a --icons --group-directories-first"
alias cat="bat --style=plain"
alias c="clear"
alias ff="fastfetch"

# Starship prompt
starship init fish | source

# Zoxide
zoxide init fish | source
