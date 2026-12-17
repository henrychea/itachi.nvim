local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  local lines = {}
  table.insert(lines, 'export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \\')
  table.insert(lines, '  --highlight-line \\')
  table.insert(lines, '  --info=inline-right \\')
  table.insert(lines, '  --ansi \\')
  table.insert(lines, '  --layout=reverse \\')
  table.insert(lines, '  --border=none \\')

  local spec = {
    bg = colors.bg,
    ["bg+"] = colors.bg_highlight,
    fg = colors.fg,
    ["fg+"] = colors.fg,
    hl = colors.blue,
    ["hl+"] = colors.blue,
    border = colors.border,
    header = colors.yellow,
    gutter = colors.bg,
    info = colors.cyan,
    separator = colors.border,
    pointer = colors.red,
    marker = colors.red,
    spinner = colors.red,
    prompt = colors.blue,
    query = colors.fg,
  }

  local keys = vim.tbl_keys(spec)
  table.sort(keys)
  for _, key in ipairs(keys) do
    table.insert(lines, string.format("  --color=%s:%s \\", key, spec[key]))
  end

  table.insert(lines, '"')

  return table.concat(lines, "\n")
end

return M
