# Terminals that start Nushell directly may omit Homebrew from PATH.
let brew_bins = ['/opt/homebrew/bin' '/usr/local/bin']
    | where {|bin| ($bin | path exists) and ($bin not-in $env.PATH) }
$env.PATH = ($env.PATH | append $brew_bins)

# Let carapace fall back to zsh, fish and bash completions for commands
# it has no completer of its own for.
$env.CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense'

# Generate startup integrations for the installed versions.
let autoload_dir = ($nu.data-dir | path join 'vendor' 'autoload')
let integrations = [
    [program args];
    [atuin [init nu]]
    [carapace [_carapace nushell]]
    [starship [init nu]]
    [zoxide [init nushell]]
]
for integration in $integrations {
    let init_path = ($autoload_dir | path join $"dotfiles-($integration.program).nu")
    if (which $integration.program | is-not-empty) {
        mkdir $autoload_dir
        run-external $integration.program ...$integration.args | save --force $init_path
    } else if ($init_path | path exists) {
        rm $init_path
    }
}
