return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",

	config = function()
		local treesitter = require("nvim-treesitter")

		treesitter.setup()

		local ensure_installed = {
			"c",
			"llvm",
			"lua",
			"vim",
			"vimdoc",
			"cpp",
			"rust",
			"python",
			"latex",
			"bibtex",
		}

		treesitter.install(ensure_installed)

		vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
			pattern = {
				"c",
				"llvm",
				"lua",
				"vim",
				"vimdoc",
				"cpp",
				"rust",
				"julia",
				"python",
				"tex",
				"plaintex",
				"bib",
			},
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
