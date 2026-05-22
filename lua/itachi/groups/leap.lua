local M = {}

M.url = "https://github.com/ggandor/leap.nvim"

---@type itachi.HighlightsFn
function M.get(c, opts)
  return {
    LeapMatch    = { bg = c.magenta2, fg = c.fg, bold = true },
    LeapLabel    = { fg = c.magenta2, bold = true },
    LeapBackdrop = { fg = c.comment },
  }
end

return M
