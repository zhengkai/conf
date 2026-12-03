local saveDir = os.getenv("HOME") .. "/Pictures"

hl.config({
	ecosystem = {
		enforce_permissions = true,
	},
})

hl.permission({
	binary = "/run/current-system/sw/bin/grim",
	type = "screencopy",
	mode = "allow",
})

-- Satty

hl.window_rule({
	match = {
		class = "satty",
	},
	float = true,
})

hl.window_rule({
	match = {
		class = "^satty$",
	},
	maximize = false,
})

hl.window_rule({
	match = {
		class = "com.gabm.satty",
	},
	float = true,
	fullscreen = true,
})

-- Screenshot

local function focusedMonitor()
	local monitor = hl.get_active_monitor()

	if not monitor then
		return
	end

	local geometry = string.format(
		"%d,%d %dx%d",
		monitor.x,
		monitor.y,
		math.floor(monitor.width / monitor.scale),
		math.floor(monitor.height / monitor.scale)
	)

	local filename = string.format(
		"%s/fullscreen-%s.png",
		saveDir,
		os.date("%Y%m%d-%H%M%S")
	)

	hl.exec_cmd(string.format(
		"grim -g '%s' '%s'",
		geometry,
		filename
	))
end

local function withCrop()
	local monitor = hl.get_active_monitor()

	if not monitor then
		return
	end

	local geometry = string.format(
		"%d,%d %dx%d",
		monitor.x,
		monitor.y,
		math.floor(monitor.width / monitor.scale),
		math.floor(monitor.height / monitor.scale)
	)

	hl.exec_cmd(string.format(
		"grim -g '%s' -t ppm - | satty --filename -",
		geometry
	))
end

hl.bind("ALT + PRINT", focusedMonitor)
hl.bind("PRINT", withCrop)
