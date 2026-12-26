-- Buffers on the right, tab pages on the far right when there is more than one
local M = {}

local SEP = ""

local function set_highlights()
	local c = require("catppuccin.palettes").get_palette()
	local hl = function(name, spec)
		vim.api.nvim_set_hl(0, name, spec)
	end
	hl("TabLineFill", { bg = c.base })
	hl("TabBufActive", { fg = c.text, bg = c.surface0, bold = true })
	hl("TabBufSeparator", { fg = c.surface1, bg = c.base })
	hl("TabBufInactive", { fg = c.overlay1, bg = c.base })
	hl("TabBufModified", { fg = c.peach, bg = c.base })
	hl("TabBufModifiedActive", { fg = c.peach, bg = c.surface0 })
	hl("TabPageActive", { fg = c.base, bg = c.mauve, bold = true })
	hl("TabPageInactive", { fg = c.overlay1, bg = c.base })
	M.icon_groups = {}
end

-- MiniIcons groups only set fg, so derive one per pill background
local function icon_group(group, active)
	local name = "TabIcon" .. group .. (active and "Active" or "")
	if not M.icon_groups[name] then
		local fg = vim.api.nvim_get_hl(0, { name = group, link = false }).fg
		local bg = vim.api.nvim_get_hl(0, { name = active and "TabBufActive" or "TabBufInactive" }).bg
		vim.api.nvim_set_hl(0, name, { fg = fg, bg = bg })
		M.icon_groups[name] = true
	end
	return name
end

local function listed_buffers()
	return vim.tbl_filter(function(b)
		return vim.bo[b].buflisted
	end, vim.api.nvim_list_bufs())
end

-- File name without extension, prefixed with the parent dir when two buffers share it
local function buffer_names(bufs)
	local names, count = {}, {}
	for _, b in ipairs(bufs) do
		local path = vim.api.nvim_buf_get_name(b)
		names[b] = path == "" and "[No Name]" or vim.fn.fnamemodify(path, ":t:r")
		count[names[b]] = (count[names[b]] or 0) + 1
	end
	for _, b in ipairs(bufs) do
		if count[names[b]] > 1 then
			names[b] = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(b), ":h:t") .. "/" .. names[b]
		end
	end
	return names
end

local function render_buffer(b, name, active)
	local path = vim.api.nvim_buf_get_name(b)
	local icon, group = MiniIcons.get("file", path ~= "" and path or "file")
	local base = active and "TabBufActive" or "TabBufInactive"
	local modified = ""
	if vim.bo[b].modified then
		modified = string.format(" %%#%s#●", active and "TabBufModifiedActive" or "TabBufModified")
	end

	local body = string.format(
		"%%#%s# %%#%s#%s %%#%s#%s%s%%#%s# ",
		base,
		icon_group(group, active),
		icon,
		base,
		name:gsub("%%", "%%%%"),
		modified,
		base
	)
	return string.format("%%%d@v:lua.TablineClick@%s%%T", b, body)
end

function M.render()
	local current = vim.api.nvim_get_current_buf()
	local bufs = listed_buffers()
	local names = buffer_names(bufs)

	local parts = { "%#TabLineFill#%=" }
	for i, b in ipairs(bufs) do
		if i > 1 then
			table.insert(parts, "%#TabBufSeparator#" .. SEP)
		end
		table.insert(parts, render_buffer(b, names[b], b == current))
	end

	local tabs = vim.api.nvim_list_tabpages()
	if #tabs > 1 then
		table.insert(parts, "%#TabLineFill#  ")
		local current_tab = vim.api.nvim_get_current_tabpage()
		for i, tab in ipairs(tabs) do
			local group = tab == current_tab and "TabPageActive" or "TabPageInactive"
			table.insert(parts, string.format("%%%dT%%#%s# %d %%T", i, group, i))
		end
	end

	table.insert(parts, "%#TabLineFill# ")
	return table.concat(parts)
end

function _G.TablineClick(bufnr, _, button)
	if button == "m" then
		Snacks.bufdelete(bufnr)
	else
		vim.api.nvim_set_current_buf(bufnr)
	end
end

set_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("user_tabline", { clear = true }),
	callback = set_highlights,
})

vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.require'user.tabline'.render()"

return M
