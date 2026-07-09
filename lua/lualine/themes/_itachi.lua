local M = {}

---@param style? string
function M.get(style)
  style = style or vim.o.background or "dark"
  local colors = require("itachi.colors").setup({
    style = style,
  })

  local hl = {}

  hl.normal = {
    a = { bg = colors.blue, fg = colors.black },
    b = { bg = colors.fg_gutter, fg = colors.white },
    c = { bg = colors.bg_statusline, fg = colors.fg_sidebar },
  }

  hl.insert = {
    a = { bg = colors.green, fg = colors.black },
    b = { bg = colors.fg_gutter, fg = colors.white },
  }

  hl.command = {
    a = { bg = colors.orange, fg = colors.black },
    b = { bg = colors.fg_gutter, fg = colors.white },
  }

  hl.visual = {
    a = { bg = colors.magenta, fg = colors.black },
    b = { bg = colors.fg_gutter, fg = colors.white },
  }

  hl.replace = {
    a = { bg = colors.red, fg = colors.black },
    b = { bg = colors.fg_gutter, fg = colors.white },
  }

  hl.terminal = {
    a = { bg = colors.teal, fg = colors.black },
    b = { bg = colors.fg_gutter, fg = colors.white },
  }

  hl.inactive = {
    a = { bg = colors.bg_statusline, fg = colors.blue },
    b = { bg = colors.bg_statusline, fg = colors.white, gui = "bold" },
    c = { bg = colors.bg_statusline, fg = colors.fg_gutter },
  }

  return hl
end

return M
