local Util = require("itachi.util")

local M = {}

M.url = "https://github.com/echasnovski/mini.cursorword"

---@type itachi.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniCursorword        = { bg = Util.blend_bg(c.orange1, 0.18), fg = c.white },
    MiniCursorwordCurrent = { bg = Util.blend_bg(c.orange1, 0.22), fg = c.white },
  }
end

return M
