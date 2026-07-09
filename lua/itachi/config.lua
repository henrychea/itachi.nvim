local M = {}

M.version = "1.1.0"

---@class itachi.Config
---@field on_colors fun(colors: ColorScheme)
---@field on_highlights fun(highlights: itachi.Highlights, colors: ColorScheme)
M.defaults = {
  style = "dark",
  auto = true,
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    sidebars = "dark",
    floats = "dark",
  },
  dim_inactive = false,

  ---@param colors ColorScheme
  on_colors = function(colors) end,

  ---@param highlights itachi.Highlights
  ---@param colors ColorScheme
  on_highlights = function(highlights, colors) end,

  cache = true,

  ---@type table<string, boolean|{enabled:boolean}>
  plugins = {
    all = package.loaded.lazy == nil,
    auto = true,
  },
}

---@type itachi.Config
M.options = nil

---@param options? itachi.Config
function M.setup(options)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, options or {})
end

---@param opts? itachi.Config
function M.extend(opts)
  return opts and vim.tbl_deep_extend("force", {}, M.options, opts) or M.options
end

setmetatable(M, {
  __index = function(_, k)
    if k == "options" then
      return M.defaults
    end
  end,
})

return M
