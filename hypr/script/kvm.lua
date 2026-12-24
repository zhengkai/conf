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
	local pipe, err = io.popen(virsh .. " domstate " .. vmName)
	if not pipe then
		return nil
	end

	local state = pipe:read("*l")
	pipe:close()

	return state == "running"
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
		notify("failed to query " .. vmName)
		return
	end

	if #hl.get_workspace_windows(workspace) == 0 then
		local cmd = "virt-viewer --wait --connect qemu:///system --full-screen --domain-name " .. vmName
		if not running then
			cmd = virsh .. " start " .. vmName .. " && " .. cmd
		end
		notify("starting " .. vmName)
		hl.exec_cmd(cmd)
	end
end

return M
