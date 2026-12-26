require("blink.cmp").setup {
	keymap = {
		preset = "enter",
		["<Tab>"] = { "select_next", "fallback" },
		["<S-Tab>"] = { "select_prev", "fallback" },
	},
	appearance = {
		nerd_font_variant = "mono",
	},
	completion = {
		trigger = { prefetch_on_insert = false },
		accept = { auto_brackets = { enabled = true } },
		list = {
			selection = {
				preselect = false,
				auto_insert = true,
			},
		},
		ghost_text = { enabled = true },
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 200,
		},
		menu = {
			auto_show = true,
			draw = {
				columns = {
					{ "kind_icon" },
					{ "label", "label_description", gap = 1 },
					{ "kind" },
				},
			},
		},
	},
	cmdline = {
		enabled = true,
		keymap = { preset = "inherit" },
		completion = {
			menu = { auto_show = true },
			list = { selection = { preselect = false } },
		},
	},
	sources = {
		default = { "path", "buffer" },
	},
}
