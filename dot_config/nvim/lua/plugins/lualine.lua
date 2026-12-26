local c = require("catppuccin.palettes").get_palette()

local function recording()
	local reg = vim.fn.reg_recording()
	return reg ~= "" and "REC @" .. reg or ""
end

local function selection()
	local mode = vim.fn.mode()
	if mode == "v" or mode == "V" or mode == "\22" then
		local count = math.abs(vim.fn.line "." - vim.fn.line "v") + 1
		return string.format("󰦨 %d lines (%d words)", count, vim.fn.wordcount().visual_words)
	end
	return ""
end

local function file_size()
	local size = vim.fn.getfsize(vim.fn.expand "%:p")
	if size <= 0 then
		return ""
	elseif size < 1024 then
		return string.format("%dB", size)
	elseif size < 1024 * 1024 then
		return string.format("%.1fKB", size / 1024)
	end
	return string.format("%.1fMB", size / (1024 * 1024))
end

local function diff_source()
	local s = vim.b.minidiff_summary
	return s and { added = s.add, modified = s.change, removed = s.delete }
end

require("lualine").setup {
	options = {
		component_separators = "",
		section_separators = { left = "", right = "" },
		globalstatus = true,
		refresh = { statusline = 300 },
	},
	sections = {
		lualine_a = {
			{ "mode" },
		},
		lualine_b = {
			{
				"filename",
				path = 1,
				symbols = { modified = "●", readonly = "", unnamed = "[No Name]", newfile = "[New]" },
			},
			{ "branch", icon = "" },
			{ "diff", source = diff_source },
		},
		lualine_c = { "fileformat", "diff" },
		lualine_x = {
			{ recording, color = { fg = c.red, gui = "bold" } },
			{ "searchcount", maxcount = 999 },
			selection,
		},
		lualine_y = {
			"filetype",
			{
				"encoding",
				cond = function()
					return vim.bo.fileencoding ~= "" and vim.bo.fileencoding ~= "utf-8"
				end,
			},
			{
				"fileformat",
				cond = function()
					return vim.bo.fileformat ~= "unix"
				end,
			},
			{ file_size, icon = "󰋊" },
			{ "%l:%c", icon = "" },
		},
		lualine_z = {},
	},
	inactive_sections = {
		lualine_a = { "filename" },
		lualine_b = {},
		lualine_c = {},
		lualine_x = {},
		lualine_y = {},
		lualine_z = {},
	},
	extensions = { "neo-tree" },
}
