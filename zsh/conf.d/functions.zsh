function swap() {
    mv "$1" "$1._tmp" && mv "$2" "$1" && mv "$1._tmp" "$2";
}

theme() {
    case "$1" in
        custom|p10k)
            export ZSH_THEME="$1"
            exec zsh
            ;;
        *)
            echo "Usage: theme [custom|p10k]"
            ;;
    esac
}
