--################
--# MONITORS ###
--##############

local vars = require("./common")

hl.config({
	render = {
		cm_auto_hdr = 0,
	},
})

hl.monitor({
	output = vars.m1,
	mode = "3840x2160@60.00",
	position = "0x0",
	scale = 2,
	bitdepth = 10,
	cm = "srgb",
})

hl.monitor({
	output = vars.m2,
	mode = "3840x2160@120.00",
	position = "0x1080",
	scale = 2,
	bitdepth = 10,
	cm = "srgb",
})

--#################
--# MY PROGRAMS ###
--#################

local workspaces = {
	{ "qq",             vars.m2 },
	{ "chrome-default", vars.m2 },
	{ "chrome-pad",     vars.m2 },
	{ "chrome-office",  vars.m2 },
	{ "wezterm",        vars.m2 },
	{ "steam",          vars.m2 },

	{ "win11",          vars.m1 },
	{ "log",            vars.m1 },
	{ "devtools",       vars.m1 },
	{ "tmu",            vars.m1 },
	{ "ruin",           vars.m1 },

	{ "7",              vars.m1 },
	{ "8",              vars.m1 },
	{ "9",              vars.m1 },
}

for _, w in ipairs(workspaces) do
	hl.workspace_rule({
		workspace = "name:" .. w[1],
		monitor = w[2],
	})
end
