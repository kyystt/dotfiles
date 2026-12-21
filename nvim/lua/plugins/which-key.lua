return {
	"folke/which-key.nvim",
	event = "VeryLazy",

	opts = {
		preset = "modern",
		delay = 100,

		icons = {
			mappings = true,
		},

		spec = {
			{ "<leader>b", group = "Buffers" },
			{ "<leader>c", group = "Code", mode = { "n", "v" } },
			{ "<leader>f", group = "Find" },
			{ "<leader>o", group = "Orgmode" },
			{ "<leader>p", group = "Templates" },
			{ "<leader>r", group = "Rename" },
			{ "<leader>s", group = "Swap" },
			{ "<leader>t", group = "Themes" },
			{ "<leader>g", group = "Git" },
			{ "<leader>u", group = "UI" },
			{ "<leader>n", group = "Messages" },
		},
	},

	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},
}
