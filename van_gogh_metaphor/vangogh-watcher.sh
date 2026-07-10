#!/bin/zsh
SESSION="vangogh-work"
ACTIVE_DIR="$HOME/.vangogh-shared/active"
CANVAS="$ACTIVE_DIR/canvas.md"

CANVAS_NAME=$(basename $(readlink "$HOME/.vangogh-shared/active"))
ROUND=1

status() { echo "[$(date '+%H:%M:%S')] $1" }

print_status() {
  echo ""
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "  Canvas  : $CANVAS_NAME"
  echo "  Stage   : $1"
  echo "  Round   : $ROUND"
  echo "  Time    : $(date '+%H:%M:%S')"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
}

status "Watcher started — monitoring $ACTIVE_DIR"
status "Canvas: $CANVAS_NAME"
print_status "Waiting for Curator to brief agents"

finish_canvas() {
  print_status "COMPLETE — canvas.md written"
  osascript -e "display notification \"Your canvas '$CANVAS_NAME' is complete. canvas.md is ready.\" with title \"Van Gogh Docs Done\" sound name \"Glass\""
  status "Session complete. Closing in 5 seconds..."
  sleep 5
  tmux kill-session -t $SESSION
  exit 0
}

(
  while true; do
    sleep 10
    if [[ -s "$CANVAS" ]]; then finish_canvas; fi
  done
) &
POLLER_PID=$!

while true; do
fswatch -o \
  "$ACTIVE_DIR/curator.md" \
  "$ACTIVE_DIR/painter.md" \
  "$ACTIVE_DIR/reviewer.md" \
  "$ACTIVE_DIR/consensus.md" \
  "$CANVAS" | while read -r event; do

  sleep 1

  LATEST=$(ls -t \
    "$ACTIVE_DIR/curator.md" \
    "$ACTIVE_DIR/painter.md" \
    "$ACTIVE_DIR/reviewer.md" \
    "$ACTIVE_DIR/consensus.md" \
    "$CANVAS" 2>/dev/null | head -1)

  case "$LATEST" in
    *curator.md)
      print_status "Curator briefed agents — Painter drafting, Reviewer standing by"
      tmux send-keys -t "$SESSION:1.2" "Read ~/.vangogh-shared/active/curator.md — the Curator has written your briefing. Begin your draft."
      sleep 1; tmux send-keys -t "$SESSION:1.2" "" Enter; sleep 1
      tmux send-keys -t "$SESSION:1.3" "Read ~/.vangogh-shared/active/curator.md — the Curator has written your briefing. Wait for the Painter to write to painter.md, then begin your review."
      sleep 1; tmux send-keys -t "$SESSION:1.3" "" Enter
      ;;
    *painter.md)
      print_status "Round $ROUND — Painter delivered draft, Reviewer critiquing"
      tmux send-keys -t "$SESSION:1.3" "Read ~/.vangogh-shared/active/painter.md — the Painter has updated their draft. Review it and write your assessment to reviewer.md."
      sleep 1; tmux send-keys -t "$SESSION:1.3" "" Enter
      ;;
    *reviewer.md)
      ROUND=$((ROUND + 1))
      print_status "Round $ROUND — Reviewer responded, Painter addressing challenges"
      tmux send-keys -t "$SESSION:1.2" "Read ~/.vangogh-shared/active/reviewer.md — the Reviewer has updated their assessment. Respond to their challenges and update painter.md."
      sleep 1; tmux send-keys -t "$SESSION:1.2" "" Enter
      ;;
    *consensus.md)
      print_status "Consensus reached — Curator reviewing for final approval"
      tmux send-keys -t "$SESSION:1.1" "Read ~/.vangogh-shared/active/consensus.md — Painter and Reviewer have reached consensus. Assess whether the brief has been met and write the final documentation to ~/.vangogh-shared/active/canvas.md."
      sleep 1; tmux send-keys -t "$SESSION:1.1" "" Enter
      ;;
    *canvas.md)
      if [[ -s "$CANVAS" ]]; then
        kill $POLLER_PID 2>/dev/null
        finish_canvas
      fi
      ;;
  esac
done
status "fswatch exited — restarting..."
sleep 2
done
