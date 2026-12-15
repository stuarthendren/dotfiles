case $- in
  *i*)
    if [ -r "$HOME/.bashrc" ]; then
      . "$HOME/.bashrc"
    fi
    ;;
  *)
    if [ -r "$HOME/.profile" ]; then
      . "$HOME/.profile"
    fi
    ;;
esac
