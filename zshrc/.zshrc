# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:/usr/local/bin:$HOME/.composer/vendor/bin:$PATH
export PATH="$HOME/.nub/bin:$PATH"

if [[ -r "$HOME/.profile" ]]; then
  source "$HOME/.profile"
fi

# History
[ -z "$HISTFILE" ] && HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_ignore_space
setopt inc_append_history
setopt share_history

# Changing directories
setopt auto_cd
setopt pushd_ignore_dups
setopt pushdminus

# Completion
setopt auto_menu
setopt always_to_end
# Other
setopt prompt_subst

plugins=(
  git
  docker
  docker-compose
  docker-machine
  dotenv
  gh
  gitignore
  macos
  virtualenv
  vscode
)
# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

ZSH_THEME=""
export TERM="xterm-256color"

source $ZSH/oh-my-zsh.sh

if [[ -r "$HOME/.config/shell/init.sh" ]]; then
  source "$HOME/.config/shell/init.sh"
fi

# Enable docker-machine completion.
if [[ -r /etc/bash_completion.d/docker-machine-prompt.bash ]]; then
  autoload bashcompinit
  bashcompinit
  source /etc/bash_completion.d/docker-machine-prompt.bash
fi

# Carapace completions; loaded after oh-my-zsh has run compinit.
if command -v carapace >/dev/null 2>&1; then
  export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
  source <(carapace _carapace zsh)
fi

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

if command -v atuin >/dev/null 2>&1; then
  eval "$(atuin init zsh)"
fi
