local cmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

cmd("TextYankPost", {
	desc = "Highlight on yanked text",
	group = augroup("highlightyank", { clear = true }),
	callback = function()
		-- on_yank is deprecated in 0.13
		if vim.hl.hl_op then
			vim.hl.hl_op()
		else
			vim.hl.on_yank()
		end
	end,
})

-- 0.13 'autoread' uses file watchers, so this is only needed before that
if vim.fn.has "nvim-0.13" == 0 then
	cmd({ "FocusGained", "BufEnter" }, {
		desc = "Reload files changed outside nvim",
		group = augroup("auto_checktime", { clear = true }),
		command = "checktime",
	})
end

cmd("VimResized", {
	desc = "Resize splits if window got resized",
	group = augroup("resize_splits", { clear = true }),
	command = "tabdo wincmd =",
})

cmd("FileType", {
	desc = "Wrap and spell check text in text files",
	group = augroup("wrap_text", { clear = true }),
	pattern = { "gitcommit", "markdown", "text" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.spell = true
	end,
})

cmd("FileType", {
	desc = "Unlist quickfix buffers",
	group = augroup("unlist_quickfix", { clear = true }),
	pattern = "qf",
	callback = function()
		vim.opt_local.buflisted = false
	end,
})

cmd("BufEnter", {
	desc = "Disable continuation of comments",
	group = augroup("disable_continuation", { clear = true }),
	callback = function()
		vim.opt_local.formatoptions:remove { "c", "r", "o" }
	end,
})
