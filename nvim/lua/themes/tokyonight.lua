return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,

	config = function()
		require("tokyonight").setup({
			style = "moon",
			-- transparent = true,
			terminal_colors = true,

			styles = {
				comments = { italic = true },
				keywords = { italic = true },
				sidebars = "normal",
				floats = "normal",
			},

			dim_inactive = false,
		})
	end,
}
