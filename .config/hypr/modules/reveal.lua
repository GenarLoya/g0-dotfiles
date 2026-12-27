-- Revelado: al bloquear, las ventanas se desvanecen; al desbloquear pasan de
-- transparentes a opacas. Sin cambiar de workspace: solo cambia la opacidad. Mientras
-- dura, el blur de detrás de las ventanas sigue su opacidad (blur.ignore_opacity = false;
-- si no, el recuadro de blur se quedaría a la vista con la ventana ya transparente).
--
-- La pantalla de bloqueo de gpui-shell lo usa vía `hyprctl eval`:
--   g0_conceal(ms)    al bloquear, antes de que entre el bloqueo
--   g0_unlocked(ms)   al desbloquear
-- Si el bloqueo se cae a medias y las ventanas quedan invisibles: `hyprctl reload`.

local OPACITY_KEYS = { "active_opacity", "inactive_opacity", "fullscreen_opacity" }
local saved = nil -- opacidades originales mientras las ventanas están escondidas
local ignore_opacity = nil -- decoration.blur.ignore_opacity original

local function num(key, default)
    local v = hl.get_config(key)
    return type(v) == "number" and v or default
end

-- fadeSwitch anima los cambios de opacidad; sin definir hereda de `fade` (animations.lua).
local function fade_switch(ms)
    if ms then
        hl.animation({ leaf = "fadeSwitch", enabled = true, speed = ms / 100, bezier = "almostLinear" })
    else
        hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 3.03, bezier = "quick" })
    end
end

local function set_opacity(o, ms)
    fade_switch(ms)
    local d = {}
    for _, k in ipairs(OPACITY_KEYS) do d[k] = o and o[k] or 0 end
    hl.config({ decoration = d })
    hl.timer(function() fade_switch(nil) end, { timeout = ms + 300, type = "oneshot" })
end

function g0_conceal(ms)
    if saved then return end
    saved = {}
    for _, k in ipairs(OPACITY_KEYS) do saved[k] = num("decoration." .. k, 1) end
    if ignore_opacity == nil then
        local v = hl.get_config("decoration.blur.ignore_opacity")
        ignore_opacity = v == true or v == 1 -- en Lua 0 también es verdadero
    end
    hl.config({ decoration = { blur = { ignore_opacity = false } } })
    set_opacity(nil, ms or 300)
end

function g0_unlocked(ms)
    if not saved then return end
    ms = ms or 550
    set_opacity(saved, ms)
    saved = nil
    hl.timer(function()
        if saved == nil and ignore_opacity ~= nil then
            hl.config({ decoration = { blur = { ignore_opacity = ignore_opacity } } })
            ignore_opacity = nil
        end
    end, { timeout = ms + 300, type = "oneshot" })
end

-- Al iniciar sesión: durante los primeros segundos las ventanas solo aparecen
-- desvaneciéndose (sin el popin); luego vuelve el de animations.lua.
local START_MS = 6000
hl.on("hyprland.start", function()
    hl.animation({ leaf = "windowsIn", enabled = false })
    hl.timer(function()
        hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
    end, { timeout = START_MS, type = "oneshot" })
end)
