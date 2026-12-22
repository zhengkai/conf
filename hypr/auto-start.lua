local wezterm = require("./script/wezterm")
local chatgpt = require("./script/chatgpt")
local chrome = require("./script/chrome")

hl.on("hyprland.start", function()
	hl.exec_cmd("fcitx5 -d")
	hl.exec_cmd("waybar")
	hl.exec_cmd("elephant")
	hl.exec_cmd("hypridle")

	hl.exec_cmd("systemctl --user start polkit-gnome-authentication-agent-1")

	-- Clipboard history
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")

	chatgpt.start()

	wezterm.start()
	chrome.start_default()
	-- hl.exec_cmd("~/conf/hypr/script/kvm-win11.sh")
	-- hl.exec_cmd("~/conf/hypr/script/start-qq.sh")
	-- hl.exec_cmd("~/conf/hypr/script/init-chrome-default.sh")
	hl.exec_cmd("~/conf/hypr/script/monitor-focus-notify.sh")
	-- hl.exec_cmd("~/conf/hypr/script/chrome-pad.sh")

	hl.exec_cmd("~/conf/script/archive.sh")
	hl.exec_cmd("pgadmin4")

	-- D-Bus environment
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY")

	hl.dispatch(hl.dsp.focus({
		workspace = "name:wezterm",
	}))
end)
