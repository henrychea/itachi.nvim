local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  return string.format(
    [[
# Itachi theme for Yazi

[manager]
cwd = { fg = "%s" }
hovered = { bg = "%s" }
prefix = { fg = "%s" }
find_keyword = { fg = "%s", bold = true }
find_position = { fg = "%s" }
marker_selected = { bg = "%s" }
marker_copied = { bg = "%s" }
marker_cut = { bg = "%s" }

[filetype]
normal = { fg = "%s" }
exec = { fg = "%s" }
link = { fg = "%s" }

[border]
title = { fg = "%s" }

[status]
separator_style = { bg = "%s" }
mode_normal = { bg = "%s" }
mode_select = { bg = "%s" }
mode_unset = { bg = "%s" }
progress_label = { fg = "%s" }
progress_normal = { fg = "%s" }

[input]
border = { fg = "%s" }
title = { fg = "%s" }
value = { fg = "%s" }
selected = { bg = "%s" }

[completion]
border = { fg = "%s" }
active = { bg = "%s" }
icon_folder = { fg = "%s" }
]],
    colors.blue,
    colors.bg_highlight,
    colors.blue1,
    colors.orange,
    colors.fg_dark,
    colors.bg_visual,
    colors.green,
    colors.red,
    colors.fg,
    colors.green,
    colors.blue,
    colors.blue1,
    colors.bg_dark,
    colors.blue,
    colors.magenta,
    colors.red,
    colors.fg,
    colors.blue,
    colors.border_highlight,
    colors.blue1,
    colors.fg,
    colors.bg_visual,
    colors.border_highlight,
    colors.bg_highlight,
    colors.blue
  )
end

return M
