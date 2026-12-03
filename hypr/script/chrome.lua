local M = {}

local WORKSPACE = "chrome-default"

M.profileDefault = "Profile 1"
M.workspaceDefault = "chrome-default"

function M.start(workspace, name)
	hl.exec_cmd(
		string.format(
			'[workspace name:%s silent] google-chrome --profile-directory="%s"',
			workspace,
			name
		)
	)
end

function M.start_chrome_default()
	M.start(M.workspaceDefault, M.profileDefault)
end

function M.switch_chrome_default()
	local current = hl.get_active_workspace()

	if current.name == WORKSPACE then
		hl.dispatch(hl.dsp.focus({
			workspace = "previous",
		}))
		return
	end

	hl.dispatch(hl.dsp.focus({
		workspace = "name:" .. WORKSPACE,
	}))

	local windows = hl.get_workspace_windows("name:" .. WORKSPACE)

	if #windows > 0 then
		return
	end

	start_chrome_default()
end

return M
