local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  return string.format(
    [[
# Itachi Slack Theme
%s,%s,%s,%s,%s,%s,%s,%s,%s,%s
]],
    colors.bg,
    colors.bg_dark,
    colors.bg_highlight,
    colors.fg_gutter,
    colors.fg,
    colors.fg_dark,
    colors.blue,
    colors.red,
    colors.green,
    colors.orange
  )
end

return M
