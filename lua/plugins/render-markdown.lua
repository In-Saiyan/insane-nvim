return {
  "MeanderingProgrammer/render-markdown.nvim",
  -- Lazy load only when opening these specific filetypes to keep NvChad fast
  ft = { "markdown", "norg", "rmd", "org" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  -- The opts table automatically calls the plugin's setup() function
  opts = {
    -- Whether to enable the plugin upon loading
    enabled = true,
    
    -- Customizing heading icons (optional, but looks great)
    heading = {
      enabled = true,
      sign = false,
      icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
    },
    
    -- Customizing checkbox icons
    checkbox = {
      enabled = true,
      custom = {
        todo = { raw = "[~]", rendered = "󰥔 ", highlight = "RenderMarkdownInfo" },
      },
    },
  },
}
