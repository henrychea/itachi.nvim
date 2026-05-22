---@class itachi.Highlight: vim.api.keyset.highlight
---@field style? vim.api.keyset.highlight

---@alias itachi.Highlights table<string,itachi.Highlight|string>

---@alias itachi.HighlightsFn fun(colors: ColorScheme, opts:itachi.Config):itachi.Highlights

---@class itachi.Cache
---@field groups itachi.Highlights
---@field inputs table
