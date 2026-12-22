local M = {}

M.workspace = "chatgpt"
M.class = "chatgpt"

function M.start()
	hl.exec_cmd("chatgpt --ozone-platform=wayland")
end

function M.toggle()
	local current = hl.get_active_window()

	if current and current.class == M.class then
		hl.dispatch(hl.dsp.focus({
			last = true,
		}))
		return
	end

	hl.dispatch(hl.dsp.focus({
		workspace = "name:" .. M.workspace,
	}))

	local windows = hl.get_workspace_windows("name:" .. M.workspace)

	if #windows == 0 then
		M.start()
	end
end

return M
