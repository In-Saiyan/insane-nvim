require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map('n', '<leader>rsh', '<cmd>lua vim.lsp.inlay_hint.enable(true, { vim.api.nvim_get_current_buf() })<CR>', {desc = 'Adds Hints for Rust'})
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
