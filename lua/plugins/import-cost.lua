return {
  "barrett-ruth/import-cost.nvim",
  ft = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "vue",
    "svelte",
  },
  -- 'init' runs before the plugin is loaded, which is required for global variables
  init = function()
    vim.g.import_cost = {
      package_manager = "npm", -- You can change this to "yarn" or "bun" if you use those
    }
  end,
}
