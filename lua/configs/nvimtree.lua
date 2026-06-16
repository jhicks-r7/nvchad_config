local api = require "nvim-tree.api"

local M = {}

local function git_stage_toggle()
  local node = api.tree.get_node_under_cursor()
  if not node or not node.git_status then
    return
  end

  local status = node.git_status.file

  if status == nil and node.git_status.dir then
    status = (node.git_status.dir.direct and node.git_status.dir.direct[1])
      or (node.git_status.dir.indirect and node.git_status.dir.indirect[1])
  end

  if status == "??" or status == "MM" or status == "AM" or status == " M" then
    vim.fn.system { "git", "add", node.absolute_path }
  elseif status == "M " or status == "A " then
    vim.fn.system { "git", "restore", "--staged", node.absolute_path }
  end

  api.tree.reload()
end

local function on_attach(bufnr)
  api.config.mappings.default_on_attach(bufnr)
  vim.keymap.set("n", "ga", git_stage_toggle, { buffer = bufnr, desc = "Git add/unstage in tree" })
end

M.opts = {
  git = {
    enable = true,
    ignore = false,
  },
  renderer = {
    highlight_git = true,
    icons = {
      show = {
        git = true,
      },
    },
  },
  on_attach = on_attach,
}

return M
