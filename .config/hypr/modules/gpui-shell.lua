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

-- Velo del bloqueo (gpui-shell lock): su fundido lo anima gpui-shell; sin animación de
-- capa ni blur (el blur taparía las ventanas de debajo).
hl.layer_rule({
    match = { namespace = "gpui-veil" },
    name = "gpui-veil-no-anim",
    no_anim = true,
})

-- Pantalla de carga (gpui-shell splash): igual, sin animación de capa.
hl.layer_rule({
    match = { namespace = "gpui-splash" },
    name = "gpui-splash-no-anim",
    no_anim = true,
})

-- Editor de capturas (gpui-shell screenshot): muestra la pantalla congelada; un fundido de
-- capa la haría parpadear.
hl.layer_rule({
    match = { namespace = "gpui-screenshot" },
    name = "gpui-screenshot-no-anim",
    no_anim = true,
})
