#!/bin/zsh
# new-canvas.sh
# Creates a new Van Gogh documentation canvas (workstream) and sets it as active

SHARED_DIR="$HOME/.vangogh-shared"
SESSIONS_DIR="$SHARED_DIR/sessions"
PERSONAS_DIR="$SHARED_DIR/personas"

if [[ -z "$1" ]]; then
  echo "Usage: ./new-canvas.sh <canvas-name>"
  echo "Example: ./new-canvas.sh api-authentication-guide"
  exit 1
fi

NAME=$(echo "$1" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
DATE=$(date +%Y-%m-%d)
SESSION_NAME="${DATE}-${NAME}"
SESSION_DIR="$SESSIONS_DIR/$SESSION_NAME"

if [[ -d "$SESSION_DIR" ]]; then
  echo "Canvas '$SESSION_NAME' already exists."
  echo "To resume it: ln -sfn $SESSION_DIR $SHARED_DIR/active"
  exit 1
fi

mkdir -p "$SESSION_DIR/collateral"
mkdir -p "$PERSONAS_DIR"

echo "Creating canvas: $SESSION_NAME"

cat > "$SESSION_DIR/brief.md" <<EOF
# Brief: $NAME
Date: $DATE

## Document Type
<!-- What kind of document is this?
     Examples: tutorial, how-to guide, reference, runbook, ADR, API guide,
     release notes, changelog, conceptual overview, troubleshooting guide -->

## Audience
<!-- Who will read this? What do they already know? -->

## Goal
<!-- What should the reader be able to DO after reading this doc? -->

## Collateral
<!-- List reference files dropped into $SESSION_DIR/collateral/ -->

## Format & Constraints
<!-- Output format, style guide, word limit, required sections, tone -->

## Success Criteria
<!-- What does done look like? -->
EOF

cat > "$SESSION_DIR/curator.md" <<EOF
# Curator Log: $NAME

## Documentation Plan

## Briefing to Painter

## Briefing to Reviewer

## Status
- [ ] Brief received from Patron
- [ ] Documentation plan written
- [ ] Painter briefed
- [ ] Reviewer briefed
- [ ] Awaiting consensus
- [ ] Consensus reviewed
- [ ] Canvas delivered to Patron
EOF

cat > "$SESSION_DIR/painter.md" <<EOF
# Painter Log: $NAME

## Current Task

## Structure & Approach

## Audience Assumptions

## Draft

## Response to Reviewer

## Status
- [ ] Brief received from Curator
- [ ] Structure decided
- [ ] First draft complete
- [ ] Responding to Reviewer
- [ ] Ready for consensus
EOF

cat > "$SESSION_DIR/reviewer.md" <<EOF
# Reviewer Log: $NAME

## Current Assessment

## Structural Challenges

## Clarity & Accuracy Challenges

## Completeness Challenges

## Alternative Approaches Considered

## Verdict

## Status
- [ ] Painter's draft reviewed
- [ ] Challenges raised
- [ ] Painter's responses reviewed
- [ ] Satisfied / Not satisfied
- [ ] Ready for consensus
EOF

cat > "$SESSION_DIR/consensus.md" <<EOF
# Consensus: $NAME

## Agreed Draft

## Rationale

## Key Decisions Made

## Open Questions (if any)

## Iteration History

### Round 1
EOF

touch "$SESSION_DIR/canvas.md"

cat > "$SESSION_DIR/log.md" <<EOF
# Session Log: $NAME
Date: $DATE

---
EOF

ln -sfn "$SESSION_DIR" "$SHARED_DIR/active"

echo ""
echo "Canvas ready: $SESSION_NAME"
echo "Location: $SESSION_DIR"
echo "Active symlink: $SHARED_DIR/active -> $SESSION_DIR"
echo ""
echo "Next steps:"
echo "  1. Edit your brief:       nano $SHARED_DIR/active/brief.md"
echo "  2. Add collateral (opt):  cp <files> $SESSION_DIR/collateral/"
echo "  3. Launch session:        ./vangogh-work.sh"
