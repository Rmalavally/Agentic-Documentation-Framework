#!/bin/zsh
SESSION="vangogh-work"
SHARED_DIR="$HOME/.vangogh-shared"
PERSONAS_DIR="$SHARED_DIR/personas"
ACTIVE_DIR="$SHARED_DIR/active"

if [[ ! -d "$ACTIVE_DIR" ]]; then
  echo "No active canvas found."
  exit 1
fi

BRIEF_FILE="$ACTIVE_DIR/brief.md"
HASH_FILE="$ACTIVE_DIR/.brief.hash"
SESSION_PATH=$(readlink "$ACTIVE_DIR")
CANVAS_NAME=$(basename "$SESSION_PATH" | sed 's/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]-//')

reset_work_files() {
  > "$ACTIVE_DIR/curator.md"
  > "$ACTIVE_DIR/painter.md"
  > "$ACTIVE_DIR/reviewer.md"
  > "$ACTIVE_DIR/consensus.md"
  > "$ACTIVE_DIR/canvas.md"
  > "$ACTIVE_DIR/log.md"
}

CURRENT_HASH=$(md5 -q "$BRIEF_FILE" 2>/dev/null || shasum "$BRIEF_FILE" | awk '{print $1}')
if [[ -f "$HASH_FILE" ]]; then
  STORED_HASH=$(cat "$HASH_FILE")
  if [[ "$CURRENT_HASH" != "$STORED_HASH" ]]; then
    reset_work_files
    echo "$CURRENT_HASH" > "$HASH_FILE"
  fi
else
  echo "$CURRENT_HASH" > "$HASH_FILE"
fi

CP="Read $PERSONAS_DIR/curator.md to understand your role, then read $ACTIVE_DIR/brief.md and begin."
PP="Read $PERSONAS_DIR/painter.md to understand your role. Check $ACTIVE_DIR/curator.md for your briefing. If empty, wait 30 seconds and check again until the Curator has written your briefing, then begin."
RP="Read $PERSONAS_DIR/reviewer.md to understand your role. Check $ACTIVE_DIR/curator.md for your briefing. If empty, wait 30 seconds and check again until the Curator has written your briefing, then begin."

tmux kill-session -t $SESSION 2>/dev/null
tmux new-session -d -s $SESSION

# Create layout: pane 0 top-left, pane 2 top-right, pane 1 bottom
tmux split-window -h -t "$SESSION:0.0"
tmux split-window -v -t "$SESSION:0.0"

tmux set-option -t $SESSION allow-rename off
tmux set-window-option -t "$SESSION:0" automatic-rename off
tmux set -t $SESSION pane-border-status top
tmux set -t $SESSION pane-border-format "#[align=centre]#{?pane_active,#[fg=black bg=colour226 bold],#[fg=colour226 bg=colour235 bold]}  #{pane_title}  #[default]"
tmux set-option -t $SESSION pane-active-border-style "fg=colour226"
tmux set-option -t $SESSION pane-border-style "fg=colour238"

# Pane 0 = top-left = CURATOR
# Pane 1 = bottom-left = PAINTER
# Pane 2 = right = REVIEWER
tmux select-pane -t "$SESSION:0.0" -T "CURATOR"
tmux select-pane -t "$SESSION:0.1" -T "PAINTER"
tmux select-pane -t "$SESSION:0.2" -T "REVIEWER"

tmux send-keys -t "$SESSION:0.0" "claude" Enter
sleep 3
tmux send-keys -t "$SESSION:0.1" "claude" Enter
sleep 3
tmux send-keys -t "$SESSION:0.2" "claude" Enter
sleep 15

tmux send-keys -t "$SESSION:0.0" "$CP" Enter
sleep 2
tmux send-keys -t "$SESSION:0.1" "$PP" Enter
sleep 2
tmux send-keys -t "$SESSION:0.2" "$RP" Enter

tmux select-pane -t "$SESSION:0.0"

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
tmux new-window -t $SESSION -n "watcher"
tmux send-keys -t "$SESSION:1" "zsh \"$SCRIPT_DIR/vangogh-watcher.sh\"" Enter
tmux select-window -t "$SESSION:0"

if [[ -n "$TMUX" ]]; then
  tmux switch-client -t $SESSION
else
  tmux attach-session -t $SESSION
fi
