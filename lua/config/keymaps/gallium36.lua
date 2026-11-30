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

-- 1. Core home-row navigation (h, a, e, i -> Left, Down, Up, Right)
map(nav_modes, "h", "h", { desc = "Left" })
map(nav_modes, "a", "j", { desc = "Down" })
map(nav_modes, "e", "k", { desc = "Up" })
map(nav_modes, "i", "l", { desc = "Right" })

-- Move to bottom of visible buffer (replaces built-in 'I' insert-at-BOL)
map(nav_modes, "I", "L", { desc = "Bottom of visible buffer" })

-- Optional: Make wrapped-line movement natural (j/k -> gj/gk behavior on a/e)
map({ "n", "x" }, "a", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Down" })
map({ "n", "x" }, "e", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up" })

-- 2. Relocate displaced Insert, Append, and End-of-Word keys
-- Insert (was i / I) -> moved to l / L
map("n", "l", "i", { desc = "Insert before cursor" })
map({ "n", "x" }, "L", "I", { desc = "Insert at start of line" })

-- Append (was a / A) -> moved to j / J
map("n", "j", "a", { desc = "Append after cursor" })
map({ "n", "x" }, "J", "A", { desc = "Append at end of line" })

-- End of word (was e / E) -> moved to k / K (and ge / gE -> gk / gK)
map(nav_modes, "k", "e", { desc = "End of word" })
map(nav_modes, "K", "E", { desc = "End of WORD" })
map(nav_modes, "gk", "ge", { desc = "Previous end of word" })
map(nav_modes, "gK", "gE", { desc = "Previous end of WORD" })
