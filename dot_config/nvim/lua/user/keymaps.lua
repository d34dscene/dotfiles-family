local map = vim.keymap.set

-- Remap space as leader key
map("", "<Space>", "<Nop>")

-- Standard Operations
map("t", "qq", "<C-\\><C-n>", { desc = "Escape" })
map("n", "qw", "<cmd>wa | qa<cr>", { desc = "Save and quit" })

-- Search and replace
map("n", "<leader>rb", ":%s///g<Left><Left>", { desc = "Replace all in buffer" })
map("n", "<leader>rs", ":%s/\\<<C-r><C-w>\\>//gI<Left><Left><Left>", { desc = "Substitute word in buffer" })
map("n", "<leader>rn", function()
	local punct = "\\%" .. vim.fn.col "." .. "c\\%(\\k\\@!\\S\\)\\k*"
	local word = vim.fn.matchstr(vim.api.nvim_get_current_line(), punct)
	if word == "" then
		word = vim.fn.expand "<cword>"
	end
	if word == "" then
		return
	end
	vim.ui.input({ prompt = "Rename: ", default = word }, function(new)
		if not new or new == "" or new == word then
			return
		end
		local view = vim.fn.winsaveview()
		local left = vim.fn.match(word, "^\\k") == 0 and "\\<" or ""
		local right = vim.fn.match(word, "\\k$") >= 0 and "\\>" or ""
		local pattern = "\\V" .. left .. vim.fn.escape(word, "/\\") .. right
		vim.cmd(("keeppatterns %%s/%s/%s/gIe"):format(pattern, vim.fn.escape(new, "/\\&~")))
		vim.fn.winrestview(view)
	end)
end, { desc = "Rename word in buffer" })

map("n", "ss", "<cmd>w<cr>", { desc = "Save" })

-- Splits
map("n", "vv", "<C-w>v", { desc = "Vertical split" })

-- Smart buffer close/quit
map("n", "qq", function()
	if vim.bo.buftype ~= "" then
		vim.cmd "q"
		return
	end

	if vim.bo.modified then
		vim.cmd "w"
	end

	local real_windows = vim.tbl_filter(function(win)
		local buf = vim.api.nvim_win_get_buf(win)
		return vim.bo[buf].buftype == "" and vim.bo[buf].buflisted
	end, vim.api.nvim_list_wins())

	if #real_windows > 1 then
		vim.cmd "close"
	elseif #vim.fn.getbufinfo { buflisted = 1 } <= 1 then
		vim.cmd "q"
	else
		vim.cmd "bp|bd #"
	end
end, { desc = "Smart quit: save & close buffer or quit" })

-- Plugins
map("n", "<leader>u", vim.pack.update, { desc = "Update plugins" })
map("n", "<leader>U", "<cmd>Undotree<cr>", { desc = "Undotree" })

map("n", "<leader>rr", function()
	require("grug-far").open { transient = true }
end, { desc = "Grug: open" })
map("n", "<leader>rw", function()
	require("grug-far").open { transient = true, prefills = { search = vim.fn.expand "<cword>" } }
end, { desc = "Grug: replace word" })
map("x", "<leader>rv", function()
	require("grug-far").with_visual_selection { transient = true }
end, { desc = "Grug: replace selection" })

-- Jump between windows
map("n", "<Tab>", "<C-w>w", { desc = "Jump to next window" })
map("n", "<S-Tab>", "<C-w>W", { desc = "Jump to previous window" })
-- Jump between buffers
map("n", "<A-k>", "<cmd>bnext<cr>", { desc = "Jump to next buffer" })
map("n", "<A-j>", "<cmd>bprevious<cr>", { desc = "Jump to previous buffer" })

-- Extras
map("i", "<A-BS>", "<C-w>", { desc = "Delete word" })
map("n", "<leader>d", "mzyy`zP", { desc = "Duplicate line" })
map("n", "--", "O<Esc>j", { desc = "Newline above" })
map("n", "==", "o<Esc>k", { desc = "Newline below" })
map("n", "<leader>a", "ggVG", { desc = "Select all" })
map("n", "<leader>p", "^y$jA<Space><Esc>pkdd", { desc = "Append line to next line" })

-- Stay in indent mode when indenting
map("x", "<", "<gv")
map("x", ">", ">gv")

-- Sort lines
map("x", "<leader>sl", ":sort<cr>", { desc = "Sort lines" })
map("x", "<leader>sr", ":sort!<cr>", { desc = "Sort lines reverse" })
map("x", "<leader>su", ":sort u<cr>", { desc = "Sort unique lines" })

-- Join lines
map("x", "<leader>j", ":s/\\n/,/", { desc = "Join lines with comma" })

-- Visual
map("x", "p", "P", { desc = "Paste without yanking" })
map("x", "q", "<Esc>")
