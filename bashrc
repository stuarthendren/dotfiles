echo "BASH PROFILE ACTIVATED"

# Load all files from .rc.d directory
if [ -d "$HOME/.rc.d" ]; then
  for file in "$HOME"/.rc.d/*; do
    [ -r "$file" ] || continue
    # shellcheck disable=SC1090
    source "$file"
  done
fi

if [ -r "$HOME/.local/bin/env" ]; then
  # shellcheck disable=SC1091
  . "$HOME/.local/bin/env"
fi
