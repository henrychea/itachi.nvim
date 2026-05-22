local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  return string.format(
    [[
*background: %s
*foreground: %s
*cursorColor: %s
*selectionColor: %s
*color0: %s
*color1: %s
*color2: %s
*color3: %s
*color4: %s
*color5: %s
*color6: %s
*color7: %s
*color8: %s
*color9: %s
*color10: %s
*color11: %s
*color12: %s
*color13: %s
*color14: %s
*color15: %s
]],
    colors.bg,
    colors.fg,
    colors.fg,
    colors.bg_visual,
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
    colors.terminal.white_bright
  )
end

return M
