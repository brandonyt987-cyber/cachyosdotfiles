-- ~/.config/hypr/modules/decoration.lua
-- LOOK AND FEEL

hl.config({
	general = {
		gaps_in = 2,
		gaps_out = 9,
		border_size = 0,
		layout = "dwindle",
		col = {
			active_border = { colors = { "rgb(4C51B4)", "rgb(1463CD)" }, angle = 45 },
			inactive_border = "rgb(050516)",
		},
	},

	decoration = {
		rounding = 2,
		active_opacity = 0.80,
		inactive_opacity = 0.75,
		blur = {
			enabled = true,
			size = 8,
			passes = 2,
			new_optimizations = true,
			xray = false,
			ignore_opacity = true,
		},
		shadow = {
			enabled = true,
			range = 10,
			render_power = 3,
			color = "rgba(0,0,0,0.6)",
		},
	},
})
