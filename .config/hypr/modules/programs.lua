-- Programs configuration
-- Set programs that you use

local terminal    = "ghostty"
local fileManager = "nautilus"
local launcher    = "~/.local/bin/gpui-shell launcher"
local clipboard   = "~/.local/bin/gpui-shell launcher clipboard"
local powermenu   = "~/.local/bin/gpui-shell launcher menus:power"

-- Launcher de gpui-shell (interfaz, ~/.config/gpui-shell/src/launcher.rs) + Elephant
-- (motor): apps, clipboard y menús. Los menús propios están en ~/.config/elephant/menus/.

return {
    terminal    = terminal,
    fileManager = fileManager,
    clipboard   = clipboard,
    launcher    = launcher,
    powermenu   = powermenu,
}
