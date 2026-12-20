# config.nu
#
# Installed by:
# version = "0.112.2"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
$env.config.show_banner = false
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

# ${UserConfigDir}/nushell/config.nu
source $"($nu.cache-dir)/carapace.nu"

$env.config.table.mode = "none" # 罫線なし（他に "compact", "light", "basic" など）
$env.config.table.padding = { left: 0, right: 1 }
$env.config.table.header_on_separator = false
$env.config.table.index_mode = "never" # 左端のインデックス番号を消す
