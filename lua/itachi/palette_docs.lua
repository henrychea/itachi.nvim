local Util = require("itachi.util")

local M = {}

local core = {
  { token = "bg", use = "main background" },
  { token = "bg_dark", use = "deeper panels, side areas" },
  { token = "bg_float", use = "floats, popups" },
  { token = "bg_highlight", use = "cursorline, subtle active bg" },
  { token = "bg_visual", use = "visual selection" },
  { token = "bg_search", use = "search highlight" },
  { token = "fg", use = "main text" },
  { token = "fg_dark", use = "secondary text" },
  { token = "fg_gutter", use = "line numbers, gutter text" },
  { token = "comment", use = "comments" },
  { token = "border", use = "borders" },
  { token = "border_highlight", use = "active border" },
  { token = "black", use = "deepest black" },
  { token = "white", use = "brightest light" },
}

local accents = {
  { token = "red", use = "main Itachi accent, keywords" },
  { token = "red1", use = "errors, active hot accent" },
  { token = "red2", use = "muted crimson, diff delete" },
  { token = "orange", use = "warnings, search, match" },
  { token = "orange1", use = "selection, references, pale accent" },
  { token = "yellow", use = "secondary warm accent" },
  { token = "green", use = "strings, success soft" },
  { token = "green1", use = "bright success" },
  { token = "blue", use = "cool support" },
  { token = "blue1", use = "functions, types" },
  { token = "blue2", use = "info" },
  { token = "blue5", use = "operators, muted cool" },
  { token = "blue7", use = "diff/change dark cool bg" },
  { token = "magenta", use = "specials" },
  { token = "magenta2", use = "stronger special accent" },
  { token = "purple", use = "mystical/genjutsu accent" },
  { token = "teal", use = "hint/support" },
  { token = "cyan", use = "hint/info rare" },
  { token = "terminal_black", use = "terminal bright black" },
}

local semantic = {
  { meaning = "main background", token = "`bg`" },
  { meaning = "main text", token = "`fg`" },
  { meaning = "comments", token = "`comment`" },
  { meaning = "primary brand accent", token = "`red`" },
  { meaning = "errors", token = "`red1`" },
  { meaning = "warnings", token = "`orange`" },
  { meaning = "selection / references", token = "`orange1`" },
  { meaning = "info", token = "`blue2`" },
  { meaning = "hints", token = "`cyan`" },
  { meaning = "functions / types", token = "`blue1` or `purple`" },
  { meaning = "visual select", token = "`bg_visual`" },
  { meaning = "search", token = "`bg_search`" },
}

local function swatch(hex)
  return '<span style="display:inline-block; width:1.5em; height:1.5em; border:1px solid #555; border-radius:3px; background:'
    .. hex
    .. ';"></span>'
end

local function markdown_table(header, rows)
  local lines = {
    "| " .. table.concat(header, " | ") .. " |",
    "|" .. string.rep("---|", #header),
  }
  for _, row in ipairs(rows) do
    lines[#lines + 1] = "| " .. table.concat(row, " | ") .. " |"
  end
  return table.concat(lines, "\n")
end

local function palette_rows(palette, entries, first_col)
  local rows = {}
  for _, entry in ipairs(entries) do
    local hex = palette[entry.token]
    rows[#rows + 1] = { entry.token, "`" .. hex .. "`", swatch(hex), entry.use }
  end
  return markdown_table({ first_col, "Hex", "Preview", "Use" }, rows)
end

function M.generate_style(style)
  local palette = require("itachi.colors." .. style)
  local style_title = style:gsub("^%l", string.upper)

  return table.concat({
    "# Itachi " .. style_title .. " Palette",
    "",
    "Generated from `lua/itachi/colors/" .. style .. ".lua`. This file should not be edited by hand.",
    "",
    "## Core Palette",
    "",
    palette_rows(palette, core, "Token"),
    "",
    "## Accents",
    "",
    palette_rows(palette, accents, "Accent"),
    "",
    "## Semantic Map",
    "",
    markdown_table({ "Meaning", "Token" }, (function()
      local rows = {}
      for _, entry in ipairs(semantic) do
        rows[#rows + 1] = { entry.meaning, entry.token }
      end
      return rows
    end)()),
    "",
    "## Source",
    "",
    "- Palette source: `lua/itachi/colors/" .. style .. ".lua`",
    "- Extras source: generated via `./scripts/build`",
    "- Refresh docs: `./scripts/palette` or `./scripts/build`",
  }, "\n")
end

local function style_data(style)
  local colors = require("itachi.colors").setup({ style = style })
  return {
    style = style,
    source = "lua/itachi/colors/" .. style .. ".lua",
    core = core,
    accents = accents,
    semantic = semantic,
    palette = require("itachi.colors." .. style),
    terminal = colors.terminal,
  }
end

function M.generate()
  local dark_md = M.generate_style("dark")
  local light_md = M.generate_style("light")

  Util.write("docs/palette.md", dark_md .. "\n\n---\n\n" .. light_md .. "\n")

  local json = vim.json.encode({ dark = style_data("dark"), light = style_data("light") })

  Util.write("docs/palette.json", json .. "\n")
  Util.write("site/palette.js", "window.ITACHI_PALETTE = " .. json .. ";\n")
end

return M
