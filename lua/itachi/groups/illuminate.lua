local Util = require("itachi.util")

local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

---@type itachi.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    IlluminatedWordRead  = { bg = Util.blend_bg(c.orange1, 0.16), fg = c.white },
    IlluminatedWordText  = { bg = Util.blend_bg(c.orange1, 0.18), fg = c.white },
    IlluminatedWordWrite = { bg = Util.blend_bg(c.orange1, 0.22), fg = c.white },
    illuminatedCurWord   = { bg = Util.blend_bg(c.orange1, 0.18), fg = c.white },
    illuminatedWord      = { bg = Util.blend_bg(c.orange1, 0.18), fg = c.white },
  }
end

return M
