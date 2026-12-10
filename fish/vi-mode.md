Doc link: https://fishshell.com/docs/current/interactive.html#vi-mode
Turn on: `set -g fish_key_bindings fish_vi_key_bindings`
Turn off: `set -g fish_key_bindings fish_default_key_bindings` - actually there is no turn on/off, one just changes key bindings (default is in fact just EMACS)

Can put this into `~/.config/fish/config.fish` to make it permanent. (unclear if -g is already doing it)
