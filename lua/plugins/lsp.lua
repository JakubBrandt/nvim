return {
	"neovim/nvim-lspconfig",

	event = "VeryLazy",

	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/nvim-cmp",
	},

	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()
		local mason_lspconfig = require("mason-lspconfig")
		local lspconfig = require("lspconfig")

		local on_attach = function(client, bufnr)
			if vim.g.setup_lsp_keymaps then
				vim.g.setup_lsp_keymaps(bufnr)
			else
				vim.notify("BŁĄD: Nie znaleziono vim.g.setup_lsp_keymaps w keymap.lua", vim.log.levels.ERROR)
			end

			if client.server_capabilities.documentHighlightProvider then
				vim.api.nvim_create_augroup("LspDocumentHighlight", { clear = true })
				vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
					group = "LspDocumentHighlight",
					buffer = bufnr,
					callback = vim.lsp.buf.document_highlight,
				})
				vim.api.nvim_create_autocmd("CursorMoved", {
					group = "LspDocumentHighlight",
					buffer = bufnr,
					callback = vim.lsp.buf.clear_references,
				})
			end
		end

		mason_lspconfig.setup({
			ensure_installed = { "pyright", "lua_ls" },
			automatic_installation = true,
			handlers = {

				function(server_name)
					lspconfig[server_name].setup({
						on_attach = on_attach,
						capabilities = capabilities,
					})
				end,

				["lua_ls"] = function()
					lspconfig.lua_ls.setup({
						on_attach = on_attach,
						capabilities = capabilities,
						settings = {
							Lua = {
								diagnostics = { globals = { "vim" } },
								workspace = { library = vim.api.nvim_get_runtime_file("", true) },
							},
						},
					})
				end,
			},
		})
	end,
}
