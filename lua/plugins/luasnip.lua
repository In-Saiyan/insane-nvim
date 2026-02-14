-- lua/plugins/luasnip.lua
return {
  "L3MON4D3/LuaSnip",
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = {
    "saadparwaiz1/cmp_luasnip",
  },
  config = function()
    local ls = require("luasnip")

    -- Core behavior
    ls.config.set_config({
      history = true,
      update_events = "TextChanged,TextChangedI",
      enable_autosnippets = false,
    }) -- [web:18][web:8]

    -- Load VSCode snippets from absolute path
    require("luasnip.loaders.from_vscode").lazy_load()
    require("luasnip.loaders.from_vscode").lazy_load({
      paths = { vim.fn.stdpath("config") .. "/snippets" },
    }) -- load ~/.config/nvim/snippets

    -- Optional: map C/C++ together
    ls.filetype_extend("c", { "cpp" })

    -- Keys
    vim.keymap.set({ "i", "s" }, "<C-l>", function()
      if ls.expand_or_jumpable() then ls.expand_or_jump() end
    end, { silent = true })

    vim.keymap.set({ "i", "s" }, "<C-h>", function()
      if ls.jumpable(-1) then ls.jump(-1) end
    end, { silent = true })

    vim.keymap.set("i", "<C-j>", function()
      if ls.choice_active() then ls.change_choice(1) end
    end, { silent = true })

    vim.keymap.set("i", "<C-k>", function()
      if ls.choice_active() then ls.change_choice(-1) end
    end, { silent = true })

  end,
}

