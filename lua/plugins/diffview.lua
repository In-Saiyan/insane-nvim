-- lua/plugins/init.lua

return {
  -- ... existing plugins ...

  {
    "sindrets/diffview.nvim",
    event = "VeryLazy", -- Loads when you actually start using Git commands
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diffview Open" },
      { "<leader>gD", "<cmd>DiffviewClose<CR>", desc = "Diffview Close" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "Current File History" },
    },
    config = function()
      require("diffview").setup({
        enhanced_diff_hl = true,
        view = {
          default = { layout = "diff2_horizontal" },
          merge_tool = { layout = "diff3_horizontal" },
        },
        -- You can add more custom logic or hooks here
      })
    end,
  },
}
