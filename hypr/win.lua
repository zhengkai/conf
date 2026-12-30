local vars = require("./common")

for i = 1, 6 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = vars.m2,
	})
end

for i = 7, 9 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = vars.m1,
	})
end

hl.window_rule({ match = { class = "QQ" }, workspace = "name:qq" })
hl.window_rule({ match = { class = "wechat" }, workspace = "name:qq" })
hl.window_rule({
	match = { class = "QQ", title = "设置" },
	float = true,
})

hl.window_rule({
	match = { class = "QQ", title = "群聊的聊天记录" },
	float = true,
})

hl.window_rule({
	match = { class = "QQ", title = "图片查看器" },
	float = true,
})

hl.window_rule({
	match = { class = "QQ", title = "视频播放器" },
	float = true,
})

hl.window_rule({
	match = { class = "QQ", title = ".*的聊天记录$" },
	float = true,
})

hl.window_rule({
	match = { class = "wechat", title = "图片和视频" },
	float = true,
})

hl.window_rule({
	match = { class = "wechat", title = "Photos and Videos" },
	float = true,
})

-- Logseq
hl.window_rule({
	match = { class = "Logseq" },
	workspace = "name:logseq",
})

-- Bitwarden
hl.window_rule({
	match = { title = "Bitwarden" },
	float = true,
})

hl.window_rule({
	match = { title = "_crx_nngceckbapebfimnlniiiahkandclblb" },
	float = true,
})

-- Desktop portals
hl.window_rule({
	match = { class = "xdg-desktop-portal-gtk" },
	float = true,
})

-- virt-manager
hl.window_rule({
	match = {
		class = "%.virt-manager-wrapped",
		title = "win11 on QEMU/KVM",
	},
	workspace = "name:win11",
})
hl.window_rule({ match = { class = "virt-viewer" }, workspace = "name:win11" })

-- chatgpt
hl.window_rule({ match = { class = "chatgpt" }, workspace = "name:chatgpt" })
hl.workspace_rule({
	workspace = "name:chatgpt",
	monitor = vars.m2,
})

-- Ruin
hl.window_rule({
	match = { class = "ruin" },
	float = true,
	maximize = false,
	workspace = "name:ruin",
})

hl.window_rule({
	match = { class = "wezterm-main" },
	workspace = "name:wezterm",
})

hl.window_rule({
	match = { class = "wezterm-log" },
	workspace = "name:log",
})

-- Steam
hl.window_rule({
	match = { class = "steam" },
	workspace = "name:steam",
})

hl.window_rule({
	match = { title = "Steam Settings" },
	float = true,
})

hl.window_rule({
	match = { title = "Steam 设置" },
	float = true,
})

hl.window_rule({
	match = { title = "录像及截图" },
	float = true,
})

hl.window_rule({
	match = { title = "控制器布局" },
	float = true,
})

hl.window_rule({
	match = { class = "steam_app_1245620" },
	float = true,
	fullscreen = true,
})

hl.window_rule({
	name = "steam-games",
	match = { class = "^steam_app_.+" },
	workspace = "name:steam",
	fullscreen = true,
})

-- Media and file managers
hl.window_rule({
	match = { class = "vlc" },
	float = true,
})

hl.window_rule({
	match = { class = "mpv" },
	float = true,
})

hl.window_rule({
	match = { class = "org.gnome.FileRoller" },
	float = true,
})

hl.window_rule({
	match = { class = "org.gnome.Nautilus" },
	float = true,
})

hl.window_rule({
	match = { class = "nm-connection-editor" },
	float = true,
})

hl.window_rule({
	match = { class = "org.gnome.Loupe" },
	float = true,
})

-- Chrome DevTools
hl.window_rule({
	match = {
		title = "DevTools",
		class = "google-chrome",
	},
	workspace = "name:devtools",
})
