#!/bin/bash

# Shared tmux window layout for the session launchers.
# Sourced by the session launchers rather than run directly.
#
#   top (50%):    main command (claude by default)
#   bottom (50%): spare shell

# setup_window_layout <target-window> [top-command] [pane-label]
#
# Focus is left on the top pane. An empty top command leaves that pane as a
# bare shell.
setup_window_layout() {
  local target="$1"
  local top_cmd="${2-claude}"
  local label="${3:-${top_cmd:-commands}}"

  if [ -n "$top_cmd" ]; then
    tmux send-keys -t "$target" "$top_cmd" C-m
  fi
  tmux select-pane -t "$target" -T "🚀 $label"

  tmux split-window -v -p 50 -t "$target" -c "#{pane_current_path}"
  tmux select-pane -t "${target}.{bottom}" -T "💻 terminal"

  tmux select-pane -t "${target}.{top}"
}
