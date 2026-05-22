local M = {}

M.url = "https://github.com/folke/flash.nvim"

---@type itachi.HighlightsFn
function M.get(c, opts)
  return {
    FlashBackdrop = { fg = c.comment },
    FlashLabel    = { bg = c.magenta2, bold = true, fg = c.fg },
  }
end

return M
