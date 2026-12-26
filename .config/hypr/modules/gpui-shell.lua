-- gpui-shell - layer rules
-- Blur detrás de la barra GPUI (~/.config/gpui-shell). El fondo es semitransparente;
-- ignore_alpha evita difuminar las zonas vacías.

hl.layer_rule({
    match = { namespace = "gpui-shell" },
    name = "gpui-shell-blur",
    blur = true,
    blur_popups = true, -- tooltips, calendario y panel de control
    ignore_alpha = 0.2,
})

-- Launcher (gota líquida): blur como la barra y sus paneles. La rueda del menú de
-- apagado usa otra capa (gpui-shell-wheel) y va sin blur.
hl.layer_rule({
    match = { namespace = "gpui-shell-launcher" },
    name = "gpui-shell-launcher-blur",
    blur = true,
    ignore_alpha = 0.2,
})
