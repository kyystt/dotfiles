# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

ZSH_CONF_DIR="$HOME/dotfiles/zsh/conf.d"

source "$ZSH_CONF_DIR/options.zsh"
source "$ZSH_CONF_DIR/zinit.zsh"
source "$ZSH_CONF_DIR/keybindings.zsh"
source "$ZSH_CONF_DIR/plugins.zsh"
source "$ZSH_CONF_DIR/functions.zsh"
source "$ZSH_CONF_DIR/prompt.zsh"
source "$ZSH_CONF_DIR/aliases.zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
