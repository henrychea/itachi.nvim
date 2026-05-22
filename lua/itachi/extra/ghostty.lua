local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  return string.format(
    [[palette = 0=%s
palette = 1=%s
palette = 2=%s
palette = 3=%s
palette = 4=%s
palette = 5=%s
palette = 6=%s
palette = 7=%s
palette = 8=%s
palette = 9=%s
palette = 10=%s
palette = 11=%s
palette = 12=%s
palette = 13=%s
palette = 14=%s
palette = 15=%s

background = %s
foreground = %s
cursor-color = %s
selection-background = %s
selection-foreground = %s
]],
    colors.terminal.black,
    colors.terminal.red,
    colors.terminal.green,
    colors.terminal.yellow,
    colors.terminal.blue,
    colors.terminal.magenta,
    colors.terminal.cyan,
    colors.terminal.white,
    colors.terminal.black_bright,
    colors.terminal.red_bright,
    colors.terminal.green_bright,
    colors.terminal.yellow_bright,
    colors.terminal.blue_bright,
    colors.terminal.magenta_bright,
    colors.terminal.cyan_bright,
    colors.terminal.white_bright,
    colors.bg,
    colors.fg,
    colors.fg,
    colors.bg_visual,
    colors.fg
  )
end

return M
