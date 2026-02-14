return {
  -- 1. Molten: The Core Runner (acts like a Jupyter Kernel)
  {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
    build = ":UpdateRemotePlugins",
    init = function()
      -- These are standard defaults for Molten
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_open_output = false
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_lines_off_by_1 = true
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<cr>", desc = "[m]olten [i]nitialize" },
      { "<leader>mo", ":MoltenEvaluateOperator<cr>", desc = "run operator selection" },
      { "<leader>ml", ":MoltenEvaluateLine<cr>", desc = "run line" },
      { "<leader>mc", ":MoltenReevaluateCell<cr>", desc = "re-evaluate cell" },
      { "<leader>mv", ":<C-u>MoltenEvaluateVisual<CR>", mode = "v", desc = "evaluate visual selection" },
      { "<leader>md", ":MoltenDelete<cr>", desc = "delete cell" },
      { "<leader>mh", ":MoltenHideOutput<cr>", desc = "hide output" },
      { "<leader>ms", ":noautocmd MoltenEnterOutput<cr>", desc = "show/enter output" },
    },
  },

  -- 2. Image.nvim: For rendering inline images/plots
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- Change this to "ueberzug" if using a generic terminal
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = true,
          only_render_image_at_cursor = false,
          filetypes = { "markdown", "vimwiki", "quarto" },
        },
      },
      max_width = 100,
      max_height = 12,
      max_width_window_percentage = math.huge,
      max_height_window_percentage = math.huge,
      window_overlap_clear_enabled = true, 
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
  },

  -- 3. Jupytext: To automatically convert .ipynb to .py/.md so Neovim can edit them
  -- Neovim cannot edit JSON .ipynb files directly comfortably. 
  -- This plugin converts them to a markdown/python buffer on open, and saves them back to JSON on save.
  {
    "goerz/jupytext.vim",
    init = function()
      -- Helper to convert .ipynb files into py:percent format automatically
      vim.g.jupytext_fmt = "py:percent" 
      vim.g.jupytext_style = "hydrogen"
    end,
  },
  
  -- 4. Quarto (Optional): If you prefer using .qmd or markdown files as notebooks
  {
    "quarto-dev/quarto-nvim",
    dependencies = {
      "jmbuhr/otter.nvim", -- Provides LSP for code chunks inside markdown
      "nvim-treesitter/nvim-treesitter",
    },
    ft = { "quarto", "markdown" },
    config = function()
      require("quarto").setup({
        lspFeatures = {
          enabled = true,
          languages = { "r", "python", "julia", "bash", "lua", "html" },
          diagnostics = {
            enabled = true,
            triggers = { "BufWritePost" },
          },
          completion = {
            enabled = true,
          },
        },
      })
    end,
  },
}
