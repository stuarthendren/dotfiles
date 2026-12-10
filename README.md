# Dotfiles

This repository sets up a Mac the same way every time. It holds the
configuration for the shells, Git, the terminal prompt, the AeroSpace window
manager, the Karabiner-Elements keyboard remap, and VS Code, together with a
`Brewfile` of the tools they depend on. One `./setup` command installs those
tools and links each config file into place, so changes made here apply
immediately and stay under version control. Where a tool supports it, its
config lives under `~/.config` rather than as a loose file in your home
directory. The exceptions are `~/.profile`, the Bash and Zsh startup files,
the Nushell and VS Code settings under `~/Library/Application Support/`, and
the `~/.rc.d/` startup fragments.

GNU Stow links the files in each top-level package into your home directory.

| Package | Home directory paths |
| --- | --- |
| `shell` | `~/.profile`, `~/.rc.d/`, and the shared shell, Starship, Atuin, and encrypted secrets files under `~/.config/` |
| `bashrc` | `~/.bash_profile` and `~/.bashrc` |
| `zshrc` | `~/.zprofile` and `~/.zshrc` |
| `nushell` | `~/Library/Application Support/nushell/config.nu` |
| `git` | `config`, `aliases`, `ignore`, and `attributes` under `~/.config/git/` |
| `gh` | `~/.config/gh/config.yml` |
| `aerospace` | `aerospace.toml` and the `focus-app.sh` helper under `~/.config/aerospace/` |
| `karabiner` | The `~/.config/karabiner/` folder itself, which holds `karabiner.json` |
| `vscode` | `settings.json` and `keybindings.json` under `~/Library/Application Support/Code/User/` |

Karabiner-Elements only notices config changes when the whole
`~/.config/karabiner` folder is the link, so setup stows `karabiner` without
`--no-folding`. Every other package keeps `--no-folding`. If Karabiner already
created a real `~/.config/karabiner` folder, setup stops so you can move it
aside.

## Installation

From the repository root on macOS:

```sh
./setup --dry-run
./setup
```

Setup installs the tools, AeroSpace, Karabiner-Elements, and JetBrains Mono fonts listed in `Brewfile`
without upgrading installed dependencies. It adds Oh My Zsh when the Zsh
package is selected and configures nvm to default to Node LTS for the shared
shell package. With the default Stow options, setup previews the selected
links and stops on conflicts. Stow reads the repository's `.stowrc`, which
skips `.DS_Store` files, and also `~/.stowrc`, so check any options there
that change conflict handling. With `--adopt` enabled, Stow
can move a conflicting home file into the repo and replace the package copy.

Use `./setup --install-homebrew` to install Homebrew on a Mac that lacks it.
To select a subset of the links, repeat `--package`, for example
`./setup --package bashrc --package git`. Selecting `bashrc`, `zshrc`, or
`nushell` also selects `shell`. Dry runs preview individual links when Stow is
available.

### Link manually

Install GNU Stow with `brew install stow`, then preview and apply the links:

```sh
stow --target="$HOME" --no-folding --simulate --verbose shell bashrc zshrc nushell git gh aerospace vscode
stow --target="$HOME" --no-folding shell bashrc zshrc nushell git gh aerospace vscode
```

Package names can be selected individually. `--no-folding` keeps `~/.rc.d/`
as a directory with individual links, so it can also hold local files.

Stow `karabiner` separately, without `--no-folding`, so the whole folder is
linked. If Karabiner-Elements already created `~/.config/karabiner`, move it
aside first. Then restart Karabiner's agent so it watches the new folder:

```sh
stow --target="$HOME" karabiner
launchctl kickstart -k "gui/$(id -u)/org.pqrs.service.agent.Karabiner-Console-User-Server"
```

If you're migrating an existing checkout, remove the old symlinks that still
point to the original files at the repository root or under `rc/` before
running Stow. Move any conflicting regular files aside after checking their
contents. Nushell may have already generated a starter `config.nu` under
`~/Library/Application Support/nushell/`. Move it aside before linking the
managed file.

If an earlier Stow install linked `~/.aerospace.toml` or `~/focus-app.sh`,
run `stow --target="$HOME" --no-folding --restow aerospace` to remove those
links and link the files under `~/.config/aerospace/`. AeroSpace reports an
error if it finds both config locations. Then run `aerospace reload-config`.

If an earlier Stow install linked both shells from the `shell` package,
refresh those links with `stow --target="$HOME" --no-folding --delete shell --stow shell bashrc zshrc`.

## Git diff tools and signing

`git/.config/git/attributes` uses exiftool, pandoc, and poppler's
`pdftotext` to diff image metadata, Word documents, and PDFs. Setup installs
them from `Brewfile`. For manual setup, run
`brew install exiftool pandoc poppler`.

When the Git package is selected, `./setup` also updates the local
`~/.gnupg/gpg-agent.conf` with an 8-hour idle cache, a 24-hour maximum,
and the path to Homebrew’s `pinentry-mac`. Git signs commits by default.
On a new Mac, restore the private signing key that matches the configured
`user.signingkey` from your secure backup. Check that GnuPG can find it:

```sh
gpg --list-secret-keys "$(git config --global --get user.signingkey)"
```

Run `gh auth login` if you want GitHub CLI to sign in on the new Mac.
Git uses `code --wait` as its editor, so install VS Code with its `code` CLI
available or set `GIT_EDITOR` to your preferred editor.

## Shell dependencies

Install `shell` with any of `bashrc`, `zshrc`, and `nushell`.

Bash and Zsh source every readable file in `~/.rc.d/` at startup. That
covers the managed aliases, the `with_secrets` function, the VS Code `code`
path, and any machine-local fragments you add there. Nushell doesn't load
these fragments.

Bash, Zsh, and Nushell use Starship’s Catppuccin Powerline preset. The shared
`shell` package links it into `~/.config/starship.toml`. For manual setup,
run `brew install starship` and `brew install --cask font-jetbrains-mono-nerd-font`,
then select JetBrainsMono Nerd Font Mono in your terminal. Install Oh My Zsh
at `~/.oh-my-zsh` for Zsh's plugins.

Run `nu` to start Nushell. It uses the same font as the terminal window.
Starting it from the configured Bash or Zsh session also carries over the
Node LTS path.

Bash, Zsh, and Nushell use zoxide to learn directories as you visit them.
Use `z keyword` to jump or `zi` to choose a match with fzf.

Atuin records new interactive commands from all three shells in a local
history database. Press Ctrl-R to search and Enter to insert a result for
editing. The Up arrow keeps its usual behavior. The shared `shell` package
links `~/.config/atuin/config.toml`, where automatic sync is disabled.

If you previously linked the Powerlevel10k config with Stow, run
`stow --target="$HOME" --no-folding --restow zshrc` to remove its obsolete link.

Install Node LTS once with `nvm install --lts`, then run
`nvm alias default 'lts/*'` to make it the nvm default. Bash and Zsh
select the installed LTS at startup.

## Secrets

Use SOPS and age for environment variables you want to version. Setup installs
both tools. The repo commits the encrypted values and the public recipient in
`.sops.yaml`. Each Mac that needs access must have a matching age identity,
stored outside the repo. With the default macOS settings, SOPS looks in
`~/Library/Application Support/sops/age/keys.txt`.

From the repo root, create or edit the encrypted file and link it into your
home directory:

```sh
mkdir -p shell/.config/dotfiles
SOPS_EDITOR='vim -n -i NONE' sops edit shell/.config/dotfiles/secrets.enc.env
stow --target="$HOME" --no-folding shell
```

Enter one assignment per line in the SOPS editor, such as
`GH_TOKEN=...` or `ANTHROPIC_API_KEY=...`. For a new file, replace SOPS’s
example content. SOPS saves the file encrypted when you exit the editor.
Before committing, inspect the file as stored on disk. Token values should
appear as `ENC[...]`. The age identity and any plaintext copy belong outside
Git.

In a new Bash or Zsh session, use `with_secrets 'gh api user --jq .login'`
to run one command, or `with_secrets` to open an interactive subshell. The
parent shell never receives the decrypted values. If you still use the ignored
`~/.rc.d/secrets` startup fragment, remove migrated assignments from it
after testing the encrypted workflow.

### Moving to 1Password

When your vault is ready, save a recovery copy of
`~/Library/Application Support/sops/age/keys.txt` in a private 1Password item.
On a new Mac, restore the identity to that path with file permissions
`0600`. If the file already contains other age identities, append the
restored identity so you keep access to files encrypted for those keys.
This lets `with_secrets` continue to use SOPS.

To load tokens directly from 1Password instead:

1. Install the CLI with `brew install --cask 1password-cli`. In the unlocked
   1Password app, go to **Settings → Developer** and enable **Integrate with
   1Password CLI**. Run `op vault list` and approve the prompt.
   [1Password CLI setup](https://www.1password.dev/cli/get-started)
2. Save the GitHub and Anthropic tokens in 1Password. Copy each field's
   secret reference into a file at the repo root named
   `secrets.1password.env`, using these example variable names:

   ```dotenv
   GH_TOKEN=op://Private/GitHub/token
   ANTHROPIC_API_KEY=op://Private/Anthropic/api-key
   ```

   Use the references from your own vault. The file can be committed with
   references only. [Secret reference syntax](https://www.1password.dev/cli/secret-reference-syntax)

3. Test the references without printing the token values:

   ```sh
   op run --env-file=./secrets.1password.env -- sh -c 'test -n "$GH_TOKEN" && test -n "$ANTHROPIC_API_KEY"'
   ```

   Replace the `sh -c …` part with the command that needs the tokens, or
   use `zsh -i` for a subshell with access to both.
   [`op run` reference](https://www.1password.dev/cli/reference/commands/run)

## Window management keys

macOS blocks global shortcuts whose only modifiers are Option or
Option+Shift, so Option-1 types `¡` instead of reaching AeroSpace.
Karabiner-Elements turns a held Caps Lock into Cmd+Option+Shift. Add Ctrl
to get all four modifiers. A quick tap still toggles Caps Lock.

| Keys | Action |
| --- | --- |
| Caps + 1–9 or a workspace letter | Go to that workspace |
| Caps + Ctrl + 1–9 or a workspace letter | Move the window to that workspace |
| Caps + H/J/K/L | Focus left, down, up, or right |
| Caps + Ctrl + H/J/K/L | Move the window left, down, up, or right |
| Caps + `-` / `=` | Shrink or grow the window |
| Caps + `/` / `,` | Tiles or accordion layout |
| Caps + F | Fullscreen |
| Caps + Tab | Previous workspace |
| Caps + Ctrl + Tab | Move the workspace to the next monitor |
| Caps + `;` | Service mode |

The workspace letters are A, B, C (Claude), D (Dev), M (Media), N (Notes),
O (Other), P (Personal), R (Reading), S (Social), T (Terminal), and Z (Work).

The first time Karabiner-Elements opens, allow its driver extension and
Input Monitoring in System Settings when macOS asks.

## macOS setup

Use `./setup --macos` or `./setup --dock` to opt in to system preferences
or replace the Dock layout. Preview the pinned apps and Downloads stack with
`./dock --dry-run`. You can also run `./macos` and `./dock` directly from the
repository root. `./macos` also opens `Committed.terminal` to import the
Terminal profile and sets JetBrainsMono Nerd Font Mono as Terminal's font.
The Terminal theme is based on
[Relaxed Terminal Themes](https://github.com/Relaxed-Theme/relaxed-terminal-themes#terminal).
