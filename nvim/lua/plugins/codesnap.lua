return {
	"mistricky/codesnap.nvim",
	build = "make",
	cmd = { "CodeSnap", "CodeSnapSave", "CodeSnapASCII" },
	opts = {
		save_path = "~/Pictures",
		show_line_number = true, -- Na v2 mudou de has_line_number para show_line_number
		snapshot_config = {
			window = {
				mac_window_bar = false, -- Remove as bolinhas vermelha, amarela e verde
				margin = { x = 0, y = 0 }, -- Substitui o antigo bg_padding = 0
				shadow = { radius = 0, color = "#00000000" }, -- Remove a sombra externa
			},
			code_config = {
				breadcrumbs = {
					enable = false, -- Remove o caminho do arquivo (codigos_apresentacao/...)
				},
			},
			watermark = {
				content = "", -- Remove o texto "CodeSnap.nvim"
			},
			background = "#00000000", -- Deixa qualquer sobra de fundo transparente
		},
	},
}
