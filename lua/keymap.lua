local keymap = vim.keymap.set

local opts = { noremap = true, silent = true }

keymap("n", "<C-s>", ":w<CR>", opts)
keymap("n", "<C-q>", ":q<CR>", opts)

keymap("n", "<leader>sv", ":vsplit<CR>", opts)
keymap("n", "<leader>sh", ":split<CR>", opts)

keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

keymap("n", "<C-n>", ":Neotree toggle<CR>", opts)
keymap("n", "<leader>e", ":Neotree focus<CR>", opts)

keymap("n", "<leader>ff", function()
	require("telescope.builtin").find_files()
end, { noremap = true, silent = true, desc = "Szukaj plików" })
keymap("n", "<leader>fg", function()
	require("telescope.builtin").live_grep()
end, { noremap = true, silent = true, desc = "Szukaj tekstu (Grep)" })
keymap("n", "<leader>fb", function()
	require("telescope.builtin").buffers()
end, { noremap = true, silent = true, desc = "Szukaj w buforach" })
keymap("n", "<leader>fh", function()
	require("telescope.builtin").help_tags()
end, { noremap = true, silent = true, desc = "Szukaj w pomocy" })

keymap("n", "<leader>rr", function()
	require("refactoring").select_refactor()
end, { noremap = true, silent = true, desc = "Refaktoryzacja (menu)" })
keymap("n", "<leader>re", function()
	require("refactoring").extract_var(true)
end, { noremap = true, silent = true, desc = "Refaktoryzacja (ekstrakcja zmiennej)" })
keymap("n", "<leader>rf", function()
	require("refactoring").extract_function(true)
end, { noremap = true, silent = true, desc = "Refaktoryzacja (ekstrakcja funkcji)" })

keymap("n", "<leader>rn", vim.lsp.buf.rename, {
	noremap = true,
	silent = true,
	desc = "Zmień nazwę (LSP Rename)",
})

keymap("n", "<leader>/", function()
	require("Comment.api").toggle.linewise.current()
end, { noremap = true, silent = true, desc = "Przełącz komentarz (linia)" })
keymap("v", "<leader>/", "<Esc><Cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>", {
	noremap = true,
	silent = true,
	desc = "Przełącz komentarz (zaznaczenie)",
})

keymap("n", "]c", function()
	if vim.wo.diff then
		return "]c"
	end
	vim.schedule(function()
		require("gitsigns").next_hunk()
	end)
	return "<Ignore>"
end, { noremap = true, silent = true, desc = "Git: Następna zmiana (hunk)" })

keymap("n", "[c", function()
	if vim.wo.diff then
		return "[c"
	end
	vim.schedule(function()
		require("gitsigns").prev_hunk()
	end)
	return "<Ignore>"
end, { noremap = true, silent = true, desc = "Git: Poprzednia zmiana (hunk)" })

keymap("n", "<leader>hs", function()
	require("gitsigns").stage_hunk()
end, { noremap = true, silent = true, desc = "Git: Dodaj zmianę (stage hunk)" })
keymap("v", "<leader>hs", function()
	require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, { noremap = true, silent = true, desc = "Git: Dodaj zaznaczenie (stage lines)" })

keymap("n", "<leader>hr", function()
	require("gitsigns").reset_hunk()
end, { noremap = true, silent = true, desc = "Git: Wycofaj zmianę (reset hunk)" })
keymap("v", "<leader>hr", function()
	require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, { noremap = true, silent = true, desc = "Git: Wycofaj zaznaczenie (reset lines)" })

keymap("n", "<leader>hp", function()
	require("gitsigns").preview_hunk()
end, { noremap = true, silent = true, desc = "Git: Podgląd zmiany (preview hunk)" })
keymap("n", "<leader>hb", function()
	require("gitsigns").blame_line()
end, { noremap = true, silent = true, desc = "Git: Pokaż autora (blame line)" })
