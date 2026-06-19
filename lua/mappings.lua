require "nvchad.mappings"

local map = vim.keymap.set

vim.g.cmptoggle = vim.g.cmptoggle ~= false

-- quick escape from insert mode
map("i", "jk", "<ESC>", { desc = "Exit insert mode" })

-- completion toggle (restored from old config)
map({ "n", "i" }, "<leader>tc", function()
  vim.g.cmptoggle = not vim.g.cmptoggle
end, { desc = "Toggle cmp completion" })

map("n", "<leader>u", function()
  local ok_lazy, lazy = pcall(require, "lazy")
  if ok_lazy then
    lazy.load { plugins = { "telescope.nvim", "telescope-undo.nvim" } }
  end

  local ok_telescope, telescope = pcall(require, "telescope")
  if ok_telescope then
    pcall(telescope.load_extension, "undo")
  end

  vim.cmd "Telescope undo"
end, { desc = "Telescope undo history" })

map("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "Tmux navigate left" })
map("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "Tmux navigate right" })
map("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "Tmux navigate down" })
map("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "Tmux navigate up" })
