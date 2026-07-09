local M = {}

M.bg = "#000000"
M.fg = "#ffffff"

local uv = vim.uv or vim.loop

---@param c string
local function rgb(c)
  c = string.lower(c)
  return { tonumber(c:sub(2, 3), 16), tonumber(c:sub(4, 5), 16), tonumber(c:sub(6, 7), 16) }
end

local me = debug.getinfo(1, "S").source:sub(2)
me = vim.fn.fnamemodify(me, ":h:h")

function M.mod(modname)
  if package.loaded[modname] then
    return package.loaded[modname]
  end
  local ret = loadfile(me .. "/" .. modname:gsub("%.", "/") .. ".lua")()
  package.loaded[modname] = ret
  return ret
end

---@param foreground string foreground color
---@param background string background color
---@param alpha number|string number between 0 and 1. 0 results in bg, 1 results in fg
function M.blend(foreground, alpha, background)
  alpha = type(alpha) == "string" and (tonumber(alpha, 16) / 0xff) or alpha
  local bg = rgb(background)
  local fg = rgb(foreground)

  local blendChannel = function(i)
    local ret = (alpha * fg[i] + ((1 - alpha) * bg[i]))
    return math.floor(math.min(math.max(0, ret), 255) + 0.5)
  end

  return string.format("#%02x%02x%02x", blendChannel(1), blendChannel(2), blendChannel(3))
end

function M.blend_bg(hex, amount, bg)
  return M.blend(hex, amount, bg or M.bg)
end
M.darken = M.blend_bg

function M.blend_fg(hex, amount, fg)
  return M.blend(hex, amount, fg or M.fg)
end
M.lighten = M.blend_fg

--- Simple brighten by blending toward white.
---@param color string
---@param amount? number
function M.brighten(color, amount)
  amount = amount or 0.3
  return M.blend_fg(color, amount, "#ffffff")
end

---@param groups itachi.Highlights
---@return table<string, vim.api.keyset.highlight>
function M.resolve(groups)
  for _, hl in pairs(groups) do
    if type(hl.style) == "table" then
      for k, v in pairs(hl.style) do
        hl[k] = v
      end
      hl.style = nil
    end
  end
  return groups
end

---@param str string template string
---@param table table key value pairs to replace in the string
function M.template(str, table)
  return (
    str:gsub("($%b{})", function(w)
      return vim.tbl_get(table, unpack(vim.split(w:sub(3, -2), ".", { plain = true }))) or w
    end)
  )
end

---@param file string
function M.read(file)
  local fd = assert(io.open(file, "r"))
  ---@type string
  local data = fd:read("*a")
  fd:close()
  return data
end

---@param file string
---@param contents string
function M.write(file, contents)
  vim.fn.mkdir(vim.fn.fnamemodify(file, ":h"), "p")
  local fd = assert(io.open(file, "w+"))
  fd:write(contents)
  fd:close()
end

M.cache = {}

function M.cache.file(key)
  return vim.fn.stdpath("cache") .. "/itachi-" .. key .. ".json"
end

---@param key string
function M.cache.read(key)
  ---@type boolean, itachi.Cache
  local ok, ret = pcall(function()
    return vim.json.decode(M.read(M.cache.file(key)), { luanil = {
      object = true,
      array = true,
    } })
  end)
  return ok and ret or nil
end

---@param key string
---@param data itachi.Cache
function M.cache.write(key, data)
  pcall(M.write, M.cache.file(key), vim.json.encode(data))
end

function M.cache.clear()
  uv.fs_unlink(M.cache.file("dark"))
  uv.fs_unlink(M.cache.file("light"))
end


---Detect if the OS is in dark mode.
---macOS: checks AppleInterfaceStyle via defaults(1).
---Linux: checks GNOME gsettings color-scheme, then gtk-theme.
---@return boolean
function M.is_dark()
  local sysname = uv.os_uname().sysname:lower()
  if sysname == "darwin" then
    local f = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
    if f then
      local result = f:read("*a")
      f:close()
      return result:match("Dark") ~= nil
    end
  elseif sysname == "linux" then
    -- GNOME 42+ uses color-scheme key
    local f = io.popen("gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null")
    if f then
      local result = f:read("*a")
      f:close()
      if result:match("prefer%-dark") then
        return true
      end
    end
    -- Older GNOME: check gtk-theme for "dark"
    f = io.popen("gsettings get org.gnome.desktop.interface gtk-theme 2>/dev/null")
    if f then
      local result = f:read("*a"):lower()
      f:close()
      if result:match("dark") then
        return true
      end
    end
  end
  return false
end

return M
