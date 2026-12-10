if [ -t 0 ]; then
  GPG_TTY=$(tty)
  export GPG_TTY
fi

load_shell_fragments() {
  local fragment

  if [ -n "${ZSH_VERSION:-}" ]; then
    setopt localoptions nullglob
  fi

  for fragment in "$HOME"/.rc.d/*; do
    if [ -f "$fragment" ] && [ -r "$fragment" ]; then
      . "$fragment"
    fi
  done
}

load_shell_fragments
unset -f load_shell_fragments
