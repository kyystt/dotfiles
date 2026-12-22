# load modules
zmodload zsh/complist
autoload -U colors && colors

# cmp opts
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':completion:*' menu no
zstyle ':completion:*' special-dirs false

# main opts
unsetopt BEEP

setopt menu_complete
setopt autocd
setopt correct
setopt no_case_glob no_case_match
setopt globdots
setopt extended_glob
setopt interactive_comments
setopt magicequalsubst
setopt nonomatch
setopt notify
setopt numericglobsort
setopt promptsubst
unsetopt prompt_sp

[[ -t 0 ]] && stty stop undef

# git
autoload -Uz vcs_info

# history opts
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$XDG_CACHE_HOME/zsh_history"

mkdir -p "$XDG_STATE_HOME/zsh/history"

setopt share_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt hist_find_no_dups
setopt hist_save_no_dups
