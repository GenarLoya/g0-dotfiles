-- g0-shell - layer rules
-- Blur detrás de la barra GPUI (~/.config/g0-shell). El fondo es semitransparente;
-- ignore_alpha evita difuminar las zonas vacías.

hl.layer_rule({
    match = { namespace = "g0-shell" },
    name = "g0-shell-blur",
    blur = true,
    blur_popups = true, -- tooltips, calendario y panel de control
    ignore_alpha = 0.2,
})

-- Launcher (gota líquida): blur como la barra y sus paneles. La rueda del menú de
-- apagado usa otra capa (g0-shell-wheel) y va sin blur.
hl.layer_rule({
    match = { namespace = "g0-shell-launcher" },
    name = "g0-shell-launcher-blur",
    blur = true,
    ignore_alpha = 0.2,
})

-- Velo del bloqueo (g0-shell lock): su fundido lo anima g0-shell; sin animación de
-- capa ni blur (el blur taparía las ventanas de debajo).
hl.layer_rule({
    match = { namespace = "gpui-veil" },
    name = "gpui-veil-no-anim",
    no_anim = true,
})

-- Pantalla de carga (g0-shell splash): igual, sin animación de capa.
hl.layer_rule({
    match = { namespace = "gpui-splash" },
    name = "gpui-splash-no-anim",
    no_anim = true,
})

-- Editor de capturas (g0-shell screenshot): muestra la pantalla congelada; un fundido de
-- capa la haría parpadear.
hl.layer_rule({
    match = { namespace = "gpui-screenshot" },
    name = "gpui-screenshot-no-anim",
    no_anim = true,
})
