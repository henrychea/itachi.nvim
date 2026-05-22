local Util = require("itachi.util")

local M = {}

M.url = "https://github.com/mfussenegger/nvim-dap"

---@type itachi.HighlightsFn
function M.get(c, opts)
  return {
    DapStoppedLine = { bg = Util.blend_bg(c.warning, 0.1) },
  }
end

return M
