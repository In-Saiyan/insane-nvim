return {
  "echasnovski/mini.indentscope",
  version = false, -- use latest
  event = { "BufReadPre", "BufNewFile" },
  init = function()
    -- Set the "shiny" blue color (Hex: #61AFEF fits OneDark/NvChad)
    -- vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { fg = "#61AFEF" })
    vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { fg = "#45A0FF" })
  end,
  opts = {
    -- The symbol for the border
    symbol = "│",
    -- "try_as_border" gives it that clean, hugged look
    options = { try_as_border = true },
  },
  config = function(_, opts)
    require("mini.indentscope").setup(opts)

    -- Disable it in filetypes where it looks messy (NvimTree, Dashboard, etc.)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "help",
        "alpha",
        "dashboard",
        "neo-tree",
        "Trouble",
        "trouble",
        "lazy",
        "mason",
        "notify",
        "toggleterm",
        "lazyterm",
      },
      callback = function()
        vim.b.miniindentscope_disable = true
      end,
    })
  end,
}
