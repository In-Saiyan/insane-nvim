return {
  "barrett-ruth/import-cost.nvim",
  -- Lazy-load the plugin only when opening web-related files
  ft = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "vue",
    "svelte",
  },
  config = function()
    require("import-cost").setup({
      -- The plugin works out of the box, but you can override default options here.
      -- For example, tweaking the virtual text formatting:
      -- format = "%s", 
    })
  end,
}
