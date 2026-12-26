local snacks = require "snacks"

local hydra = [[
	   ⣴⣶⣤⡤⠦⣤⣀⣤⠆     ⣈⣭⣿⣶⣿⣦⣼⣆          
	    ⠉⠻⢿⣿⠿⣿⣿⣶⣦⠤⠄⡠⢾⣿⣿⡿⠋⠉⠉⠻⣿⣿⡛⣦       
	          ⠈⢿⣿⣟⠦ ⣾⣿⣿⣷    ⠻⠿⢿⣿⣧⣄     
	           ⣸⣿⣿⢧ ⢻⠻⣿⣿⣷⣄⣀⠄⠢⣀⡀⠈⠙⠿⠄    
	          ⢠⣿⣿⣿⠈    ⣻⣿⣿⣿⣿⣿⣿⣿⣛⣳⣤⣀⣀   
	   ⢠⣧⣶⣥⡤⢄ ⣸⣿⣿⠘  ⢀⣴⣿⣿⡿⠛⣿⣿⣧⠈⢿⠿⠟⠛⠻⠿⠄  
	  ⣰⣿⣿⠛⠻⣿⣿⡦⢹⣿⣷   ⢊⣿⣿⡏  ⢸⣿⣿⡇ ⢀⣠⣄⣾⠄   
	 ⣠⣿⠿⠛ ⢀⣿⣿⣷⠘⢿⣿⣦⡀ ⢸⢿⣿⣿⣄ ⣸⣿⣿⡇⣪⣿⡿⠿⣿⣷⡄  
	 ⠙⠃   ⣼⣿⡟  ⠈⠻⣿⣿⣦⣌⡇⠻⣿⣿⣷⣿⣿⣿ ⣿⣿⡇ ⠛⠻⢷⣄ 
	      ⢻⣿⣿⣄   ⠈⠻⣿⣿⣿⣷⣿⣿⣿⣿⣿⡟ ⠫⢿⣿⡆     
	       ⠻⣿⣿⣿⣿⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⡟⢀⣀⣤⣾⡿⠃     
]]

local function packStats()
	local plugins = vim.pack.get()
	local active = #vim.tbl_filter(function(p)
		return p.active
	end, plugins)
	return {
		count = #plugins,
		loaded = active,
		startuptime = math.floor((vim.uv.hrtime() - vim.g.start_time) / 1e4 + 0.5) / 100,
	}
end

snacks.setup {
	dashboard = {
		enabled = true,
		preset = {
			header = hydra,
			keys = {
				{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
				{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
				{ icon = "󰒲 ", key = "L", desc = "Update Plugins", action = ":lua vim.pack.update()" },
				{ icon = " ", key = "c", desc = "Check Health", action = ":checkhealth" },
				{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
			},
		},
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
			{
				pane = 2,
				icon = " ",
				desc = "Browse Repo",
				padding = 1,
				key = "b",
				action = function()
					snacks.gitbrowse()
				end,
				enabled = function()
					return vim.fs.root(0, ".git") ~= nil
				end,
			},
			{ pane = 2, icon = "󱋡 ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
			{
				pane = 2,
				icon = " ",
				title = "Git Status",
				section = "terminal",
				enabled = function()
					return vim.fs.root(0, ".git") ~= nil
				end,
				cmd = "git status --short --branch --renames",
				height = 5,
				padding = 1,
				ttl = 5 * 60,
				indent = 3,
			},
			function()
				local stats = packStats()
				local version = tostring(vim.version())
				return {
					align = "center",
					text = {
						{ "  ", hl = "footer" },
						{ version, hl = "nontext" },
						{ "     ", hl = "footer" },
						{ stats.loaded .. "/" .. stats.count, hl = "nontext" },
						{ "   󰛕 ", hl = "footer" },
						{ stats.startuptime .. " ms", hl = "nontext" },
						{ "     ", hl = "footer" },
						{ os.date "%d.%m.%Y", hl = "nontext" },
					},
					padding = 1,
				}
			end,
			function()
				local hour = tonumber(vim.fn.strftime "%H")
				local periods = { "evening", "morning", "afternoon", "evening" }
				local part_id = (math.floor((hour + 6) / 8) % 4) + 1
				local username = os.getenv "USER" or os.getenv "USERNAME" or "user"

				return {
					align = "center",
					text = {
						string.format("Good %s, %s", periods[part_id], username),
						hl = "NonText",
					},
				}
			end,
		},
	},
	picker = {
		enabled = true,
		ui_select = true,
		sources = {
			files = { hidden = true },
			grep = { hidden = true },
			smart = { filter = { cwd = true } },
		},
		layout = {
			reverse = true,
			layout = {
				box = "horizontal",
				backdrop = false,
				width = 0.8,
				height = 0.9,
				border = "none",
				{
					box = "vertical",
					border = "none",
					title = "",
					{ win = "list", border = { "╭", "─", "╮", "│", "┤", "─", "├", "│" } },
					{ win = "input", border = { "", "", "", "│", "╯", "─", "╰", "│" }, height = 1 },
				},
				{
					win = "preview",
					title = "{preview:Preview}",
					border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
					width = 0.48,
				},
			},
		},
	},
	bigfile = { enabled = true },
	input = { enabled = true },
	indent = { enabled = true },
	git = { enabled = true },
	notifier = { enabled = true },
	quickfile = { enabled = true },
	scroll = { enabled = true },
	scope = { enabled = true },
	statuscolumn = { enabled = true },
	terminal = { enabled = true },
}

-- Keymaps
local map = vim.keymap.set

-- # Terminal
map({ "n", "t" }, "\\", function()
	local ft = vim.bo.filetype
	local count = vim.v.count
	if ft == "snacks_terminal" and count == 0 then
		vim.cmd "close"
	else
		snacks.terminal.toggle(nil, { count = count })
	end
	-- Reset count
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<esc>", true, false, true), "nx", false)
end, { desc = "Toggle terminal" })

-- # Git
map("n", "<leader>g", "", { desc = "Git" })
map("n", "<leader>go", function()
	snacks.gitbrowse.open()
end, { desc = "Browse repo" })
map("n", "<leader>gb", function()
	snacks.git.blame_line()
end, { desc = "Blame line" })

-- # Buffer
map("n", "qe", function()
	vim.cmd "wa"
	snacks.bufdelete.other()
end, { desc = "Close other buffers" })

-- # Picker
local pickers = {
	{ "ff", "smart", "Find Files" },
	{ "fw", "grep", "Grep" },
	{ "fu", "buffers", "Buffers" },
	{ "fs", "git_status", "Git Status" },
	{ "fl", "git_log_file", "Git Log File" },
	{ "fb", "git_branches", "Git Branches" },
	{ "fi", "git_diff", "Git Diff" },
	{ "fo", "grep_buffers", "Grep Open Buffers" },
	{ "fh", "help", "Help Pages" },
	{ "fn", "notifications", "Notifications" },
	{ "fr", "recent", "Recent Files" },
	{ "fp", "projects", "Projects" },
}
for _, p in ipairs(pickers) do
	map("n", "<leader>" .. p[1], function()
		Snacks.picker[p[2]]()
	end, { desc = p[3] })
end
