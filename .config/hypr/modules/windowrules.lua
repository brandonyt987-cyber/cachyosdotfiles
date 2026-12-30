-- ~/.config/hypr/modules/windowrules.lua

-- Suprimir maximize de todas las apps
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix drag XWayland
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Hyprland-run
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

-- DASH — Float + WS1
hl.window_rule({
	name = "dash-general",
	match = { class = "^(dash-.*)$" },
	workspace = 1,
	float = true,
	rounding = 0,
})

hl.window_rule({
	name = "dash-btop-pos",
	match = { class = "^(dash-btop)$" },
	move = "10 52",
	size = "635 400",
})

hl.window_rule({
	name = "dash-matrix-pos",
	match = { class = "^(dash-matrix)$" },
	move = "650 58",
	size = "625 438",
})

hl.window_rule({
	name = "dash-clock-pos",
	match = { class = "^(dash-clock)$" },
	move = "9 436",
	size = "313 361",
})

hl.window_rule({
	name = "dash-cava-pos",
	match = { class = "^(dash-cava)$" },
	move = "330 439",
	size = "311 352",
})

hl.window_rule({
	name = "dash-bonsai-pos",
	match = { class = "^(dash-bonsai)$" },
	move = "652 504",
	size = "627 310",
})

-- Flotantes centrados
hl.window_rule({
	name = "btop-flotante",
	match = { class = "kitty-btop" },
	float = true,
	size = "900 600",
	center = true,
})

hl.window_rule({
	name = "audio-panel",
	match = { class = "kitty-audio" },
	float = true,
	size = "440 180",
	move = "monitor_w-448 46",
	rounding = 20,
	opacity = "1 override 1 override",
})

hl.window_rule({
	name = "nmtui-flotante",
	match = { class = "kitty-nmtui" },
	float = true,
	size = "650 400",
	center = true,
})

hl.window_rule({
	name = "notas-flotante",
	match = { class = "kitty-notas" },
	float = true,
	size = "750 500",
	center = true,
})

hl.window_rule({
	name = "bluetui-flotante",
	match = { class = "kitty-bt" },
	float = true,
	size = "750 450",
	center = true,
})
