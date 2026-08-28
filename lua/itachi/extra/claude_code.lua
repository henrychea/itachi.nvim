local util = require("itachi.util")

local M = {}

--- @param colors ColorScheme
--- @return string
function M.generate(colors)
  return util.template(
    [[
{
  "name": "${_style_name}",
  "base": "${_style}",
  "overrides": {
    "claude": "${orange}",
    "claudeShimmer": "${orange1}",
    "text": "${fg}",
    "inverseText": "${bg}",
    "inactive": "${fg_gutter}",
    "inactiveShimmer": "${comment}",
    "subtle": "${comment}",
    "suggestion": "${bg_visual}",
    "permission": "${border_highlight}",
    "permissionShimmer": "${red2}",
    "remember": "${purple}",
    "success": "${green1}",
    "error": "${red}",
    "warning": "${yellow}",
    "warningShimmer": "${orange1}",
    "merged": "${green1}",
    "promptBorder": "${blue}",
    "promptBorderShimmer": "${blue1}",
    "planMode": "${blue1}",
    "autoAccept": "${green1}",
    "bashBorder": "${red1}",
    "ide": "${blue2}",
    "fastMode": "${yellow}",
    "fastModeShimmer": "${orange1}",
    "diffAdded": "${git.add}",
    "diffRemoved": "${git.delete}",
    "diffAddedDimmed": "${bg_highlight}",
    "diffRemovedDimmed": "${bg_highlight}",
    "diffAddedWord": "${green1}",
    "diffRemovedWord": "${red1}",
    "userMessageBackground": "${bg_highlight}",
    "userMessageBackgroundHover": "${bg_visual}",
    "bashMessageBackgroundColor": "${bg_dark}",
    "memoryBackgroundColor": "${bg_dark}",
    "selectionBg": "${bg_visual}",
    "rate_limit_fill": "${orange}",
    "rate_limit_empty": "${bg_highlight}",
    "briefLabelYou": "${orange}",
    "briefLabelClaude": "${blue1}",
    "red_FOR_SUBAGENTS_ONLY": "${red1}",
    "blue_FOR_SUBAGENTS_ONLY": "${blue2}",
    "green_FOR_SUBAGENTS_ONLY": "${green1}",
    "yellow_FOR_SUBAGENTS_ONLY": "${yellow}",
    "purple_FOR_SUBAGENTS_ONLY": "${purple}",
    "orange_FOR_SUBAGENTS_ONLY": "${orange}",
    "pink_FOR_SUBAGENTS_ONLY": "${magenta2}",
    "cyan_FOR_SUBAGENTS_ONLY": "${cyan}",
    "rainbow_red": "${red1}",
    "rainbow_red_shimmer": "${red2}",
    "rainbow_orange": "${orange}",
    "rainbow_orange_shimmer": "${orange1}",
    "rainbow_yellow": "${yellow}",
    "rainbow_yellow_shimmer": "${orange1}",
    "rainbow_green": "${green1}",
    "rainbow_green_shimmer": "${green}",
    "rainbow_blue": "${blue2}",
    "rainbow_blue_shimmer": "${blue1}",
    "rainbow_indigo": "${magenta}",
    "rainbow_indigo_shimmer": "${magenta2}",
    "rainbow_violet": "${purple}",
    "rainbow_violet_shimmer": "${magenta2}"
  }
}
]],
    colors
  )
end

return M
