local M = {}

local vmName = "feishu"
local workspace = "name:win11"
local virsh = "virsh -c qemu:///system"
local locked = false

local unlockTimer

unlockTimer = hl.timer(function()
	locked = false
	unlockTimer:set_enabled(false)
end, {
	timeout = 3000,
	type = "repeat",
})

unlockTimer:set_enabled(false)

local function notify(text)
	hl.notification.create({
		text = text,
		timeout = 1000,
		icon = "info",
	})
end

local function isRunning()
	local pipe = io.popen(
		"virsh -c qemu:///system list --state-running --name"
	)

	if not pipe then
		return nil
	end

	for line in pipe:lines() do
		if line == vmName then
			pipe:close()
			return true
		end
	end

	if not pipe:close() then
		return nil
	end

	return false
end

local function openConsole()
	hl.exec_cmd(
		"virt-viewer --wait --connect qemu:///system --full-screen --domain-name " .. vmName
	)
end

function M.start()
	hl.dispatch(hl.dsp.focus({
		workspace = workspace,
	}))

	if locked then
		return
	end

	locked = true
	unlockTimer:set_enabled(true)

	local running = isRunning()

	if running == nil then
		notify("Failed to query " .. vmName)
		return
	end

	if not running then
		notify("Starting " .. vmName)
		hl.exec_cmd("sudo -n " .. virsh .. " start " .. vmName)
	end

	if #hl.get_workspace_windows(workspace) == 0 then
		openConsole()
	end
end

return M
