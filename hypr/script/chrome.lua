local M = {}

local WORKSPACE = "chrome-default"

M.profileDefault = "Profile 1"
M.workspaceDefault = "chrome-default"

M.profiles = {
	default = {
		profile = "Profile 1",
		workspace = "chrome-default",
	},
	pad = {
		profile = "Profile 2",
		workspace = "chrome-pad",
	},
	office = {
		profile = "Profile 5",
		workspace = "chrome-office",
	},
}

function M.start(config)
	local workspace = config.workspace or M.profiles["default"].workspace
	local name = config.profile or M.profiles["default"].profile
	hl.exec_cmd(
		string.format(
			'[workspace name:%s silent] google-chrome --profile-directory="%s"',
			workspace,
			name
		)
	)
end

function M.start_default()
	M.start(M.profiles["default"])
end

function M.switch(config)
	local workspace = config.workspace or M.profiles["default"].workspace

	local current = hl.get_active_workspace()

	if current == nil then
		return
	end

	if current.name == workspace then
		hl.dispatch(hl.dsp.focus({
			workspace = "previous",
		}))
		return
	end

	hl.dispatch(hl.dsp.focus({
		workspace = "name:" .. workspace,
	}))

	local windows = hl.get_workspace_windows("name:" .. workspace)

	if #windows > 0 then
		return
	end

	M.start(config)
end

function M.switchDefault()
	M.switch(M.profiles["default"])
end

function M.switchPad()
	M.switch(M.profiles["pad"])
end

function M.switchOffice()
	M.switch(M.profiles["office"])
end

return M
