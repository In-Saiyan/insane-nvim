return {
  "nvim-treesitter/nvim-treesitter",
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
  },
  -- Using a function here safely merges our new textobjects into NvChad's default Treesitter config
  opts = function(_, opts)
    opts.textobjects = {
      move = {
        enable = true,
        set_jumps = true, 
        
        goto_next_start = {
          ["]f"] = "@function.outer",
          ["]a"] = "@parameter.inner",
          ["]S"] = "@class.outer",     -- Capital 'S' avoids the native spellcheck conflict
        },
        
        goto_previous_start = {
          ["[f"] = "@function.outer",
          ["[a"] = "@parameter.inner",
          ["[S"] = "@class.outer",     -- Capital 'S' avoids the native spellcheck conflict
        },
      },
    }
  end,
}
