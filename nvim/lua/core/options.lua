local opt = vim.opt

-- Aparencia
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true -- Mostra linha em baixo do cursor

-- Sync clipboard between OS and Neovim.
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)

-- Indentacao
opt.tabstop = 4 -- Define a largura do tab
opt.softtabstop = 4 -- Quantidade de espaços aplicados quando tab for apertado
opt.shiftwidth = 4 -- Controla a largura de acordo com o nível de indentação
opt.expandtab = true -- Converte tabs pra espaço
opt.autoindent = true -- Mantém a indentação da linha anterior
opt.smarttab = true
opt.smartindent = true
opt.breakindent = true -- Se uma linha for além do que é possível mostrar, quebra a linha

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Display
opt.showmode = false -- Não mostra o modo, uma vez que já está presente na status line
opt.splitright = true
opt.splitbelow = true
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.scrolloff = 10 -- Número mínimo de linhas que deve manter acima e abaixo do cursor

-- Outros
opt.undofile = true -- Grava undos entre sessões

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Return to the last position when opening a file
vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function()
		local mark = vim.api.nvim_buf_get_mark(0, '"')
		local lcount = vim.api.nvim_buf_line_count(0)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})
