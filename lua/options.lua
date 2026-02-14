require "nvchad.options"
vim.o.number = true
vim.o.relativenumber = true

vim.api.nvim_create_augroup("numbertoggle", { clear = true })

vim.api.nvim_create_autocmd("InsertEnter", {
  group = "numbertoggle",
  callback = function()
    vim.o.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  group = "numbertoggle",
  callback = function()
    vim.o.relativenumber = true
  end,
})


-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
