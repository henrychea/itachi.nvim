local Config = require("itachi.config")
local Util = require("itachi.util")

local M = {}

function M.generate_style(style)
  local colors = require("itachi.colors").setup({ style = style })
  colors._repo_url = "https://github.com/monkedevlife/itachi.nvim"
  colors._style_name = style == "light" and "Itachi Light" or "Itachi Dark"
  colors._name = style == "light" and "itachi-light-color-theme" or "itachi-dark-color-theme"
  colors._style = style

  local theme = require("itachi.vsix.theme").generate(colors)
  local fname = colors._name .. ".json"
  Util.write("vsix/themes/" .. fname, theme)
  return {
    label = colors._style_name,
    uiTheme = style == "light" and "vs" or "vs-dark",
    path = "./themes/" .. fname,
  }
end

function M.generate()
  local dark_theme = M.generate_style("dark")
  local light_theme = M.generate_style("light")

  local version = Config.version
  local package = ([[
{
  "name": "itachi-theme",
  "displayName": "Itachi Theme",
  "publisher": "monkedevlife",
  "version": "%s",
  "description": "VS Code theme inspired by Itachi Uchiha.",
  "license": "MIT",
  "repository": {
    "type": "git",
    "url": "https://github.com/monkedevlife/itachi.nvim.git"
  },
  "homepage": "https://github.com/monkedevlife/itachi.nvim",
  "bugs": {
    "url": "https://github.com/monkedevlife/itachi.nvim/issues"
  },
  "engines": {
    "vscode": "^1.74.0"
  },
  "categories": [
    "Themes"
  ],
  "keywords": [
    "theme",
    "dark-theme",
    "light-theme",
    "itachi",
    "naruto",
    "colors"
  ],
  "contributes": {
    "themes": [
      %s
    ]
  }
}
]]):format(version, vim.json.encode({ dark_theme, light_theme }):sub(2, -2))

  Util.write("vsix/package.json", package)
end

return M
