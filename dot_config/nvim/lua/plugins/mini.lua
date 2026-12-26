local clue = require "mini.clue"

require("mini.align").setup {}
require("mini.ai").setup {}
require("mini.bracketed").setup {}
clue.setup {
	triggers = {
		-- Leader triggers
		{ mode = { "n", "x" }, keys = "<Leader>" },

		-- `[` and `]` keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },

		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },

		-- `g` key
		{ mode = { "n", "x" }, keys = "g" },

		-- Marks
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },

		-- Registers
		{ mode = { "n", "x" }, keys = "\"" },
		{ mode = { "i", "c" }, keys = "<C-r>" },

		-- Window commands
		{ mode = "n", keys = "<C-w>" },

		-- `z` key
		{ mode = { "n", "x" }, keys = "z" },
	},

	window = {
		delay = 600,
	},

	clues = {
		clue.gen_clues.square_brackets(),
		clue.gen_clues.builtin_completion(),
		clue.gen_clues.g(),
		clue.gen_clues.marks(),
		clue.gen_clues.registers(),
		clue.gen_clues.windows(),
		clue.gen_clues.z(),

		{ mode = "n", keys = "<Leader>f", desc = "+Picker" },
		{ mode = "n", keys = "<Leader>g", desc = "+Git" },
		{ mode = "n", keys = "<Leader>r", desc = "+Replace" },
		{ mode = "n", keys = "<Leader>t", desc = "+Text case" },
		{ mode = "x", keys = "<Leader>s", desc = "+Sort" },
	},
}
require("mini.comment").setup {
	options = {
		ignore_blank_line = true,
		pad_comment_parts = true,
	},
	-- `x` toggles the line directly, so the operator form is unused
	mappings = {
		comment = "",
		comment_line = "x",
		comment_visual = "x",
		textobject = "x",
	},
}
require("mini.diff").setup {}
require("mini.icons").setup {}
require("mini.move").setup {
	mappings = {
		left = "<M-left>",
		right = "<M-right>",
		down = "<M-down>",
		up = "<M-up>",

		line_left = "<M-left>",
		line_right = "<M-right>",
		line_down = "<M-down>",
		line_up = "<M-up>",
	},
}
require("mini.surround").setup {}
MiniIcons.mock_nvim_web_devicons()

vim.keymap.set("n", "<leader>gd", function()
	MiniDiff.toggle_overlay(0)
end, { desc = "Toggle diff overlay" })
