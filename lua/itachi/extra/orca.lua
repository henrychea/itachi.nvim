--- Orca theme extra.
---
--- Output is an Orca data plugin: one manifest listing both themes, one theme
--- and one terminal palette per style. Only the current style's files are
--- rendered; the manifest and README are style independent.
local Util = require("itachi.util")

local M = {}

local MANIFEST = [=[{
  "manifestVersion": 2,
  "id": "itachi-theme",
  "publisher": "henrychea",
  "name": "Itachi Themes for Orca",
  "version": "${version}",
  "execution": "data",
  "description": "Warm ash neutrals, crimson accents and pale orange selection.",
  "license": "MIT",
  "repository": "https://github.com/henrychea/itachi.nvim",
  "engines": {
    "orca": ">=1.4.245"
  },
  "capabilities": [],
  "contributes": {
    "themes": [
      {
        "id": "itachi-dark",
        "title": "Itachi Dark",
        "path": "themes/itachi-dark.json"
      },
      {
        "id": "itachi-light",
        "title": "Itachi Light",
        "path": "themes/itachi-light.json"
      }
    ],
    "terminalThemes": [
      {
        "id": "itachi-dark",
        "title": "Itachi Dark",
        "path": "terminal/itachi-dark.json"
      },
      {
        "id": "itachi-light",
        "title": "Itachi Light",
        "path": "terminal/itachi-light.json"
      }
    ]
  }
}]=]

local THEME = [=[{
  "schemaVersion": 1,
  "base": "${_style}",
  "tokens": {
    "--background": "${bg}",
    "--editor-surface": "${bg}",
    "--card": "${bg_dark}",
    "--popover": "${bg_float}",
    "--primary": "${red}",
    "--secondary": "${bg_highlight}",
    "--muted": "${bg_dark}",
    "--accent": "${bg_visual}",
    "--border": "${border}",
    "--input": "${border}",
    "--sidebar": "${bg_dark}",
    "--sidebar-border": "${border}",
    "--foreground": "${fg}",
    "--popover-foreground": "${fg}",
    "--primary-foreground": "${white}",
    "--secondary-foreground": "${fg}",
    "--muted-foreground": "${fg_dark}",
    "--accent-foreground": "${fg}",
    "--ring": "${border_highlight}",
    "--sidebar-foreground": "${fg}"
  },
  "tokenColors": [
    {
      "scope": [
        "comment",
        "punctuation.definition.comment",
        "string.comment"
      ],
      "settings": {
        "foreground": "${comment}"
      }
    },
    {
      "scope": [
        "constant.other.placeholder",
        "constant.character",
        "keyword",
        "storage",
        "storage.type",
        "punctuation.section.embedded"
      ],
      "settings": {
        "foreground": "${red}"
      }
    },
    {
      "scope": [
        "constant",
        "variable.other.constant",
        "variable.other.enummember",
        "variable.language",
        "entity",
        "support",
        "meta.property-name",
        "support.constant",
        "support.variable",
        "meta.module-reference",
        "markup.inline.raw",
        "meta.diff.header",
        "meta.output"
      ],
      "settings": {
        "foreground": "${blue2}"
      }
    },
    {
      "scope": [
        "entity.name.constant",
        "variable.parameter.function",
        "meta.jsx.children",
        "meta.block",
        "meta.tag.attributes",
        "meta.object.member",
        "meta.embedded.expression",
        "storage.modifier.package",
        "storage.modifier.import",
        "storage.type.java",
        "variable.other"
      ],
      "settings": {
        "foreground": "${fg}"
      }
    },
    {
      "scope": [
        "entity.name",
        "meta.export.default",
        "meta.definition.variable",
        "variable",
        "punctuation.definition.list.begin.markdown",
        "markup.changed",
        "punctuation.definition.changed"
      ],
      "settings": {
        "foreground": "${orange}"
      }
    },
    {
      "scope": "entity.name.function",
      "settings": {
        "foreground": "${blue2}"
      }
    },
    {
      "scope": [
        "entity.name.tag",
        "support.class.component",
        "support.type.property-name.json",
        "markup.quote",
        "markup.inserted",
        "meta.diff.header.to-file",
        "punctuation.definition.inserted"
      ],
      "settings": {
        "foreground": "${magenta2}"
      }
    },
    {
      "scope": [
        "string",
        "source.regexp",
        "string.regexp",
        "string.regexp.character-class",
        "constant.other.reference.link",
        "string.other.link"
      ],
      "settings": {
        "foreground": "${green}"
      }
    },
    {
      "scope": [
        "invalid.broken",
        "invalid.deprecated",
        "invalid.illegal",
        "invalid.unimplemented"
      ],
      "settings": {
        "foreground": "${error}",
        "fontStyle": "italic"
      }
    },
    {
      "scope": "carriage-return",
      "settings": {
        "foreground": "${white}",
        "fontStyle": "italic underline"
      }
    },
    {
      "scope": [
        "message.error",
        "markup.deleted",
        "meta.diff.header.from-file",
        "punctuation.definition.deleted",
        "brackethighlighter.unmatched"
      ],
      "settings": {
        "foreground": "${git.delete}"
      }
    },
    {
      "scope": [
        "markup.heading",
        "meta.separator"
      ],
      "settings": {
        "foreground": "${red}",
        "fontStyle": "bold"
      }
    },
    {
      "scope": "markup.italic",
      "settings": {
        "foreground": "${fg}",
        "fontStyle": "italic"
      }
    },
    {
      "scope": "markup.bold",
      "settings": {
        "foreground": "${fg}",
        "fontStyle": "bold"
      }
    },
    {
      "scope": "markup.underline",
      "settings": {
        "fontStyle": "underline"
      }
    },
    {
      "scope": "markup.strikethrough",
      "settings": {
        "fontStyle": "strikethrough"
      }
    },
    {
      "scope": [
        "markup.ignored",
        "markup.untracked"
      ],
      "settings": {
        "foreground": "${fg_gutter}"
      }
    },
    {
      "scope": "meta.diff.range",
      "settings": {
        "foreground": "${magenta2}",
        "fontStyle": "bold"
      }
    },
    {
      "scope": [
        "brackethighlighter.tag",
        "brackethighlighter.curly",
        "brackethighlighter.round",
        "brackethighlighter.square",
        "brackethighlighter.angle",
        "brackethighlighter.quote"
      ],
      "settings": {
        "foreground": "${fg_gutter}"
      }
    }
  ]
}]=]

local TERMINAL = [=[{
  "schemaVersion": 1,
  "mode": "${_style}",
  "terminal": {
    "foreground": "${fg}",
    "background": "${bg}",
    "cursor": "${fg}",
    "black": "${terminal.black}",
    "red": "${terminal.red}",
    "green": "${terminal.green}",
    "yellow": "${terminal.yellow}",
    "blue": "${terminal.blue}",
    "magenta": "${terminal.magenta}",
    "cyan": "${terminal.cyan}",
    "white": "${terminal.white}",
    "brightBlack": "${terminal.black_bright}",
    "brightRed": "${terminal.red_bright}",
    "brightGreen": "${terminal.green_bright}",
    "brightYellow": "${terminal.yellow_bright}",
    "brightBlue": "${terminal.blue_bright}",
    "brightMagenta": "${terminal.magenta_bright}",
    "brightCyan": "${terminal.cyan_bright}",
    "brightWhite": "${terminal.white_bright}"
  }
}]=]

local README = [=[# Itachi Themes for Orca

- Itachi Dark (dark)
- Itachi Light (light)

Choose a theme under Settings → Appearance; its terminal colors are offered alongside it.

## Install

```bash
orca plugin install <path-to>/extras/orca
```
]=]

---@param colors ColorScheme
---@return table<string, string>
function M.generate(colors)
  local style = colors._style
  return {
    ["orca-plugin.json"] = Util.template(MANIFEST, { version = require("itachi.config").version }),
    ["README.md"] = README,
    ["themes/itachi-" .. style .. ".json"] = Util.template(THEME, colors),
    ["terminal/itachi-" .. style .. ".json"] = Util.template(TERMINAL, colors),
  }
end

return M
