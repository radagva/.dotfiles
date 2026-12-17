-- smart-splits.nvim multiplexer backend for thermic.
-- Enabled with `multiplexer_integration = "thermic"` (see after/plugin/navigation.lua):
-- at the edge of nvim's splits, C-h/j/k/l move to the neighbouring thermic pane.

---@type SmartSplitsMultiplexer
local M = {} ---@diagnostic disable-line: missing-fields

M.type = "thermic" ---@diagnostic disable-line: assign-type-mismatch

local function bin()
	return vim.env.THERMIC_BIN or vim.env.RGVATERM_BIN or "thermic"
end

--- Runs `thermic focus [dir]` for this pane; returns the focused pane id and zoom state.
---@param dir string|nil
---@return string|nil, boolean
local function focus(dir)
	local cmd = { bin(), "focus" }
	if dir then
		table.insert(cmd, dir)
	end
	local res = vim.system(cmd, { text = true }):wait()
	if res.code ~= 0 then
		return nil, false
	end
	local id, flag = vim.trim(res.stdout or ""):match("^(%d+)%s*(%a*)$")
	return id, flag == "zoomed"
end

function M.is_in_session()
	return (vim.env.THERMIC_PANE or vim.env.RGVATERM_PANE) ~= nil
end

function M.current_pane_id()
	local id = focus(nil)
	return id
end

function M.current_pane_is_zoomed()
	local _, zoomed = focus(nil)
	return zoomed
end

-- smart-splits detects edges itself by checking whether the focused pane changed.
function M.current_pane_at_edge()
	return false
end

function M.next_pane(direction)
	return focus(direction) ~= nil
end

-- Not supported by thermic's CLI (yet): nvim falls back to its own behaviour.
function M.resize_pane()
	return false
end

function M.split_pane()
	return false
end

function M.update_mux_layout_details() end

return M
