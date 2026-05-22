local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  return string.format(
    [[
/* Itachi Theme for Discord/BetterDiscord */
.theme-dark {
  --background-primary: %s;
  --background-secondary: %s;
  --background-secondary-alt: %s;
  --background-tertiary: %s;
  --background-accent: %s;
  --text-normal: %s;
  --text-muted: %s;
  --channels-default: %s;
  --interactive-normal: %s;
  --interactive-hover: %s;
  --interactive-active: %s;
  --brand-experiment: %s;
  --danger: %s;
  --status-positive: %s;
  --status-warning: %s;
}
]],
    colors.bg,
    colors.bg_dark,
    colors.bg_float,
    colors.bg_highlight,
    colors.border_highlight,
    colors.fg,
    colors.fg_dark,
    colors.fg_gutter,
    colors.fg_dark,
    colors.fg,
    colors.blue1,
    colors.blue,
    colors.red1,
    colors.green,
    colors.orange
  )
end

return M
