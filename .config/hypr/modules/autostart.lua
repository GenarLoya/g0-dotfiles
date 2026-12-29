--------------------------------
---- AUTOSTART ------
--------------------------------

-- https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    -- Barra y notificaciones: gpui-shell (~/.config/gpui-shell, binario en ~/.local/bin).
    -- Pantalla de carga: lo primero, tapa el arranque hasta que fondo y barra están.
    hl.exec_cmd("~/.local/bin/gpui-shell splash")
    hl.exec_cmd("~/.local/bin/gpui-shell")
    hl.exec_cmd("awww-daemon")
    -- Modo oscuro para apps GTK/libadwaita (Nautilus, Satty, etc.).
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")
    -- Elephant: motor del launcher de gpui-shell (apps, clipboard, calculadora, menús).
    hl.exec_cmd("elephant")
end)
