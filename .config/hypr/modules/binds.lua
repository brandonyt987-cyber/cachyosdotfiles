-- ~/.config/hypr/modules/binds.lua
-- KEYBINDINGS

local mainMod = "SUPER"
local terminal = "kitty"

local function run(cmd)
	return function()
		hl.exec_cmd(cmd)
	end
end

local function sh(cmd)
	return function()
		hl.exec_cmd("bash -c " .. string.format("%q", cmd))
	end
end

-- Aplicaciones y control básico
hl.bind(mainMod .. " + Q", run(terminal))
hl.bind(mainMod .. " + C", function()
	hl.dispatch(hl.dsp.window.close())
end)
hl.bind(mainMod .. " + E", run(terminal .. " -e yazi"))
hl.bind(mainMod .. " + SHIFT + V", function()
	hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
end)
hl.bind(mainMod .. " + J", function()
	hl.dispatch(hl.dsp.layout("togglesplit"))
end)
hl.bind(mainMod .. " + D", run("code"))
hl.bind(mainMod .. " + G", run("zen-browser"))
hl.bind(mainMod .. " + A", run(os.getenv("HOME") .. "/.local/bin/claude-desktop"))

-- Multimedia y herramientas
hl.bind(mainMod .. " + S", sh("command -v spotifast >/dev/null && exec spotifast || exec spotify"))
hl.bind(mainMod .. " + N", run("swaync-client -t -sw"))
hl.bind(mainMod .. " + SHIFT + N", run("swaync-client -cp"))
hl.bind(mainMod .. " + W", run("wasistlos"))
hl.bind(mainMod .. " + F", run(os.getenv("HOME") .. "/.config/hypr/scripts/wallpaper_selector.sh"))
hl.bind(mainMod .. " + F12", run(os.getenv("HOME") .. "/scripts/caffeine.sh"))

-- Screenshots
hl.bind("Print", sh("grimblast --notify copysave area ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png"))
hl.bind("SHIFT + Print", sh("grimblast --notify copysave screen ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png"))
hl.bind(
	mainMod .. " + Print",
	sh("grimblast --notify copysave active ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png")
)

-- Mover el foco (Super + Flechas)
hl.bind(mainMod .. " + left", function()
	hl.dispatch(hl.dsp.focus({ direction = "left" }))
end)
hl.bind(mainMod .. " + right", function()
	hl.dispatch(hl.dsp.focus({ direction = "right" }))
end)
hl.bind(mainMod .. " + up", function()
	hl.dispatch(hl.dsp.focus({ direction = "up" }))
end)
hl.bind(mainMod .. " + down", function()
	hl.dispatch(hl.dsp.focus({ direction = "down" }))
end)

-- Mover la ventana física (Super + Shift + Flechas)
hl.bind(mainMod .. " + SHIFT + left", function()
	hl.dispatch(hl.dsp.window.move({ direction = "left" }))
end)
hl.bind(mainMod .. " + SHIFT + right", function()
	hl.dispatch(hl.dsp.window.move({ direction = "right" }))
end)
hl.bind(mainMod .. " + SHIFT + up", function()
	hl.dispatch(hl.dsp.window.move({ direction = "up" }))
end)
hl.bind(mainMod .. " + SHIFT + down", function()
	hl.dispatch(hl.dsp.window.move({ direction = "down" }))
end)

-- Cambiar de workspace (1-10) y mover ventana activa (Super + Shift + 1-10)
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, function()
		hl.dispatch(hl.dsp.focus({ workspace = i }))
	end)
	hl.bind(mainMod .. " + SHIFT + " .. key, function()
		hl.dispatch(hl.dsp.window.move({ workspace = i }))
	end)
end

-- Scroll a través de workspaces
hl.bind(mainMod .. " + mouse_down", function()
	hl.dispatch(hl.dsp.focus({ workspace = "e+1" }))
end)
hl.bind(mainMod .. " + mouse_up", function()
	hl.dispatch(hl.dsp.focus({ workspace = "e-1" }))
end)

-- Lanzadores adicionales e historial de portapapeles
hl.bind("ALT + SPACE", run("rofi -show drun"))
hl.bind(mainMod .. " + V", run(os.getenv("HOME") .. "/.config/hypr/scripts/clipboard.sh"))

-- Hyprlock con portada de Spotify
hl.bind(mainMod .. " + K", sh("~/.config/hypr/get_cover.sh; hyprlock"))

-- Movimiento y redimensionamiento con mouse
hl.bind(mainMod .. " + mouse:272", function()
	hl.dispatch(hl.dsp.window.drag())
end, { mouse = true })
hl.bind(mainMod .. " + mouse:273", function()
	hl.dispatch(hl.dsp.window.resize())
end, { mouse = true })

-- Teclas multimedia de portátil (repetición continua y activas con pantalla bloqueada)
hl.bind(
	"XF86AudioRaiseVolume",
	run("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioLowerVolume", run("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", run("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", run("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", run("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", run("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Controles de música
hl.bind(mainMod .. " + comma", run("playerctl previous"), { locked = true })
hl.bind(mainMod .. " + period", run("playerctl next"), { locked = true })
hl.bind(mainMod .. " + SPACE", run("playerctl play-pause"), { locked = true })

-- Botones físicos de energía del equipo (si el portátil/PC los envía)
hl.bind("XF86PowerOff", run("systemctl poweroff"), { locked = true })
hl.bind("XF86Sleep", run("systemctl suspend"), { locked = true })

-- Atajos rápidos de apagado / menú de energía
hl.bind("SUPER + SHIFT + P", run("systemctl poweroff"))
hl.bind("SUPER + SHIFT + S", run("systemctl suspend"))

hl.bind("SUPER + L", function()
	hl.exec_cmd("pkill wlogout || wlogout -b 1 -c 0 -r 0 -L 1180 -R 20 -T 190 -B 190")
end)

-- Bloc de notas rápido con SUPER + B
hl.bind("SUPER + B", function()
	hl.exec_cmd("kitty --class kitty-notas -e nvim " .. os.getenv("HOME") .. "/notas.md")
end)
