# substrate (core layer)
source "~/.config/nushell/modules/substrate/general.nu"
source "~/.config/nushell/modules/substrate/theme.nu"
source "~/.config/nushell/modules/substrate/plugins.nu"
source "~/.config/nushell/modules/substrate/completion.nu"


source "~/.config/nushell/modules/forms/keybindings/ttycmd.nu"

# ManifoldOS — load order matters: roots before garden
source "~/.config/nushell/modules/forms/scripts/workspace-vc-roots.nu"
source "~/.config/nushell/modules/forms/scripts/ManifoldOS-Reshaping.nu"
source "~/.config/nushell/modules/forms/scripts/ManifoldOS-Build.nu"
source "~/.config/nushell/modules/forms/scripts/ManifoldOS-Weather.nu"

# session / tools
#source "~/.config/nushell/zellij.nu"
source "~/.config/nushell/modules/forms/scripts/workspace-garden.nu"
source "~/.config/nushell/modules/forms/scripts/zoxide.nu"

source "~/.config/nushell/modules/forms/aliases/cli.nu"

# external integrations
# atuin init is generated on demand (atuin init nu > this file);
# an empty placeholder keeps source working until then.
source "~/.local/share/atuin/init.nu"

$env.config.color_config = $light_theme

# starship (guarded: skip when not installed)
$env.NO_COLOR = "1"
if ((which starship | length) > 0) {
  starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")
}

# PSLEEP style
$env.PSLEEP_STYLE = "bar"
source "~/.cargo/env.nu"

# >>> splashboard >>>
# Added by `splashboard install`. Safe to remove.
# splashboard — render on new shell and on directory change
$env.config = ($env.config? | default {})
$env.config.hooks = ($env.config.hooks? | default {})
$env.config.hooks.env_change = ($env.config.hooks.env_change? | default {})
$env.config.hooks.env_change.PWD = (
    $env.config.hooks.env_change.PWD?
    | default []
    | append {|before, after| if $before != null and $before != $after { ^splashboard --on-cd } }
)
^splashboard
# <<< splashboard <<<


# see: show a .aiu file in the terminal as a formatted page (tools/see/see.rkt)
def see [file: path, --plain (-p)] {
  let script = ($env.AIU_NOTATION_ROOT | path join tools see see.rkt)
  let cols = (try { term size | get columns } catch { 80 })
  let racket = "/root/home/shape/opt/racket-full/bin/racket"
  with-env {LC_ALL: "C.UTF-8"} {
    if $plain {
      run-external $racket $script $file "--plain" "--width" ($cols | into string)
    } else {
      run-external $racket $script $file "--width" ($cols | into string)
    }
  }
}



# <<< aiu command

$env.AIU_RACKET = "/root/home/shape/opt/racket-full/bin/racket"
