local M = {}

local WORKSPACE = "wezterm"

function M.start()
	hl.exec_cmd('wezterm start --class wezterm-main --always-new-process -- ~/conf/script/tmux-tilda.sh')

	hl.timer(function()
		hl.exec_cmd('wezterm start --class wezterm-log --always-new-process -- ~/conf/bin/tmu')
	end, {
		timeout = 3000,
		type = "oneshot",
	})
end

function M.toggle()
	local current = hl.get_active_workspace()

	if current and current.name == WORKSPACE then
		hl.dispatch(hl.dsp.focus({
			last = true,
		}))
		return
	end

	hl.dispatch(hl.dsp.focus({
		workspace = "name:" .. WORKSPACE,
	}))

	local windows = hl.get_workspace_windows("name:" .. WORKSPACE)

	for _, window in ipairs(windows) do
		if window.class == 'wezterm-main' then
			return
		end
	end

	M.start()
end

return M
