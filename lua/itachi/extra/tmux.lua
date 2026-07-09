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

    -- status-left
    if_shell(
      [[  set -g status-left "#[fg=${black},bg=${blue},bold] #S #[fg=${blue},bg=${bg_statusline},nobold,nounderscore,noitalics]"]],
      [[  set -g status-left "#[fg=${black},bg=${blue},bold] #S #[fg=${blue},bg=${bg_statusline},nobold,nounderscore,noitalics]"]]
    ),
    "",

    -- status-right (12h)
    if_shell(
      [[  set -g status-right "#[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${blue},bg=${bg_statusline}] #{prefix_highlight} #[fg=${fg_gutter},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${white},bg=${fg_gutter}] %Y-%m-%d  %I:%M %p #[fg=${white},bg=${fg_gutter},nobold,nounderscore,noitalics]#[fg=${black},bg=${blue},bold] #h "]],
      [[  set -g status-right "#[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${blue},bg=${bg_statusline}] #{prefix_highlight} #[fg=${fg_gutter},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${white},bg=${fg_gutter}] %Y-%m-%d  %I:%M %p #[fg=${white},bg=${fg_gutter},nobold,nounderscore,noitalics]#[fg=${black},bg=${blue},bold] #h "]]
    ),
    "",

    -- status-right (24h override)
    "if-shell '[ \"$(tmux show-option -gqv \\\"clock-mode-style\\\")\" == \"24\" ]' {",
    if_shell(
      [[  set -g status-right "#[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${blue},bg=${bg_statusline}] #{prefix_highlight} #[fg=${fg_gutter},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${white},bg=${fg_gutter}] %Y-%m-%d  %H:%M #[fg=${white},bg=${fg_gutter},nobold,nounderscore,noitalics]#[fg=${black},bg=${blue},bold] #h "]],
      [[  set -g status-right "#[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${blue},bg=${bg_statusline}] #{prefix_highlight} #[fg=${fg_gutter},bg=${bg_statusline},nobold,nounderscore,noitalics]#[fg=${white},bg=${fg_gutter}] %Y-%m-%d  %H:%M #[fg=${white},bg=${fg_gutter},nobold,nounderscore,noitalics]#[fg=${black},bg=${blue},bold] #h "]]
    ),
    "}",
    "",

    -- window-status-activity-style
    if_shell(
      [[  setw -g window-status-activity-style "underscore,fg=${fg_sidebar},bg=${bg_statusline}"]],
      [[  setw -g window-status-activity-style "underscore,fg=${fg_sidebar},bg=${bg_statusline}"]]
    ),
    "setw -g window-status-separator \"\"",
    "",

    -- window-status-style
    if_shell(
      [[  setw -g window-status-style "${none},fg=${fg_sidebar},bg=${bg_statusline}"]],
      [[  setw -g window-status-style "${none},fg=${fg_sidebar},bg=${bg_statusline}"]]
    ),
    "",

    -- window-status-format
    if_shell(
      [[  setw -g window-status-format "#[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]"]],
      [[  setw -g window-status-format "#[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=${bg_statusline},bg=${bg_statusline},nobold,nounderscore,noitalics]"]]
    ),
    "",

    -- window-status-current-format
    if_shell(
      [[  setw -g window-status-current-format "#[fg=${bg_statusline},bg=${fg_gutter},nobold,nounderscore,noitalics]#[fg=${white},bg=${fg_gutter},bold] #I  #W #F #[fg=${fg_gutter},bg=${bg_statusline},nobold,nounderscore,noitalics]"]],
      [[  setw -g window-status-current-format "#[fg=${bg_statusline},bg=${fg_gutter},nobold,nounderscore,noitalics]#[fg=${white},bg=${fg_gutter},bold] #I  #W #F #[fg=${fg_gutter},bg=${bg_statusline},nobold,nounderscore,noitalics]"]]
    ),
    "",

    -- prefix-highlight support
    "# tmux-plugins/tmux-prefix-highlight support",
    if_shell(
      [[  set -g @prefix_highlight_output_prefix "#[fg=${yellow}]#[bg=${bg_statusline}]#[fg=${bg_statusline}]#[bg=${yellow}]"]],
      [[  set -g @prefix_highlight_output_prefix "#[fg=${yellow}]#[bg=${bg_statusline}]#[fg=${bg_statusline}]#[bg=${yellow}]"]]
    ),
    util.template([[set -g @prefix_highlight_output_suffix ""]], d),
  }, "\n")

  return tmux
end

return M
