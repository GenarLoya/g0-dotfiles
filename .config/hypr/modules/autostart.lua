--------------------------------
---- AUTOSTART ------
--------------------------------

-- https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    -- gpui-shell es el servicio de la shell (~/.config/gpui-shell/src/service.rs): levanta
    -- y vigila el splash, elephant (launcher) y la barra (que también dibuja el fondo),
    -- y pone el modo oscuro de GTK.
    hl.exec_cmd("~/.local/bin/gpui-shell")
end)
