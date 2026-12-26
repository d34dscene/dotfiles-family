vim.loader.enable()
vim.g.start_time = vim.uv.hrtime()

-- Main
require "user.options"
require "user.keymaps"
require "user.autocmds"
require "user.pack"

-- Plugin Configs
require "plugins.blink"
require "plugins.lualine"
require "plugins.mini"
require "plugins.neotree"
require "plugins.snacks"
require "user.tabline"

-- Load theme
vim.cmd.colorscheme "catppuccin"
