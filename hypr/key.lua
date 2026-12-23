-- Main modifier
local vars = require("./common")
local window = hl.dsp.window
local focus = hl.dsp.focus

local wezterm = require("./script/wezterm")
hl.bind("XF86Launch6", wezterm.toggle, {
	locked = true,
	dont_inhibit = true,
})

function bindOptions(options)
	options = options or {}

	if options.dont_inhibit == nil then
		options.dont_inhibit = true
	end

	return options
end

function setKey(key, command, options)
	hl.bind(
		vars.mainMod .. " + " .. key,
		hl.dsp.exec_cmd(command),
		bindOptions(options)
	)
end

function setKeyRaw(key, command, options)
	hl.bind(
		key,
		hl.dsp.exec_cmd(command),
		bindOptions(options)
	)
end

function setAction(key, action, options)
	hl.bind(
		vars.mainMod .. " + " .. key,
		action,
		bindOptions(options)
	)
end

local chrome = require("./script/chrome")

setAction("0", chrome.switchDefault)
setAction("minus", chrome.switchPad)
setAction("equal", chrome.switchOffice)

local kvm = require("./script/kvm")
setAction("F7", kvm.start)

local chatgpt = require("./script/chatgpt")
setAction("G", chatgpt.toggle)

-- setKey("F7", "~/conf/hypr/script/start-kvm.sh")
-- setKey("Q", "~/conf/hypr/script/switch-qq.sh")
-- setKey("G", "~/conf/hypr/script/switch-steam.sh")
setKey("J", "~/conf/hypr/script/switch-logseq.sh")

setKey("F23", vars.menu)

-- Clipboard
setKey("H", "cliphist list | rofi -dmenu | cliphist decode | wl-copy")

-- Applications
setKey("T", vars.terminal)
setKey("R", vars.menu)

-- setKey("E", vars.fileManager)
setAction("E", function()
	local ws = hl.get_active_special_workspace()
		or hl.get_active_workspace()

	if not ws then return end

	for _, win in ipairs(hl.get_workspace_windows(ws)) do
		if win.class == "org.gnome.Nautilus" then
			hl.dispatch(hl.dsp.focus({ window = win }))
			return
		end
	end

	hl.dispatch(hl.dsp.exec_cmd(vars.fileManager))
end)

setAction("O", function()
	hl.exec_cmd("hyprctl reload")
	hl.notification.create({
		text = "hyprctl reload",
		timeout = 1000,
		icon = "info",
	})
end)

setAction("P", window.pseudo())

setAction("V", window.float())
setAction("C", window.close())
setAction("F", window.fullscreen({ mode = "maximized" }))
setAction("K", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

setKey("I", [[hyprctl notify -1 1000 0 "$(hyprctl activeworkspace -j | jq -r '[.name, .monitor] | join(" ")')"]])

-- Focus monitors
setAction("comma", focus({ monitor = "DP-2" }))
setAction("period", focus({ monitor = "HDMI-A-3" }))

-- Move focus
setAction("left", focus({ direction = "left" }))
setAction("right", focus({ direction = "right" }))
setAction("up", focus({ direction = "up" }))
setAction("down", focus({ direction = "down" }))

for i = 1, 9 do
	setAction(i, focus({ workspace = i }))
end
for i = 1, 9 do
	setAction("SHIFT + " .. i, window.move({
		workspace = i,
	}))
end

setAction("SHIFT + 0", window.move({ workspace = 10 }))

-- Named workspaces
setAction("D", focus({ workspace = "name:devtools" }))
setAction("SHIFT + D", window.move({ workspace = "name:devtools" }))

setAction("L", focus({ workspace = "name:log" }))
setAction("SHIFT + L", window.move({ workspace = "name:log" }))

-- Scroll through workspaces
setAction("mouse_down", focus({ workspace = "e+1" }))
setAction("mouse_up", focus({ workspace = "e-1" }))

-- Move / resize windows with mouse
setAction("mouse:272", window.drag(), { mouse = true })
setAction("mouse:273", window.resize(), { mouse = true })

-- Volume and brightness
setKeyRaw("XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", { locked = true, repeating = true })
setKeyRaw("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", { locked = true, repeating = true })
setKeyRaw("XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", { locked = true })
setKeyRaw("XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", { locked = true })
setKeyRaw("XF86MonBrightnessUp", "brightnessctl -e4 -n2 set 5%+", { locked = true, repeating = true })
setKeyRaw("XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-", { locked = true, repeating = true })

setKeyRaw("XF86AudioNext", "playerctl next", { locked = true })
setKeyRaw("XF86AudioPause", "playerctl play-pause", { locked = true })
setKeyRaw("XF86AudioPlay", "playerctl play-pause", { locked = true })
setKeyRaw("XF86AudioPrev", "playerctl previous", { locked = true })
