local Config = require("itachi.config")
local Util = require("itachi.util")

local M = {}

function M.generate()
  local colors = require("itachi.colors").setup({ style = "dark" })
  colors._repo_url = "https://github.com/monkedevlife/itachi.nvim"
  colors._style_name = "Itachi Dark"
  colors._name = "itachi-dark-color-theme"
  colors._style = "dark"

  local version = Config.version
  local package = ([[
{
  "name": "itachi-theme",
  "displayName": "Itachi Theme",
  "publisher": "monkedevlife",
  "version": "%s",
  "description": "Dark VS Code theme inspired by Itachi Uchiha.",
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
    "itachi",
    "naruto",
    "colors"
  ],
  "contributes": {
    "themes": [
      {
        "label": "Itachi Dark",
        "uiTheme": "vs-dark",
        "path": "./themes/itachi-dark-color-theme.json"
      }
    ]
  }
}
]]):format(version)

  Util.write("vsix/package.json", package)
  Util.write("vsix/themes/itachi-dark-color-theme.json", require("itachi.vsix.theme").generate(colors))
end

return M
