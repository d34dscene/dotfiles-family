local function gh(repo)
	return "https://github.com/" .. repo
end

vim.pack.add {
	-- Base
	gh "nvim-lua/plenary.nvim",
	gh "MunifTanjim/nui.nvim",
	{ src = gh "nvim-neo-tree/neo-tree.nvim", version = "v3.x" },
	gh "folke/snacks.nvim",
	gh "nvim-mini/mini.nvim",

	-- Design
	{ src = gh "catppuccin/nvim", name = "catppuccin" },
	gh "nvim-lualine/lualine.nvim",

	-- Completion
	{ src = gh "saghen/blink.cmp", version = vim.version.range "1.*" },
	gh "saghen/blink.lib",
	{ src = gh "saghen/blink.pairs", version = vim.version.range "*" },

	-- Extras
	gh "johmsalas/text-case.nvim",
	gh "MagicDuck/grug-far.nvim",
}

vim.cmd.packadd "nvim.undotree"

-- No-op once the prebuilt binary is present
require("blink.pairs").download():pwait(60000)
require("blink.pairs").setup {}
require("textcase").setup { prefix = "<leader>t" }
require("grug-far").setup()

local command = vim.api.nvim_create_user_command

command("PackUpdate", function()
	vim.pack.update()
end, { desc = "Update plugins" })

command("PackClean", function()
	local unused = vim.iter(vim.pack.get())
		:filter(function(p)
			return not p.active
		end)
		:map(function(p)
			return p.spec.name
		end)
		:totable()
	if #unused == 0 then
		vim.notify "No unused plugins"
		return
	end
	vim.pack.del(unused)
end, { desc = "Delete plugins no longer in vim.pack.add" })
