#!/usr/bin/env bash

# Itachi colors for Tmux

set -g mode-style "fg=#1A1512,bg=#B08060"

set -g message-style "fg=#FDF8F3,bg=#B0A8A0"
set -g message-command-style "fg=#FDF8F3,bg=#B0A8A0"

set -g pane-border-style "fg=#B0A8A0"
set -g pane-active-border-style "fg=#5A6A7A"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#5A6A7A,bg=#EAE3DC"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#1A1512,bg=#5A6A7A,bold] #S #[fg=#5A6A7A,bg=#EAE3DC,nobold,nounderscore,noitalics]"
set -g status-right "#[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#5A6A7A,bg=#EAE3DC] #{prefix_highlight} #[fg=#B0A8A0,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#FDF8F3,bg=#B0A8A0] %Y-%m-%d  %I:%M %p #[fg=#FDF8F3,bg=#B0A8A0,nobold,nounderscore,noitalics]#[fg=#1A1512,bg=#5A6A7A,bold] #h "
if-shell '[ "$(tmux show-option -gqv \"clock-mode-style\")" == "24" ]' {
  set -g status-right "#[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#5A6A7A,bg=#EAE3DC] #{prefix_highlight} #[fg=#B0A8A0,bg=#EAE3DC,nobold,nounderscore,noitalics]#[fg=#FDF8F3,bg=#B0A8A0] %Y-%m-%d  %H:%M #[fg=#FDF8F3,bg=#B0A8A0,nobold,nounderscore,noitalics]#[fg=#1A1512,bg=#5A6A7A,bold] #h "
}

setw -g window-status-activity-style "underscore,fg=#6B5F58,bg=#EAE3DC"
setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#6B5F58,bg=#EAE3DC"
setw -g window-status-format "#[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#EAE3DC,bg=#EAE3DC,nobold,nounderscore,noitalics]"
setw -g window-status-current-format "#[fg=#EAE3DC,bg=#B0A8A0,nobold,nounderscore,noitalics]#[fg=#FDF8F3,bg=#B0A8A0,bold] #I  #W #F #[fg=#B0A8A0,bg=#EAE3DC,nobold,nounderscore,noitalics]"

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#B08060]#[bg=#EAE3DC]#[fg=#EAE3DC]#[bg=#B08060]"
set -g @prefix_highlight_output_suffix ""
