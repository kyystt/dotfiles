# completions
zinit light zsh-users/zsh-completions
autoload -Uz compinit
compinit
zinit cdreplay -q

# git aliases
zinit snippet OMZP::git

# fuzzy finder
source <(fzf --zsh) # fzf history widget
zinit light Aloxaf/fzf-tab

# suggestions
zinit light zsh-users/zsh-autosuggestions

# syntax highlighting
zinit light zsh-users/zsh-syntax-highlighting

# vi mode
zinit light jeffreytse/zsh-vi-mode

# zoxide
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh --cmd cd)"
fi
