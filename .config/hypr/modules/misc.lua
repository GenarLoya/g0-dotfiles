----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
        -- Si una ventana pide atención (p. ej. el navegador al abrir un enlace),
        -- enfocarla y saltar a su workspace.
        focus_on_activate       = true,
        -- Si el bloqueo (gpui-shell lock) muere, permitir que otro lo sustituya y lo
        -- levante (recuperación desde otra TTY) en vez de quedarse bloqueado para siempre.
        allow_session_lock_restore = true,
    },
})

-- Ventanas que solo se marcan como urgentes (sin pedir activación): saltar a su
-- workspace y enfocarlas igualmente.
hl.on("window.urgent", function(w)
    if not w or w.active or not w.address then
        return
    end
    hl.dispatch(hl.dsp.focus({ window = "address:" .. w.address }))
end)
