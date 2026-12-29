--------------------------------
---- AUTOSTART ------
--------------------------------

-- https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    -- g0-shell es el servicio de la shell (~/.config/g0-shell/src/service.rs): levanta
    -- y vigila el splash, elephant (launcher) y la barra (que también dibuja el fondo),
    -- y pone el modo oscuro de GTK.
    hl.exec_cmd("~/.local/bin/g0-shell")
end)
