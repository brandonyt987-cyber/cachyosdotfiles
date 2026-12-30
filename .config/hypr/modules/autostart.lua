hl.on("hyprland.start", function()
	-- 1. Entorno
	-- (swaync va como servicio de systemd; necesita WAYLAND_DISPLAY exportado antes)
	hl.exec_cmd(
		"dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && systemctl --user start swaync"
	)

	-- 2. Motor de fondo (restaura solo el último fondo usado)
	hl.exec_cmd("awww-daemon")

	-- 3. Servicios de sistema
	hl.exec_cmd("waybar")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("nm-applet --indicator")
	hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
	hl.exec_cmd("~/.config/waybar/hide-on-focus.sh")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
