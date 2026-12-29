set -gx SHELL /usr/bin/fish

# Disable default greeting
set -g fish_greeting ''

starship init fish | source

# Add .local/bin to PATH
fish_add_path -g $HOME/.local/bin


# opencode
fish_add_path /home/genarold/.opencode/bin

# fnm (keep last so its node takes precedence)
type -q fnm; and fnm env --use-on-cd --shell fish | source
