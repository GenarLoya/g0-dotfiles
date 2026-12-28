-- Al iniciar sesión: las ventanas aparecen desvaneciéndose, sin el popin.
-- (El fundido de las ventanas al bloquear y desbloquear lo hace ahora gpui-shell con
-- un velo del fondo de pantalla, igual en Hyprland y niri: src/lock.rs.)

local START_MS = 6000
hl.on("hyprland.start", function()
    hl.animation({ leaf = "windowsIn", enabled = false })
    hl.timer(function()
        hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
    end, { timeout = START_MS, type = "oneshot" })
end)
