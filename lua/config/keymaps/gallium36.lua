local map = vim.keymap.set

-- Left-hand keys for Windows (paired with Right Alt or Ctrl thumb)
local win_keys = { "s", "t", "r", "n", "w", "m", "q", "x" }

-- Right-hand keys for Tabs (paired with Left Alt)
local tab_keys = { "h", "a", "e", "i", "f", ",", ".", "/" }

for i = 1, 8 do
  -- Instant Window Jump: Hold RAlt (or LCtl thumb) + Left-hand key
  map("n", "<M-" .. win_keys[i] .. ">", "<cmd>" .. i .. "wincmd w<CR>", {
    desc = "Jump to window " .. i,
  })

  -- Instant Tab Jump: Hold LAlt + Right-hand key
  map("n", "<M-" .. tab_keys[i] .. ">", "<cmd>" .. i .. "tabnext<CR>", {
    desc = "Jump to tab " .. i,
  })
end

-- Copy to system clipboard (Left thumb Space -> Right top middle 'y')
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map("n", "<leader>Y", '"+Y', { desc = "Yank line to system clipboard" })

-- Paste from system clipboard (Left thumb Space -> Right home index 'p')
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
map({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste before from system clipboard" })

-- Cut to system clipboard (Left thumb Space -> Left bottom pinky 'x')
map({ "n", "v" }, "<leader>x", '"+d', { desc = "Cut to system clipboard" })



local nav_modes = { "n", "x", "o" }


map(nav_modes, "h", "h", { desc = "Left" })
map({ "n", "x" }, "a", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Down" })
map({ "n", "x" }, "e", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up" })
map("o", "a", "j", { desc = "Down" })
map("o", "e", "k", { desc = "Up" })
map(nav_modes, "i", "l", { desc = "Right" })

-- Screen jumps: H = Top of screen, I = Bottom of screen (replaces built-in L)
map(nav_modes, "H", "H", { desc = "Top of visible buffer" })
map(nav_modes, "I", "L", { desc = "Bottom of visible buffer" })

-- 2. Clustered Insert & Append on right inner index (j = Insert, k = Append)
map("n", "j", "i", { desc = "Insert before cursor" })
map({ "n", "x" }, "J", "I", { desc = "Insert at start of line" })

map("n", "k", "a", { desc = "Append after cursor" })
map({ "n", "x" }, "K", "A", { desc = "Append at end of line" })

-- 3. End of word moved to 'l' (keeps 'f' / 'F' character search intact)
map(nav_modes, "l", "e", { desc = "End of word" })
map(nav_modes, "L", "E", { desc = "End of WORD" })
map(nav_modes, "gl", "ge", { desc = "Previous end of word" })
map(nav_modes, "gL", "gE", { desc = "Previous end of WORD" })

-- 4. Rebind displaced Join Lines (was J) and LSP Hover (was K)
map("n", "<leader>j", "J", { desc = "Join lines" })
map("n", "gh", vim.lsp.buf.hover, { desc = "LSP Hover docs" })
