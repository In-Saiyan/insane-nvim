-- lua/plugins/init.lua

return {
  -- ... other plugins ...

  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      -- Custom Header (You can swap this for any ASCII art)
      dashboard.section.header.val = {
        " ▄█  ███▄▄▄▄      ▄████████    ▄████████ ███▄▄▄▄      ▄████████ ",
        "███  ███▀▀▀██▄   ███    ███   ███    ███ ███▀▀▀██▄   ███    ███ ",
        "███▌ ███   ███   ███    █▀    ███    ███ ███   ███   ███    █▀  ",
        "███▌ ███   ███   ███          ███    ███ ███   ███  ▄███▄▄▄     ",
        "███▌ ███   ███ ▀███████████ ▀███████████ ███   ███ ▀▀███▀▀▀     ",
        "███  ███   ███          ███   ███    ███ ███   ███   ███    █▄  ",
        "███  ███   ███    ▄█    ███   ███    ███ ███   ███   ███    ███ ",
        "█▀    ▀█   █▀   ▄████████▀    ███    █▀   ▀█   █▀    ██████████ ▄▄▄▄▄▄▄▄▄▄ ▄▄▄▄▄▄▄▄▄▄",
      }

      -- Menu Buttons
      dashboard.section.buttons.val = {
        dashboard.button("n", "  New file", "<cmd>ene <BAR> startinsert <CR>"),
        dashboard.button("f", "󰈞  Find file", "<cmd>Telescope find_files<CR>"),
        dashboard.button("r", "󰄉  Recent files", "<cmd>Telescope oldfiles<CR>"),
        dashboard.button("g", "󰱼  Find text", "<cmd>Telescope live_grep<CR>"),
        dashboard.button("c", "  Config", "<cmd>e $MYVIMRC <CR>"),
        dashboard.button("s", "󱐥  Restore Session", "<cmd>SessionRestore<CR>"),
        dashboard.button("q", "󰅚  Quit", "<cmd>qa<CR>"),
      }

      -- Footer (Random quote or plugin count)
      local stats = vim.loop.uptime()
      dashboard.section.footer.val = "Loaded in " .. stats .. "ms"

      alpha.setup(dashboard.opts)
    end,
  },
}
