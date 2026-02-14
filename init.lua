vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- 1. VS Code Detection & Logic Bridge
if vim.g.vscode then
    local vscode = require('vscode')

    -- NvChad-style 'Space ff' for File Finder
    vim.keymap.set('n', '<leader>ff', function()
        vscode.call('workbench.action.quickOpen')
    end)

    -- NvChad-style 'Space fw' for Live Grep
    vim.keymap.set('n', '<leader>fw', function()
        vscode.call('workbench.action.findInFiles')
    end)

    -- NvChad-style 'Space fb' for Buffer/Tab search
    vim.keymap.set('n', '<leader>fb', function()
        vscode.call('workbench.action.showAllEditors')
    end)

    -- NvChad-style 'Space x' to close current tab
    vim.keymap.set('n', '<leader>x', function()
        vscode.call('workbench.action.closeActiveEditor')
    end)

    -- NvChad-style 'Tab' and 'Shift-Tab' for cycling tabs
    vim.keymap.set('n', '<Tab>', function()
        vscode.call('workbench.action.nextEditor')
    end)
    vim.keymap.set('n', '<S-Tab>', function()
        vscode.call('workbench.action.previousEditor')
    end)
end

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
    -- Disable UI plugins for vscode.
    -- cond = function() return not vim.g.vscode end
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
-- 4. Load theme (ONLY if NOT in VS Code)
if not vim.g.vscode then
    dofile(vim.g.base46_cache .. "defaults")
    dofile(vim.g.base46_cache .. "statusline")
end

require "options"
require "autocmds"

if not vim.g.vscode then
    vim.schedule(function()
        require "mappings"
    end)
end
