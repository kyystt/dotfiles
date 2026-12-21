ZSH_THEME_DIR="$HOME/dotfiles/zsh/themes"

case "${ZSH_THEME:-custom}" in
    custom)
        source "$ZSH_THEME_DIR/custom.zsh"
        ;;
    p10k)
        source "$ZSH_THEME_DIR/p10k.zsh"
        ;;
esac
