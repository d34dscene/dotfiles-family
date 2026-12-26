require("neo-tree").setup {
	close_if_last_window = true,
	enable_git_status = true,
	enable_diagnostics = true,
	git_status_async = true,
	git_status_scope_to_path = true,
	hide_root_node = true,
	sources = { "filesystem", "git_status" },
	source_selector = {
		winbar = true,
		truncation_character = "",
	},
	default_component_configs = {
		icon = {
			folder_closed = "",
			folder_open = "",
			folder_empty = "󰜌",
			folder_empty_open = "󰜌",
			default = "*",
			highlight = "NeoTreeFileIcon",
		},
		git_status = {
			symbols = {
				-- Change type
				added = "",
				modified = "",
				deleted = "✖",
				renamed = "󰁕",
				-- Status type
				untracked = "",
				ignored = "",
				unstaged = "󰄱",
				staged = "",
				conflict = "",
			},
		},
	},
	window = {
		width = 35,
		mapping_options = {
			noremap = true,
			nowait = true,
		},
		mappings = {
			["<space>"] = {
				"toggle_node",
				nowait = false,
			},
			["<2-LeftMouse>"] = "open",
			["<cr>"] = "open",
			["<esc>"] = "cancel",
			["P"] = { "toggle_preview", config = { use_float = true } },
			["S"] = "open_split",
			["s"] = "open_vsplit",
			["C"] = "close_node",
			["z"] = "close_all_nodes",
			["Z"] = "expand_all_nodes",
			["a"] = { "add", config = { show_path = "relative" } },
			["A"] = { "add_directory", config = { show_path = "relative" } },
			["d"] = "delete",
			["r"] = "rename",
			["y"] = "copy_to_clipboard",
			["x"] = "cut_to_clipboard",
			["p"] = "paste_from_clipboard",
			["c"] = { "copy", config = { show_path = "relative" } },
			["m"] = { "move", config = { show_path = "relative" } },
			["q"] = "close_window",
			["R"] = "refresh",
			["?"] = "show_help",
			["<A-j>"] = "prev_source",
			["<A-k>"] = "next_source",
		},
	},
	filesystem = {
		filtered_items = { visible = true },
		follow_current_file = { enabled = false },
		hijack_netrw_behavior = "open_default",
		use_libuv_file_watcher = true,
		window = {
			mappings = {
				["<bs>"] = "navigate_up",
				["."] = "set_root",
				["H"] = "toggle_hidden",
				["f"] = "fuzzy_finder",
				["u"] = "fuzzy_finder_directory",
				["/"] = "filter_on_submit",
				["cl"] = "clear_filter",
				["[g"] = "prev_git_modified",
				["]g"] = "next_git_modified",
			},
		},
	},
	git_status = {
		window = {
			mappings = {
				["A"] = "git_add_all",
				["u"] = "git_unstage_file",
				["a"] = "git_add_file",
				["r"] = "git_revert_file",
				["c"] = "git_commit",
				["p"] = "git_push",
				["gg"] = "git_commit_and_push",
			},
		},
	},
	git_status_async_options = {
		batch_size = 1000,
		batch_delay = 10,
		max_lines = 5000,
	},
	event_handlers = {
		{
			event = "neo_tree_buffer_enter",
			handler = function(_)
				vim.opt_local.signcolumn = "auto"
			end,
		},
	},
}

-- Keymaps
vim.keymap.set("n", "<leader>e", function()
	require("neo-tree.command").execute {
		toggle = true,
		source = "filesystem",
		position = "left",
	}
end, { desc = "Neotree" })
