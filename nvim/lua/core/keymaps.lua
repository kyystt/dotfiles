local map = vim.keymap.set

-- Clear search highlights
map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	desc = "Clear search highlights",
})

-- Pwntools template
map("n", "<leader>pwn", function()
	require("utils.pwn").pwn_template()
end, {
	desc = "Pwntools template",
})

-- Disable arrow keys
local modes = { "n", "i", "v", "o", "t" }
local arrows = { "<Up>", "<Down>", "<Left>", "<Right>" }

for _, mode in ipairs(modes) do
	for _, key in ipairs(arrows) do
		map(mode, key, "<Nop>", { silent = true })
	end
end
