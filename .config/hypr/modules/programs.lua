-- ~/.config/hypr/modules/programs.lua
-- MY PROGRAMS

local M = {
	terminal = "kitty",
	fileManager = "dolphin",
	menu = "rofi -show drun",
}

-- Si quieres acceder a ellas como globales en otros módulos (ej. _G.programs.terminal):
_G.programs = M

return M
