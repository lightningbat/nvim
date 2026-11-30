local map = vim.keymap.set

-- Toggle NvimTree
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

---- Disable default yank on delete behavior
map('n', 'd', '"_d', { desc = "Delete without yanking" })
map('v', 'd', '"_d', { desc = "Delete without yanking" })

-- Map > and < for indenting in Visual Mode (gv re-selects last visula selectoin)
map("v", ">", ">gv", { desc = "Indent selected lines" })
map("v", "<", "<gv", { desc = "Un-indent selected lines" })

map("n", "<leader>d", function()
	vim.diagnostic.open_float(nil, {
		focusable = true,
		scope = "cursor",
	})
end, { desc = "Focus diagnostic float" })
