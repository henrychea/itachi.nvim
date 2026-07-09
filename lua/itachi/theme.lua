local M = {}

local Util = require("itachi.util")
local uv = vim.uv or vim.loop
local _auto_timer = nil
local _auto_group = nil
local _opts = nil

---@param opts? itachi.Config
function M.setup(opts)
  opts = require("itachi.config").extend(opts)
  if opts.auto then
    opts.style = Util.is_dark() and "dark" or "light"
  end
  _opts = vim.deepcopy(opts)

  vim.o.background = opts.style == "light" and "light" or "dark"
  local colors = require("itachi.colors").setup(opts)
  local groups = require("itachi.groups").setup(colors, opts)

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "itachi"

  for group, hl in pairs(groups) do
    hl = type(hl) == "string" and { link = hl } or hl
    vim.api.nvim_set_hl(0, group, hl)
  end

  if opts.terminal_colors then
    M.terminal(colors)
  end


  if opts.auto then
    M.watch()
  end

  return colors, groups, opts
end

---Start polling for OS theme changes and auto-reload.
function M.watch()
  if _auto_timer then
    _auto_timer:stop()
    _auto_timer:close()
    _auto_timer = nil
  end
  local last_dark = Util.is_dark()
  _auto_timer = uv.new_timer()
  _auto_timer:start(5000, 5000, function()
    local is_dark = Util.is_dark()
    if is_dark ~= last_dark then
      if _auto_timer then
        _auto_timer:stop()
        _auto_timer:close()
        _auto_timer = nil
      end
      local new_opts = vim.deepcopy(_opts)
      new_opts.style = is_dark and "dark" or "light"
      M.setup(new_opts)
    end
  end)

  if not _auto_group then
    _auto_group = vim.api.nvim_create_augroup("ItachiAuto", { clear = true })
    vim.api.nvim_create_autocmd({ "VimResume", "FocusGained" }, {
      group = _auto_group,
      callback = function()
        local is_dark = Util.is_dark()
        local current = vim.o.background
        local expected = is_dark and "dark" or "light"
        if current ~= expected then
          local new_opts = vim.deepcopy(_opts)
          new_opts.style = expected
          M.setup(new_opts)
        end
      end,
    })
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = _auto_group,
      pattern = "*",
      callback = function()
        if vim.g.colors_name ~= "itachi" then
          M.unwatch()
        end
      end,
    })
  end
end

---Stop auto-switching and clean up.
function M.unwatch()
  if _auto_timer then
    _auto_timer:stop()
    _auto_timer:close()
    _auto_timer = nil
  end
  if _auto_group then
    pcall(vim.api.nvim_del_augroup_by_id, _auto_group)
    _auto_group = nil
  end
end

---@param colors ColorScheme
function M.terminal(colors)
  vim.g.terminal_color_0 = colors.terminal.black
  vim.g.terminal_color_8 = colors.terminal.black_bright

  vim.g.terminal_color_7 = colors.terminal.white
  vim.g.terminal_color_15 = colors.terminal.white_bright

  vim.g.terminal_color_1 = colors.terminal.red
  vim.g.terminal_color_9 = colors.terminal.red_bright

  vim.g.terminal_color_2 = colors.terminal.green
  vim.g.terminal_color_10 = colors.terminal.green_bright

  vim.g.terminal_color_3 = colors.terminal.yellow
  vim.g.terminal_color_11 = colors.terminal.yellow_bright

  vim.g.terminal_color_4 = colors.terminal.blue
  vim.g.terminal_color_12 = colors.terminal.blue_bright

  vim.g.terminal_color_5 = colors.terminal.magenta
  vim.g.terminal_color_13 = colors.terminal.magenta_bright

  vim.g.terminal_color_6 = colors.terminal.cyan
  vim.g.terminal_color_14 = colors.terminal.cyan_bright
end

return M
