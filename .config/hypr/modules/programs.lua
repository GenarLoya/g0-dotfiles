-- Programs configuration
-- Set programs that you use

local terminal    = "kitty"
local fileManager = "nautilus"
local launcher    = "~/.local/bin/g0-shell launcher"
local clipboard   = "~/.local/bin/g0-shell launcher clipboard"
local powermenu   = "~/.local/bin/g0-shell launcher menus:power"

-- Launcher de g0-shell (interfaz, ~/.config/g0-shell/src/launcher.rs) + Elephant
-- (motor): apps, clipboard y menús. Los menús propios están en ~/.config/elephant/menus/.

return {
    terminal    = terminal,
    fileManager = fileManager,
    clipboard   = clipboard,
    launcher    = launcher,
    powermenu   = powermenu,
}
