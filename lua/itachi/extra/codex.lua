--- Codex CLI loads Sublime `.tmTheme` files from `$CODEX_HOME/themes/` and
--- names the theme after the file stem, so this is the Sublime generator.
local M = {}

M.generate = require("itachi.extra.sublime").generate

return M
