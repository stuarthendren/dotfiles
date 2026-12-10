if [ -r "$HOME/.profile" ]; then
  . "$HOME/.profile"
fi

if [ -r "$HOME/.config/shell/init.sh" ]; then
  . "$HOME/.config/shell/init.sh"
fi

if [[ $- == *i* ]]; then
  if command -v atuin >/dev/null 2>&1; then
    eval "$(atuin init bash)"
  fi
  if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
  fi
  if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
  fi
fi
