export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

for nvm_path in "$NVM_DIR" "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/nvm" /usr/local/opt/nvm; do
  if [ -s "$nvm_path/nvm.sh" ]; then
    . "$nvm_path/nvm.sh" --no-use
    if [ -n "${BASH_VERSION:-}" ] && [ -r "$nvm_path/etc/bash_completion.d/nvm" ]; then
      . "$nvm_path/etc/bash_completion.d/nvm"
    fi
    break
  fi
done
unset nvm_path

if command -v nvm >/dev/null 2>&1 && nvm use --lts --silent; then
  NODE_BINARY_PATH=$(command -v node)
  export NODE_BINARY_PATH
fi
