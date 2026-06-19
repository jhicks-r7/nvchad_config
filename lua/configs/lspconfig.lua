local nvchad_lsp = require "nvchad.configs.lspconfig"

local function has_exe(bin)
  return vim.fn.executable(bin) == 1
end

-- Recreate NvChad defaults with conditional server enablement to avoid
-- repeated startup errors when a server binary is not installed.
pcall(dofile, vim.g.base46_cache .. "lsp")
require("nvchad.lsp").diagnostic_config()

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    nvchad_lsp.on_attach(nil, args.buf)
  end,
})

vim.lsp.config("*", {
  capabilities = nvchad_lsp.capabilities,
  on_init = nvchad_lsp.on_init,
})

local lua_lsp_settings = {
  Lua = {
    runtime = { version = "LuaJIT" },
    workspace = {
      library = {
        vim.fn.expand "$VIMRUNTIME/lua",
        vim.fn.stdpath "data" .. "/lazy/ui/nvchad_types",
        vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
        "${3rd}/luv/library",
      },
    },
  },
}

if has_exe "lua-language-server" then
  vim.lsp.config("lua_ls", { settings = lua_lsp_settings })
  vim.lsp.enable "lua_ls"
end

local servers = {
  html = "vscode-html-language-server",
  cssls = "vscode-css-language-server",
  ts_ls = "typescript-language-server",
  clangd = "clangd",
}

for server, exe in pairs(servers) do
  if has_exe(exe) then
    vim.lsp.enable(server)
  end
end

if has_exe "gopls" then
  vim.lsp.config("gopls", {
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
end
