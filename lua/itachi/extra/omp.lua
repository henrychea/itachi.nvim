local util = require("itachi.util")

local M = {}

--- @param colors ColorScheme
--- @return string
function M.generate(colors)
  colors = vim.deepcopy(colors)

  -- omp paints toolSuccessBg/toolErrorBg as full-block backgrounds, so they must
  -- stay near the canvas color; the saturated git colors are foreground-only.
  colors.tool_success_bg = util.blend_bg(colors.green1, 0.15)
  colors.tool_error_bg = util.blend_bg(colors.red, 0.18)

  -- Diff and syntax tokens are foregrounds. The dark palette's muted git values
  -- are too close to the tool background, so use the brighter accent variants.
  local dark = colors._style == "dark"
  colors.omp_diff_added = dark and colors.green1 or colors.git.add
  colors.omp_diff_removed = dark and colors.red1 or colors.git.delete
  colors.omp_diff_context = colors.fg_dark
  colors.omp_syntax_comment = colors.fg_dark
  colors.omp_syntax_keyword = dark and colors.orange1 or colors.purple
  colors.omp_syntax_function = dark and colors.blue2 or colors.blue
  colors.omp_syntax_string = dark and colors.green1 or colors.green
  colors.omp_syntax_type = dark and colors.cyan or colors.blue1
  colors.omp_syntax_operator = dark and colors.fg_dark or colors.blue5

  return util.template(
    [[
{
  "name": "${_style_name}",
  "colors": {
    "accent": "${orange}",
    "border": "${border}",
    "borderAccent": "${border_highlight}",
    "borderMuted": "${bg_highlight}",
    "success": "${green1}",
    "error": "${red}",
    "warning": "${yellow}",
    "muted": "${fg_gutter}",
    "dim": "${comment}",
    "text": "${fg}",
    "thinkingText": "${comment}",

    "selectedBg": "${bg_visual}",
    "userMessageBg": "${bg_highlight}",
    "userMessageText": "${fg}",
    "customMessageBg": "${bg_float}",
    "customMessageText": "${fg}",
    "customMessageLabel": "${orange}",
    "toolPendingBg": "${bg_highlight}",
    "toolSuccessBg": "${tool_success_bg}",
    "toolErrorBg": "${tool_error_bg}",
    "toolTitle": "${fg}",
    "toolOutput": "${fg_dark}",

    "mdHeading": "${orange}",
    "mdLink": "${blue2}",
    "mdLinkUrl": "${comment}",
    "mdCode": "${fg}",
    "mdCodeBlock": "${fg_dark}",
    "mdCodeBlockBorder": "${comment}",
    "mdQuote": "${comment}",
    "mdQuoteBorder": "${border}",
    "mdHr": "${comment}",
    "mdListBullet": "${orange}",

    "toolDiffAdded": "${omp_diff_added}",
    "toolDiffRemoved": "${omp_diff_removed}",
    "toolDiffContext": "${omp_diff_context}",

    "syntaxComment": "${omp_syntax_comment}",
    "syntaxKeyword": "${omp_syntax_keyword}",
    "syntaxFunction": "${omp_syntax_function}",
    "syntaxVariable": "${fg}",
    "syntaxString": "${omp_syntax_string}",
    "syntaxNumber": "${orange}",
    "syntaxType": "${omp_syntax_type}",
    "syntaxOperator": "${omp_syntax_operator}",
    "syntaxPunctuation": "${fg_dark}",

    "thinkingOff": "${fg_gutter}",
    "thinkingMinimal": "${comment}",
    "thinkingLow": "${blue2}",
    "thinkingMedium": "${cyan}",
    "thinkingHigh": "${magenta2}",
    "thinkingXhigh": "${red1}",
    "thinkingMax": "${red}",
    "bashMode": "${cyan}",
    "pythonMode": "${purple}",

    "statusLineBg": "${bg_dark}",
    "statusLineSep": "${fg_gutter}",
    "statusLineModel": "${orange}",
    "statusLinePath": "${blue2}",
    "statusLineGitClean": "${green1}",
    "statusLineGitDirty": "${yellow}",
    "statusLineContext": "${cyan}",
    "statusLineSpend": "${fg_dark}",
    "statusLineStaged": "${green1}",
    "statusLineDirty": "${yellow}",
    "statusLineUntracked": "${red1}",
    "statusLineOutput": "${fg}",
    "statusLineCost": "${orange1}",
    "statusLineSubagents": "${purple}"
  }
}
]],
    colors
  )
end

return M
