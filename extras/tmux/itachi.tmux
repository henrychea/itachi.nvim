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
  set -g status-left "#[fg=#050608,bg=#6B5654,bold] #S #[fg=#6B5654,bg=#07080B,nobold,nounderscore,noitalics]"
} {
  set -g status-left "#[fg=#1A1512,bg=#5A6A7A,bold] #S #[fg=#5A6A7A,bg=#EAE3DC,nobold,nounderscore,noitalics]"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g status-right "#[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#6B5654,bg=#07080B] #{prefix_highlight} #[fg=#5A5F6B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#F3E8E2,bg=#5A5F6B] %Y-%m-%d  %I:%M %p #[fg=#F3E8E2,bg=#5A5F6B,nobold,nounderscore,noitalics]#[fg=#050608,bg=#6B5654,bold] #h "
} {
  set -g status-right "#[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#5A6A7A,bg=#EAE3DC] #{prefix_highlight} #[fg=#B0A8A0,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#FDF8F3,bg=#B0A8A0] %Y-%m-%d  %I:%M %p #[fg=#FDF8F3,bg=#B0A8A0,nobold,nounderscore,noitalics]#[fg=#1A1512,bg=#5A6A7A,bold] #h "
}

if-shell '[ "$(tmux show-option -gqv \"clock-mode-style\")" == "24" ]' {
if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g status-right "#[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#6B5654,bg=#07080B] #{prefix_highlight} #[fg=#5A5F6B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#F3E8E2,bg=#5A5F6B] %Y-%m-%d  %H:%M #[fg=#F3E8E2,bg=#5A5F6B,nobold,nounderscore,noitalics]#[fg=#050608,bg=#6B5654,bold] #h "
} {
  set -g status-right "#[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#5A6A7A,bg=#EAE3DC] #{prefix_highlight} #[fg=#B0A8A0,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#FDF8F3,bg=#B0A8A0] %Y-%m-%d  %H:%M #[fg=#FDF8F3,bg=#B0A8A0,nobold,nounderscore,noitalics]#[fg=#1A1512,bg=#5A6A7A,bold] #h "
}
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-activity-style "underscore,fg=#ACA09A,bg=#07080B"
} {
  setw -g window-status-activity-style "underscore,fg=#6B5F58,bg=#EAE3DC"
}
setw -g window-status-separator ""

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-style "NONE,fg=#ACA09A,bg=#07080B"
} {
  setw -g window-status-style "NONE,fg=#6B5F58,bg=#EAE3DC"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-format "#[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]"
} {
  setw -g window-status-format "#[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]"
}

if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  setw -g window-status-current-format "#[fg=#07080B,bg=#5A5F6B,nobold,nounderscore,noitalics]#[fg=#F3E8E2,bg=#5A5F6B,bold] #I  #W #F #[fg=#5A5F6B,bg=#07080B,nobold,nounderscore,noitalics]"
} {
  setw -g window-status-current-format "#[fg=#EAE3DC,bg=#B0A8A0,nobold,nounderscore,noitalics]#[fg=#FDF8F3,bg=#B0A8A0,bold] #I  #W #F #[fg=#B0A8A0,bg=#EAE3DC,nobold,nounderscore,noitalics]"
}

# tmux-plugins/tmux-prefix-highlight support
if-shell '[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" = "Dark" ]' {
  set -g @prefix_highlight_output_prefix "#[fg=#C08A62]#[bg=#07080B]#[fg=#07080B]#[bg=#C08A62]"
} {
  set -g @prefix_highlight_output_prefix "#[fg=#B08060]#[bg=#EAE3DC]#[fg=#EAE3DC]#[bg=#B08060]"
}
set -g @prefix_highlight_output_suffix ""