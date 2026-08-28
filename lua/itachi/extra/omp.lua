local util = require("itachi.util")

local M = {}

--- @param colors ColorScheme
--- @return string
function M.generate(colors)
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
    "toolSuccessBg": "${git.add}",
    "toolErrorBg": "${red2}",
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

    "toolDiffAdded": "${git.add}",
    "toolDiffRemoved": "${git.delete}",
    "toolDiffContext": "${comment}",

    "syntaxComment": "${comment}",
    "syntaxKeyword": "${purple}",
    "syntaxFunction": "${blue}",
    "syntaxVariable": "${fg}",
    "syntaxString": "${green}",
    "syntaxNumber": "${orange}",
    "syntaxType": "${blue1}",
    "syntaxOperator": "${blue5}",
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
