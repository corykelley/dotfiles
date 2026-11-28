# Oh My Zsh (no theme set; Starship handles the prompt)
export ZSH="$HOME/.oh-my-zsh"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

# Turn off autocorrect (must come after Oh My Zsh loads)
unsetopt correct correct_all

# Make Ctrl+L and "clear" keep scrollback history
clear_screen_save_scrollback() { printf '\e[H\e[22J'; zle redisplay }
zle -N clear_screen_save_scrollback
bindkey '^L' clear_screen_save_scrollback
alias clear='printf "\e[H\e[22J"'

# Aliases
alias l1="ls -1A"            # List one item per line, including hidden files
alias editzsh="code ~/.zshrc" # Edit this file in VS Code
alias brewupall="brew update && brew upgrade && brew cleanup" # Update, upgrade, clean up

# Node version manager (nvm)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Ruby version manager (rbenv)
eval "$(rbenv init - zsh)"

# Python version manager (pyenv)
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# Starship prompt
eval "$(starship init zsh)"