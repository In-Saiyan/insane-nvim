return {
  "thinca/vim-quickrun",
  dependencies = {
    "syusui-s/vim-quickrun-neovim-terminal",
  },

  keys = {
    {
      "<leader>ru",
      "<cmd>QuickRun<CR>",
      desc = "QuickRun"
    },
    -- Renamed to rip (Run Input Picker)
    {
      "<leader>rip",
      function()
        local actions = require("telescope.actions")
        local action_state = require("telescope.actions.state")

        require("telescope.builtin").find_files({
          prompt_title = "Select Input File for QuickRun",
          find_command = {
            "rg",
            "--files",
            "--hidden",
            "--glob", "!*.*",
            "--glob", "*.test*",
            "--glob", "*test*",
            "--glob", "*.txt"
          },
          attach_mappings = function(prompt_bufnr, _)
            -- Hijack the Enter key
            actions.select_default:replace(function()
              actions.close(prompt_bufnr) -- Close the telescope window
              local selection = action_state.get_selected_entry()
              if selection then
                local filepath = selection.path or selection[1]
                -- Run QuickRun with the selected file
                vim.cmd(string.format('QuickRun -input "%s"', filepath))
              end
            end)
            return true
          end,
        })
      end,
      desc = "QuickRun with selected input file",
    },
    -- New command: rib (Run Input Buffer)
    {
      "<leader>rib",
      function()
        local main_win = vim.api.nvim_get_current_win()
        local tmpfile = vim.fn.tempname()

        vim.cmd("botright 10split " .. tmpfile)
        local input_buf = vim.api.nvim_get_current_buf()
        local input_win = vim.api.nvim_get_current_win()

        vim.bo[input_buf].swapfile = false
        vim.bo[input_buf].bufhidden = "wipe"
        
        vim.notify("Type/paste input. Press <C-r> in Normal mode to run.", vim.log.levels.INFO, { title = "QuickRun Input" })

        vim.keymap.set("n", "<C-r>", function()
          vim.cmd("write")

          -- 1. Close the input split immediately
          if vim.api.nvim_win_is_valid(input_win) then
            vim.api.nvim_win_close(input_win, true)
          end

          -- 2. Jump back to your source code window
          if vim.api.nvim_win_is_valid(main_win) then
            vim.api.nvim_set_current_win(main_win)
          end

          -- 3. Run QuickRun
          vim.cmd(string.format('QuickRun -input "%s"', tmpfile))
        end, { buffer = input_buf, desc = "Execute QuickRun with this buffer" })
      end,
      desc = "QuickRun with scratch buffer input",
    },
    {
      "<leader>rit",
      "<cmd>QuickRun -runner neovim_terminal<CR>",
      desc = "QuickRun Interactive (Terminal)"
    },
  },
  config = function()
    vim.g.quickrun_config = {
      ["_"] = {
        ["runner/terminal/opener"] = "botright 15split",
        ["outputter/buffer/close_on_empty"] = 1,
      }
    }
  end
}
