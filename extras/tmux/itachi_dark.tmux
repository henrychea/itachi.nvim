#!/usr/bin/env bash

# Itachi colors for Tmux

set -g mode-style "fg=#050608,bg=#C08A62"

set -g message-style "fg=#F3E8E2,bg=#5A5F6B"
set -g message-command-style "fg=#F3E8E2,bg=#5A5F6B"

set -g pane-border-style "fg=#5A5F6B"
set -g pane-active-border-style "fg=#6B5654"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#6B5654,bg=#07080B"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#050608,bg=#6B5654,bold] #S #[fg=#6B5654,bg=#07080B,nobold,nounderscore,noitalics]"
set -g status-right "#[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#6B5654,bg=#07080B] #{prefix_highlight} #[fg=#5A5F6B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#F3E8E2,bg=#5A5F6B] %Y-%m-%d  %I:%M %p #[fg=#F3E8E2,bg=#5A5F6B,nobold,nounderscore,noitalics]#[fg=#050608,bg=#6B5654,bold] #h "
if-shell '[ "$(tmux show-option -gqv \"clock-mode-style\")" == "24" ]' {
  set -g status-right "#[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#6B5654,bg=#07080B] #{prefix_highlight} #[fg=#5A5F6B,bg=#07080B,nobold,nounderscore,noitalics]#[fg=#F3E8E2,bg=#5A5F6B] %Y-%m-%d  %H:%M #[fg=#F3E8E2,bg=#5A5F6B,nobold,nounderscore,noitalics]#[fg=#050608,bg=#6B5654,bold] #h "
}

setw -g window-status-activity-style "underscore,fg=#ACA09A,bg=#07080B"
setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#ACA09A,bg=#07080B"
setw -g window-status-format "#[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#07080B,bg=#07080B,nobold,nounderscore,noitalics]"
setw -g window-status-current-format "#[fg=#07080B,bg=#5A5F6B,nobold,nounderscore,noitalics]#[fg=#F3E8E2,bg=#5A5F6B,bold] #I  #W #F #[fg=#5A5F6B,bg=#07080B,nobold,nounderscore,noitalics]"

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#C08A62]#[bg=#07080B]#[fg=#07080B]#[bg=#C08A62]"
set -g @prefix_highlight_output_suffix ""
