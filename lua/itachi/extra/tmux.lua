local util = require("itachi.util")

local M = {}

---@param _ ColorScheme -- ignored; we load both palettes directly
function M.generate(_)
  local dark = require("itachi.colors.dark")
  local light = require("itachi.colors.light")

  -- Resolve derived color properties for each palette
  local function resolve(palette)
    return {
      black = palette.black,
      yellow = palette.yellow,
      white = palette.white,
      fg_gutter = palette.fg_gutter,
      blue = palette.blue,
      bg_statusline = palette.bg_dark,
      fg_sidebar = palette.fg_dark,
      none = "NONE",
    }
  end

  local d = resolve(dark)
  local l = resolve(light)

  -- Helper: emit an if-shell block that applies different values for dark/light
  local function if_shell(dark_tmpl, light_tmpl)
    return 'if-shell \'[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]\' {\n'
      .. util.template(dark_tmpl, d)
      .. "\n} {\n"
      .. util.template(light_tmpl, l)
      .. "\n}"
  end

  local tmux = table.concat({
    "#!/usr/bin/env bash",
    "",
    "# Itachi colors for Tmux (auto light/dark via macOS appearance)",
    "",

    -- mode-style
    if_shell(
      [[  set -g mode-style "fg=${black},bg=${yellow}"]],
      [[  set -g mode-style "fg=${black},bg=${yellow}"]]
    ),
    "",

    -- message-style
    if_shell(
      [[  set -g message-style "fg=${white},bg=${fg_gutter}"
  set -g message-command-style "fg=${white},bg=${fg_gutter}"]],
      [[  set -g message-style "fg=${white},bg=${fg_gutter}"
  set -g message-command-style "fg=${white},bg=${fg_gutter}"]]
    ),
    "",

    -- pane-border
    if_shell(
      [[  set -g pane-border-style "fg=${fg_gutter}"
  set -g pane-active-border-style "fg=${blue}"]],
      [[  set -g pane-border-style "fg=${fg_gutter}"
  set -g pane-active-border-style "fg=${blue}"]]
    ),
    "",

    -- status base
    "set -g status \"on\"",
    "set -g status-justify \"left\"",
    "",

    -- status-style
    if_shell(
      [[  set -g status-style "fg=${blue},bg=${bg_statusline}"]],
      [[  set -g status-style "fg=${blue},bg=${bg_statusline}"]]
    ),
    "",

    "set -g status-left-length \"100\"",
    "set -g status-right-length \"100\"",
    "",

    -- status-left/right style
    util.template([[set -g status-left-style ${none}]], d),
    util.template([[set -g status-right-style ${none}]], d),
    "",

    -- status-left (flat blocks, no powerline separators)
    if_shell(
      [[  set -g status-left "#[fg=${blue},bold]#S #[fg=${fg_gutter},nobold]|#[default] "]],
      [[  set -g status-left "#[fg=${blue},bold]#S #[fg=${fg_gutter},nobold]|#[default] "]]
    ),
    "",

    -- status-right: 24h clock only. Date and hostname are dropped so the
    -- bar stays short enough to read when the terminal is narrow.
    if_shell(
      [[  set -g status-right "#{prefix_highlight}#[fg=${white}] %H:%M"]],
      [[  set -g status-right "#{prefix_highlight}#[fg=${white}] %H:%M"]]
    ),
    "",

    -- window-status-activity-style
    if_shell(
      [[  setw -g window-status-activity-style "underscore,fg=${white}"]],
      [[  setw -g window-status-activity-style "underscore,fg=${white}"]]
    ),
    "setw -g window-status-separator \"\"",
    "",

    -- window-status-style
    if_shell(
      [[  setw -g window-status-style "${none},fg=${fg_sidebar},bg=${bg_statusline}"]],
      [[  setw -g window-status-style "${none},fg=${fg_sidebar},bg=${bg_statusline}"]]
    ),
    "",

    -- window-status-format (no separator glyphs; blocks butt up flat)
    if_shell(
      [[  setw -g window-status-format "#I #W #F "]],
      [[  setw -g window-status-format "#I #W #F "]]
    ),
    "",

    -- window-status-current-format
    if_shell(
      [[  setw -g window-status-current-format "#[fg=${white},bold]#I #W #F #[default]"]],
      [[  setw -g window-status-current-format "#[fg=${white},bold]#I #W #F #[default]"]]
    ),
    "",

    -- prefix-highlight support
    "# tmux-plugins/tmux-prefix-highlight support (text-only, no glyphs)",
    if_shell(
      [[  set -g @prefix_highlight_fg "${yellow}"
  set -g @prefix_highlight_bg "${bg_statusline}"]],
      [[  set -g @prefix_highlight_fg "${yellow}"
  set -g @prefix_highlight_bg "${bg_statusline}"]]
    ),
    "set -g @prefix_highlight_output_prefix \"\"",
    "set -g @prefix_highlight_output_suffix \"\"",
  }, "\n")

  return tmux
end

return M
