local nvchad_lsp = require "nvchad.configs.lspconfig"

nvchad_lsp.defaults()

local servers = { "html", "cssls", "ts_ls", "clangd" }

for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    on_attach = nvchad_lsp.on_attach,
    on_init = nvchad_lsp.on_init,
    capabilities = nvchad_lsp.capabilities,
  })
  vim.lsp.enable(server)
end

vim.lsp.config("gopls", {
  on_attach = nvchad_lsp.on_attach,
  on_init = nvchad_lsp.on_init,
  capabilities = nvchad_lsp.capabilities,
  settings = {
    gopls = {
      completeUnimported = true,
      usePlaceholders = true,
      analyses = {
        unusedparams = true,
      },
    },
  },
})

vim.lsp.enable "gopls"
