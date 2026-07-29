#
# ~/.bashrc
#

[[ $- != *i* ]] && return

# -- History (keep last 20 lines) --
HISTSIZE=20
HISTFILESIZE=20
HISTFILE=~/.bash_history
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# -- Starship prompt --
eval "$(starship init bash)"

# -- Completions --
source /usr/share/bash-completion/bash_completion

# -- FZF --
export FZF_DEFAULT_OPTS="--height 60% --layout=reverse --border --preview 'bat --style=numbers --color=always {} 2>/dev/null | head -100'"
export FZF_DEFAULT_COMMAND="fd --type f --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"
source /usr/share/fzf/key-bindings.bash 2>/dev/null
source /usr/share/fzf/completion.bash 2>/dev/null
eval "$(fzf --bash 2>/dev/null)" || true

# -- Environment --
export EDITOR="nvim"
export VISUAL="nvim"
export PATH="$HOME/.local/bin:$PATH"

# -- Aliases --
alias ls="lsd"
alias grep='grep --color=auto'
