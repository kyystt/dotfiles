#!/bin/bash

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"

link() {
    local src="$DOTFILES/$1"
    local dest="$2"

    if [[ ! -e "$src" ]]; then
        echo "[ERROR] Source not found: $src" >&2
        return 1
    fi

    if [[ -L "$dest" && "$(readlink -f "$dest")" == "$src" ]]; then
        echo "[OK] $dest"
        return
    fi

    # Remove empty directories left by Stow
    if [[ -d "$dest" && ! -L "$dest" ]]; then
        rmdir "$dest" 2>/dev/null || true
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        echo "[SKIP] $dest already exists"
        return
    fi

    mkdir -p "$(dirname "$dest")"
    ln -sT "$src" "$dest"

    echo "[LINK] $dest -> $src"
}

for dir in "$DOTFILES"/*/; do
    [[ -d "$dir" ]] || continue

    app="$(basename "$dir")"

    [[ "$app" == "zsh" ]] && continue

    link "$app" "$CONFIG/$app"
done

link "zsh/.zshrc" "$HOME/.zshrc"
link "zsh/.zshenv" "$HOME/.zshenv"
link "zsh/conf.d" "$HOME/conf.d"
