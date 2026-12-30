-- ~/.config/hypr/modules/input.lua

hl.config({
	input = {
		kb_layout = "latam", -- Usa "latam" para Latinoamérica o "es" para España
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})
