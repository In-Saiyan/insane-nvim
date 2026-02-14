require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map('n', '<leader>rsh', '<cmd>lua vim.lsp.inlay_hint.enable(true, { vim.api.nvim_get_current_buf() })<CR>', {desc = 'Adds Hints for Rust'})
map('n', '<F5>', '<cmd>CompetiTest run<CR>', { desc = 'Run testcases' })

-- add yours here

map('n', '<leader>cpr', '<cmd>CompetiTest run<CR>', { desc = 'Run' })
map('n', '<leader>cpt', '<cmd>CompetiTest run_no_compile<CR>', { desc = 'Run no compile' })
map('n', '<leader>cpu', '<cmd>CompetiTest show_ui<CR>', { desc = 'Show UI' })

map('n', '<leader>cpa', '<cmd>CompetiTest add_testcase<CR>', { desc = 'Add testcase' })
map('n', '<leader>cpe', '<cmd>CompetiTest edit_testcase<CR>', { desc = 'Edit testcase' })
map('n', '<leader>cpd', '<cmd>CompetiTest delete_testcase<CR>', { desc = 'Delete testcase' })

map('n', '<leader>cpp', '<cmd>CompetiTest receive problem<CR>', { desc = 'Receive problem' })
map('n', '<leader>cpc', '<cmd>CompetiTest receive contest<CR>', { desc = 'Receive contest' })
map('n', '<leader>ct', '<cmd>CopilotChatToggle<CR>', { desc = 'Toggle Copilot Chat' })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
