#!/usr/bin/env bash

# Itachi colors for Tmux (auto light/dark via macOS appearance)

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g mode-style "fg=#050608,bg=#C08A62"
} {
  set -g mode-style "fg=#1A1512,bg=#B08060"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g message-style "fg=#F3E8E2,bg=#5A5F6B"
  set -g message-command-style "fg=#F3E8E2,bg=#5A5F6B"
} {
  set -g message-style "fg=#FDF8F3,bg=#B0A8A0"
  set -g message-command-style "fg=#FDF8F3,bg=#B0A8A0"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g pane-border-style "fg=#5A5F6B"
  set -g pane-active-border-style "fg=#6B5654"
} {
  set -g pane-border-style "fg=#B0A8A0"
  set -g pane-active-border-style "fg=#5A6A7A"
}

set -g status "on"
set -g status-justify "left"

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g status-style "fg=#6B5654,bg=#07080B"
} {
  set -g status-style "fg=#5A6A7A,bg=#EAE3DC"
}

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g status-left "#[fg=#6B5654,bold]#S #[fg=#5A5F6B,nobold]|#[default] "
} {
  set -g status-left "#[fg=#5A6A7A,bold]#S #[fg=#B0A8A0,nobold]|#[default] "
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g status-right "#{prefix_highlight}#[fg=#F3E8E2] %H:%M"
} {
  set -g status-right "#{prefix_highlight}#[fg=#FDF8F3] %H:%M"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-activity-style "underscore,fg=#F3E8E2"
} {
  setw -g window-status-activity-style "underscore,fg=#FDF8F3"
}
setw -g window-status-separator ""

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-style "NONE,fg=#ACA09A,bg=#07080B"
} {
  setw -g window-status-style "NONE,fg=#6B5F58,bg=#EAE3DC"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-format "#I #W #F "
} {
  setw -g window-status-format "#I #W #F "
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-current-format "#[fg=#F3E8E2,bold]#I #W #F #[default]"
} {
  setw -g window-status-current-format "#[fg=#FDF8F3,bold]#I #W #F #[default]"
}

# tmux-plugins/tmux-prefix-highlight support (text-only, no glyphs)
if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g @prefix_highlight_fg "#C08A62"
  set -g @prefix_highlight_bg "#07080B"
} {
  set -g @prefix_highlight_fg "#B08060"
  set -g @prefix_highlight_bg "#EAE3DC"
}
set -g @prefix_highlight_output_prefix ""
set -g @prefix_highlight_output_suffix ""