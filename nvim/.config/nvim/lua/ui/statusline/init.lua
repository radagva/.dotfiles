-- Composes the statusline: which components appear, and on which side.
-- Colors live in `theme`, separator shapes in `render`.

local theme = require("ui.statusline.theme")
local render = require("ui.statusline.render")
local mode_mod = require("ui.statusline.mode")
local git_mod = require("ui.statusline.git")
local diag_mod = require("ui.statusline.diagnostics")
local dap_mod = require("ui.statusline.dap")
local ip_mod = require("ui.statusline.ipaddress")

Statusline = {}

local function push(segs, style, content)
	if content ~= "" then
		local seg = { style = style, content = content }
		table.insert(segs, seg)
		return seg
	end
end

-- Cells a rendered chunk occupies on the bar: evaluating it the way the draw
-- would expands its items (`%l:%c`) and drops its highlight codes, so what is
-- left is exactly the text that gets printed. `maxwidth = 0` because the
-- default would clamp the result at `columns`, which is the number we are
-- trying to compare against.
local function measure(chunk)
	return vim.api.nvim_eval_statusline(chunk, { maxwidth = 0 }).width
end

-- Drop characters off the head of `text` until it fits in `budget` cells,
-- keeping the tail and marking the cut with an ellipsis.
local function truncate_head(text, budget)
	if vim.fn.strdisplaywidth(text) <= budget then
		return text
	end
	local mark = "…"
	local target = budget - vim.fn.strdisplaywidth(mark)
	if target < 1 then
		return budget >= 1 and mark or ""
	end
	while vim.fn.strdisplaywidth(text) > target do
		text = vim.fn.strcharpart(text, 1)
	end
	return mark .. text
end

function Statusline.activate()
	local left, right = {}, {}

	push(left, theme.mode(vim.api.nvim_get_mode().mode), mode_mod())
	push(left, theme.segment("git"), git_mod())
	local path = vim.fn.expand("%")
	local path_seg = push(left, theme.segment("filepath"), path)
	push(left, theme.segment("diag"), diag_mod())

	push(right, theme.segment("flutterapp"), "%l:%c")
	push(right, theme.segment("dap"), dap_mod())
	-- push(right, theme.segment("lsp"), lsp_mod())
	-- push(right, theme.segment("lc"), ip_mod())

	local head, tail = render.left(left, true), render.right(right, true)

	-- The `%=` gap only has slack to give: once the two chains are wider than
	-- the bar, the right side is shoved off screen. Cut the path's head to make
	-- room (`laststatus = 3`, so the bar spans all of `columns`).
	local excess = measure(head) + measure(tail) - vim.o.columns
	if path_seg and excess > 0 then
		local budget = vim.fn.strdisplaywidth(path) - excess
		path_seg.content = budget > 0 and truncate_head(path, budget) or ""
		if path_seg.content == "" then
			-- Not even an empty block fits; drop it entirely.
			for i, seg in ipairs(left) do
				if seg == path_seg then
					table.remove(left, i)
					break
				end
			end
		end
	end

	return render.left(left, true) .. render.gap() .. tail
end

function Statusline.deactivate()
	return ""
end

local group = vim.api.nvim_create_augroup("Statusline", { clear = true })

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
	group = group,
	desc = "Activate statusline on focus",
	callback = function()
		vim.opt_local.statusline = "%!v:lua.Statusline.activate()"
	end,
})

vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
	group = group,
	desc = "Deactivate statusline when unfocused",
	callback = function()
		vim.opt_local.statusline = "%!v:lua.Statusline.deactivate()"
	end,
})
