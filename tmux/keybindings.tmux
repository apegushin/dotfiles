unbind-key -n C-a
set -g prefix ^A
set -g prefix2 ^A
set -g mouse off
bind a send-prefix
bind-key -n M-l select-pane -R
bind-key -n M-h select-pane -L
bind-key -n M-j select-pane -D
bind-key -n M-k select-pane -U
