if [[ ! -o interactive && -r "$HOME/.profile" ]]; then
  . "$HOME/.profile"
fi
