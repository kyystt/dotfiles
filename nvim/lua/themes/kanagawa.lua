return {
	"rebelot/kanagawa.nvim",
	lazy = false,
	priority = 1000,

	opts = {
		compile = false,
		transparent = false,
		dimInactive = false,
		terminalColors = true,

		theme = "dragon",

		background = {
			dark = "dragon",
			light = "lotus",
		},

		overrides = function(colors)
			return {
				-- Markdown
				["@markup.link.url.markdown_inline"] = { link = "Special" },
				["@markup.link.label.markdown_inline"] = { link = "WarningMsg" },
				["@markup.italic.markdown_inline"] = { link = "Exception" },
				["@markup.raw.markdown_inline"] = { link = "String" },
				["@markup.list.markdown"] = { link = "Function" },
				["@markup.quote.markdown"] = { link = "Error" },
				["@markup.list.checked.markdown"] = { link = "WarningMsg" },

				-- Nvim-tree
				NvimTreeNormal = { link = "Normal" },
				NvimTreeNormalNC = { link = "Normal" },
				NvimTreeEndOfBuffer = { link = "Normal" },
			}
		end,
	},
}
