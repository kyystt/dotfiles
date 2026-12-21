# XDG
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# others
export HYPRSHOT_DIR="$HOME/Pictures/Screenshots"

# PATH
typeset -U path PATH

path+=(
    "$HOME/.local/share/gem/ruby/3.4.0/bin"
    "$HOME/.local/bin"
)

export PATH
