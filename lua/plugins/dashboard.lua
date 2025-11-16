return {
	"goolord/alpha-nvim",

	event = "VimEnter",

	dependencies = { "nvim-tree/nvim-web-devicons" },

	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		dashboard.section.header.val = {
			"██████╗  ██████╗ ██████╗ ████████╗",
			"██╔══██╗██╔═══██╗██╔══██╗╚══██╔══╝",
			"██████╔╝██║   ██║██████╔╝   ██║   ",
			"██╔═══╝ ██║   ██║██╔══██╗   ██║   ",
			"██║     ╚██████╔╝██║  ██║   ██║   ",
			"╚═╝      ╚═════╝ ╚═╝  ╚═╝   ╚═╝   ",
		}

		dashboard.section.buttons.val = {
			dashboard.button("e", "  Nowy plik", ":enew<CR>"),
			dashboard.button("f", "  Znajdź plik", ":Telescope find_files<CR>"),
			dashboard.button("g", "  Szukaj tekstu", ":Telescope live_grep<CR>"),
			dashboard.button("r", "  Ostatnie pliki", ":Telescope oldfiles<CR>"),
			dashboard.button("l", "  Lazy (Pluginy)", ":Lazy<CR>"),
			dashboard.button("q", "  Wyjdź", ":qa<CR>"),
		}

		dashboard.section.footer.val = require("alpha.fortune")()

		dashboard.section.header.opts.hl = "String"
		dashboard.section.buttons.opts.hl = "AlphaButtons"
		dashboard.section.footer.opts.hl = "Comment"

		alpha.setup(dashboard.opts)
	end,
}
