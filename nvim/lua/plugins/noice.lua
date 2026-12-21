return {
	"folke/noice.nvim",
	event = "VeryLazy",

	dependencies = {
		"MunifTanjim/nui.nvim",
	},

	opts = {
		cmdline = {
			enabled = true,
			view = "cmdline_popup",
		},

		messages = {
			enabled = true,
			view = "mini",
			view_error = "mini",
			view_warn = "mini",
		},

		-- Keep Snacks notifier
		notify = {
			enabled = false,
		},

		-- Keep Blink completion
		popupmenu = {
			enabled = false,
		},

		lsp = {
			progress = {
				enabled = true,
			},

			hover = {
				enabled = false,
			},

			signature = {
				enabled = false,
			},
		},

		presets = {
			bottom_search = true,
			long_message_to_split = true,
		},
	},

	keys = {
		{
			"<leader>nm",
			"<cmd>Noice history<CR>",
			desc = "Message history",
		},
		{
			"<leader>nl",
			"<cmd>Noice last<CR>",
			desc = "Last message",
		},
	},
}
