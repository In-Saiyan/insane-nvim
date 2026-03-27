local nvlsp = require "nvchad.configs.lspconfig"

-- Load NvChad's default LSP setups
nvlsp.defaults()

local servers = {
  "html",
  "cssls",
  "rust_analyzer",
  "dockerls",
  "docker_compose_language_service",
  "gopls",
  "quick_lint_js",
  "jsonls",
  "bashls",
  "lua_ls",
  "sqlls",
  "qmlls",
  "hls",
  "zls",
  "ts_ls",
  "c3_lsp",
  "buf_ls",
}

-- 1. Apply NvChad's handlers to your standard servers
for _, lsp in ipairs(servers) do
  -- Ensure the config table exists before extending it
  vim.lsp.config[lsp] = vim.lsp.config[lsp] or {}
  
  -- Inject NvChad's UI, capabilities, and keymaps
  vim.lsp.config[lsp].on_attach = nvlsp.on_attach
  vim.lsp.config[lsp].on_init = nvlsp.on_init
  vim.lsp.config[lsp].capabilities = nvlsp.capabilities
end

-- ============================
-- 2. CUSTOM SERVER OVERRIDES
-- ============================

-- C / C++ (clangd) override
vim.lsp.config.clangd = vim.lsp.config.clangd or {}
vim.lsp.config.clangd.on_attach = nvlsp.on_attach
vim.lsp.config.clangd.on_init = nvlsp.on_init
vim.lsp.config.clangd.capabilities = nvlsp.capabilities
vim.lsp.config.clangd.cmd = {
  "clangd",
  "--offset-encoding=utf-16",
}

-- Python (basedpyright) override
vim.lsp.config.basedpyright = vim.lsp.config.basedpyright or {}
vim.lsp.config.basedpyright.on_attach = nvlsp.on_attach
vim.lsp.config.basedpyright.on_init = nvlsp.on_init
vim.lsp.config.basedpyright.capabilities = nvlsp.capabilities
vim.lsp.config.basedpyright.settings = {
  basedpyright = {
    analysis = {
      typeCheckingMode = "standard",
      autoSearchPaths = true,
      useLibraryCodeForTypes = true,
    },
  },
}

-- 3. Add custom servers to the enable list
table.insert(servers, "clangd")
table.insert(servers, "basedpyright")

-- 4. Enable all servers natively
vim.lsp.enable(servers)
