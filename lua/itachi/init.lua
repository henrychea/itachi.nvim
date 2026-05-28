local config = require("itachi.config")

local M = {}

---@param opts? itachi.Config
function M.load(opts)
  opts = config.extend(opts)
  vim.o.background = opts.style == "light" and "light" or "dark"
  return require("itachi.theme").setup(opts)
end

M.setup = config.setup

return M
