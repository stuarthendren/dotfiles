if [ -r "$HOME/.local/bin/env" ]; then
  . "$HOME/.local/bin/env"
fi

if [ -r "$HOME/.config/shell/brew.sh" ]; then
  . "$HOME/.config/shell/brew.sh"
fi

export EDITOR="${EDITOR:-code}"

export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# LM Studio CLI
case ":$PATH:" in
  *":$HOME/.lmstudio/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.lmstudio/bin" ;;
esac

if [ -r "$HOME/.config/shell/node.sh" ]; then
  . "$HOME/.config/shell/node.sh"
fi
