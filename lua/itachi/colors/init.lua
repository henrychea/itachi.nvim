local Util = require("itachi.util")

local M = {}

---@type table<string, Palette|fun(opts:itachi.Config):Palette>
M.styles = setmetatable({}, {
  __index = function(_, style)
    return vim.deepcopy(Util.mod("itachi.colors." .. style))
  end,
})

---@param opts? itachi.Config
function M.setup(opts)
  opts = require("itachi.config").extend(opts)

  local palette = M.styles[opts.style]
  if type(palette) == "function" then
    palette = palette(opts) --[[@as Palette]]
  end

  ---@class ColorScheme: Palette
  local colors = palette

  Util.bg = colors.bg
  Util.fg = colors.fg

  colors.none = "NONE"

  -- Compatibility aliases for shared group and extra templates derived from TokyoNight.
  colors.bg_dark1 = colors.bg_dark1 or colors.bg_dark
  colors.blue0 = colors.blue0 or colors.border_highlight or colors.red2
  colors.blue6 = colors.blue6 or colors.orange1 or colors.orange
  colors.dark3 = colors.dark3 or colors.fg_gutter
  colors.dark5 = colors.dark5 or colors.comment
  colors.fg_visual = colors.fg_visual or colors.fg_dark
  colors.green2 = colors.green2 or colors.cyan

  colors.diff = {
    add = Util.blend_bg(colors.green, 0.25),
    delete = Util.blend_bg(colors.red2, 0.25),
    change = Util.blend_bg(colors.blue7, 0.15),
    text = colors.blue7,
  }

  colors.git.ignore = colors.dark3

  colors.bg_popup = colors.bg_dark
  colors.bg_statusline = colors.bg_dark

  colors.bg_sidebar = opts.styles.sidebars == "transparent" and colors.none
    or opts.styles.sidebars == "dark" and colors.bg_dark
    or colors.bg

  colors.bg_float = opts.styles.floats == "transparent" and colors.none
    or opts.styles.floats == "dark" and colors.bg_dark
    or colors.bg

  colors.fg_sidebar = colors.fg_dark
  colors.fg_float = colors.fg

  colors.error = colors.red1
  colors.todo = colors.blue
  colors.warning = colors.orange
  colors.info = colors.blue2
  colors.hint = colors.cyan

  colors.rainbow = {
    colors.red,
    colors.orange,
    colors.yellow,
    colors.green,
    colors.teal,
    colors.cyan,
    colors.blue1,
    colors.purple,
  }

  --- @class TerminalColors
  colors.terminal = {
    black          = colors.black,
    black_bright   = colors.terminal_black,
    red            = colors.red,
    red_bright     = Util.brighten(colors.red),
    green          = colors.green,
    green_bright   = Util.brighten(colors.green),
    yellow         = colors.yellow,
    yellow_bright  = Util.brighten(colors.yellow),
    blue           = colors.blue,
    blue_bright    = Util.brighten(colors.blue),
    magenta        = colors.magenta,
    magenta_bright = Util.brighten(colors.magenta),
    cyan           = colors.cyan,
    cyan_bright    = Util.brighten(colors.cyan),
    white          = colors.fg_dark,
    white_bright   = colors.fg,
  }

  opts.on_colors(colors)

  return colors, opts
end

return M
