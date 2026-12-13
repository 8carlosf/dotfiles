# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# colorize plugin config
export ZSH_COLORIZE_TOOL=chroma
export ZSH_COLORIZE_CHROMA_FORMATTER=terminal256
export ZSH_COLORIZE_STYLE="nord"

# plugins (brew, mise, uv, completions, …) are in ~/.antigenrc
source ~/dotfiles/bin/antigen.zsh
antigen init ~/.antigenrc

export PATH="$PATH:$HOME/.local/bin:$HOME/dotfiles/bin"

# aliases
alias zshconfig="vim ~/.zshrc"
alias v="vim"
alias python="python3"

# Do menu-driven completion.
zstyle ':completion:*' menu select

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
