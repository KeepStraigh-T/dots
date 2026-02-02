require("nvchad.mappings")

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>dr", "Toggle Breakpoint")

-- map("d", "b", { desc = "Add breakpoint at line" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
