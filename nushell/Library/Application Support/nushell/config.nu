# Terminals that start Nushell directly may omit Homebrew from PATH.
let brew_bins = ['/opt/homebrew/bin' '/usr/local/bin']
    | where {|bin| ($bin | path exists) and ($bin not-in $env.PATH) }
$env.PATH = ($env.PATH | append $brew_bins)

# Generate startup integrations for the installed versions.
let autoload_dir = ($nu.data-dir | path join 'vendor' 'autoload')
let integrations = [
    [program shell];
    [atuin nu]
    [starship nu]
    [zoxide nushell]
]
for integration in $integrations {
    let init_path = ($autoload_dir | path join $"dotfiles-($integration.program).nu")
    if (which $integration.program | is-not-empty) {
        mkdir $autoload_dir
        run-external $integration.program init $integration.shell | save --force $init_path
    } else if ($init_path | path exists) {
        rm $init_path
    }
}
