return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts = opts or {}
      opts.notify_on_error = false
      opts.formatters_by_ft = require("configs.conform").formatters_by_ft
      return opts
    end,
  },

  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts = opts or {}
      opts.PATH = "prepend"
      return opts
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      opts = opts or {}
      local prev_enabled = opts.enabled

      opts.enabled = function()
        if vim.g.cmptoggle == false then
          return false
        end

        if type(prev_enabled) == "function" then
          local ok, enabled = pcall(prev_enabled)
          return ok and enabled or true
        end

        return prev_enabled == nil and true or prev_enabled
      end

      return opts
    end,
  },

  {
    "folke/which-key.nvim",
    enabled = true,
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      local custom = require("configs.nvimtree").opts
      return vim.tbl_deep_extend("force", opts or {}, custom)
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "vim",
        "lua",
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "c",
        "markdown",
        "markdown_inline",
        "go",
      })
      opts.ensure_installed = vim.fn.uniq(opts.ensure_installed)
      return opts
    end,
  },

  {
    "debugloop/telescope-undo.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
  },

  {
    "max397574/better-escape.nvim",
    event = "InsertEnter",
    config = function()
      require("better_escape").setup()
    end,
  },

  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
  },

  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gwrite", "Gread", "Ggrep", "GMove", "GDelete" },
  },
}
