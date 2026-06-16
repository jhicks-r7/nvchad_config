local options = {
  formatters_by_ft = {
    lua = { "stylua" },

    html = { "prettier" },
    css = { "prettier" },
    markdown = { "prettier" },

    javascript = { "deno_fmt" },
    typescript = { "deno_fmt" },
    javascriptreact = { "deno_fmt" },
    typescriptreact = { "deno_fmt" },

    c = { "clang_format" },
    cpp = { "clang_format" },

    go = { "goimports", "gofmt" },
  },
}

return options
