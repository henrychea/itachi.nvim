local M = {}

M.url = "https://github.com/folke/noice.nvim"

---@type itachi.HighlightsFn
function M.get(c, opts)
  local ret = {
    NoiceCmdlineIconInput          = { fg = c.yellow },
    NoiceCmdlineIconLua            = { fg = c.blue1 },
    NoiceCmdlinePopupBorderInput   = { fg = c.yellow },
    NoiceCmdlinePopupBorderLua     = { fg = c.blue1 },
    NoiceCmdlinePopupTitleInput    = { fg = c.yellow },
    NoiceCmdlinePopupTitleLua      = { fg = c.blue1 },
    NoiceCompletionItemKindDefault = { fg = c.fg_dark, bg = c.none },
  }

  require("itachi.groups.kinds").kinds(ret, "NoiceCompletionItemKind%s")
  return ret
end

return M
