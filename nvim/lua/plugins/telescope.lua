return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	cmd = "Telescope",

	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
	},

	keys = {
		{
			"<leader>ff",
			"<cmd>Telescope find_files<CR>",
			desc = "Find files",
		},
		{
			"<leader>fg",
			"<cmd>Telescope live_grep<CR>",
			desc = "Search text",
		},
		{
			"<leader>fb",
			"<cmd>Telescope buffers<CR>",
			desc = "Find buffers",
		},
		{
			"<leader>fh",
			"<cmd>Telescope help_tags<CR>",
			desc = "Find help",
		},
		{
			"<leader>th",
			"<cmd>Telescope colorscheme enable_preview=true<CR>",
			desc = "Select colorscheme",
		},
	},

	opts = {
		defaults = {
			file_ignore_patterns = { "%.git/" },
		},

		pickers = {
			find_files = {
				hidden = true,
			},
		},
	},

	config = function(_, opts)
		local telescope = require("telescope")

		telescope.setup(opts)
		telescope.load_extension("fzf")
	end,
}
