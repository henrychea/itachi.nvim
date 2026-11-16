local util = require("itachi.util")

local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  local fuzzelColors = {}
  for k, v in pairs(colors) do
    if type(v) == "string" then
      fuzzelColors[k] = v:gsub("^#", "") .. "ff"
    end
  end
  -- Local override only: blending into the shared colors table would leak the
  -- darker selection color into every extra generated after fuzzel.
  fuzzelColors.bg_search = util.blend_bg(colors.fg_gutter, 0.8):gsub("^#", "") .. "ff"

  local fuzzel = util.template(
    [[
[colors]
background=${bg_popup}
text=${fg}
match=${blue1}
selection=${bg_search}
selection-match=${blue1}
selection-text=${fg}
border=${border_highlight}
]],
    fuzzelColors
  )
  return fuzzel
end

return M
