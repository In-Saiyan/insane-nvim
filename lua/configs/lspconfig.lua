require("nvchad.configs.lspconfig").defaults()

local servers = {
  "html-lsp",
  "cssls",
  "rust_analyzer",
  "clangd",
  "basedpyright",
  "dockerfile-language-server",
  "docker-compose-language-server",
  "gopls",
  "quick-lint-js",
  "json-lsp",
  "bash-language-server",
  "lua-language-server",
  "sqlls",
  "qmlls",
  "haskell-language-server",
  "zls",
  "typescript-language-server",
  "c3_lsp",
  "buf",
}
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
