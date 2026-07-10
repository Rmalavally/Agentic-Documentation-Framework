# Van Gogh Documentation Framework

**Author:** rmalavally  
**Date:** 2026-04-22

---

## Overview

The Van Gogh Documentation Framework is a multi-agent AI orchestration system that enables three Claude instances to collaborate autonomously to produce documentation. The **Patron** (you) defines the documentation need and observes, intervening only when needed.

Like Van Gogh's process — bold initial strokes, obsessive refinement, radical repainting — the framework produces documentation that is not merely functional, but clear, precise, and purposeful.

---

## Core Concepts

### The Van Gogh Metaphor

Van Gogh didn't paint alone in silence. He argued with Gauguin, wrote obsessively to Theo, and revised canvases until they were right. The framework mirrors this: one agent drafts boldly, one critiques relentlessly, and a third decides when the work is done and frames it for the wall.

The final deliverable is called the **Canvas** — a clean, standalone documentation artifact ready to publish.

### The Hierarchy

```
Patron (You)
      |
      v
  Curator            ← orchestrates, evaluates, publishes
   /      \
Painter   Reviewer   ← draft and challenge until the doc is right
```

---

## The Roles

### Patron

- Defines the documentation need in `brief.md`
- Specifies audience, format, and success criteria
- Drops reference material (specs, tickets, existing docs) into `collateral/`
- Observes the session — intervenes only when needed
- Receives a desktop notification when the canvas is complete

### Curator

- Reads the Patron's brief
- Writes a documentation plan to `curator.md` — scope, format, audience, structure
- Briefs the Painter and Reviewer with clear directives
- Monitors agreement between Painter and Reviewer
- Accepts or rejects consensus and sends back for refinement if needed
- Assembles the final, clean deliverable to `canvas.md`

### Painter

- Receives the Curator's brief
- Drafts the documentation — writes clearly, chooses structure intentionally
- Documents every assumption about the audience and scope
- Responds to Reviewer challenges with justification or revision
- Co-writes the agreed draft to `consensus.md`

### Reviewer

- Reads the Curator's brief and the Painter's draft
- Challenges every significant assumption about structure, clarity, accuracy, and completeness
- Tests all instructions, code samples, and procedures for correctness
- Proposes alternative structures or approaches when the current one falls short
- Validates that the doc serves the audience — not just that it exists
- Co-writes the agreed draft to `consensus.md` when satisfied

---

## The Workflow

1. Patron writes documentation need to `brief.md`
2. Curator reads brief, writes plan and directives to `curator.md`
3. Painter drafts documentation, writes to `painter.md`
4. Reviewer challenges the draft, writes to `reviewer.md`
5. Painter responds to challenges, updates `painter.md`
6. Steps 4–5 repeat until Painter and Reviewer agree
7. Painter and Reviewer write the agreed draft to `consensus.md`
8. Curator reviews consensus — accepts or sends back for refinement
9. Curator assembles final clean deliverable in `canvas.md`
10. Patron notified via desktop notification, session closes automatically

---

## File Structure

```
~/.vangogh-shared/
  personas/                      ← static role instructions (never changes)
    curator.md
    painter.md
    reviewer.md
  sessions/                      ← one folder per canvas
    2026-04-22-canvas-name/
      brief.md                   ← Patron writes here first
      collateral/                ← reference material (specs, tickets, existing docs)
      curator.md                 ← Curator plan, directives, and status
      painter.md                 ← Painter draft and assumptions
      reviewer.md                ← Reviewer challenges and assessment
      consensus.md               ← Agreed draft and iteration history
      canvas.md                  ← Final deliverable (the output)
      log.md                     ← Running audit trail
  active/                        ← symlink pointing to current session
```

---

## Scripts

| Script | Purpose |
|---|---|
| `new-canvas.sh <name>` | Creates a new dated session folder, initializes all files, sets the active symlink |
| `vangogh-work.sh` | Launches tmux with 3 Claude agent panes and the watcher window |
| `vangogh-watcher.sh` | Monitors shared files with fswatch, auto-nudges agents on file changes, notifies Patron and closes session on completion |

---

## Session Layout

```
Window 1 — Studio
+----------------------+----------------------+
|   CURATOR            |   REVIEWER           |
|   (top left)         |   (top right)        |
+----------------------+----------------------+
|         PAINTER  (full width bottom)        |
+---------------------------------------------+

Window 2 — Watcher
Monitors file changes and auto-nudges agents
```

Active pane highlighted in yellow. Inactive panes in dark grey.

---

## The Watcher

The watcher (`vangogh-watcher.sh`) runs in a background tmux window and:

- Monitors all shared files for changes using `fswatch`
- Automatically sends the right prompt to the right agent when a file is updated
- Falls back to a 10-second polling loop if `fswatch` misses an event
- Sends a Mac desktop notification when `canvas.md` is written
- Automatically closes the tmux session after notifying the Patron

### Watcher Trigger Map

| File Changed | Action |
|---|---|
| `curator.md` | Nudges Painter and Reviewer to begin |
| `painter.md` | Nudges Reviewer to critique the draft |
| `reviewer.md` | Nudges Painter to respond to challenges |
| `consensus.md` | Nudges Curator to evaluate and finalize |
| `canvas.md` | Notifies Patron, closes session |

---

## Starting a New Canvas

```bash
# Step 1 — create a new canvas
./new-canvas.sh "my-doc-name"

# Step 2 — write your brief
code ~/.vangogh-shared/active/brief.md

# Step 3 — add collateral (optional)
cp specs.pdf tickets/ existing-doc.md \
  ~/.vangogh-shared/active/collateral/

# Step 4 — launch the session
./vangogh-work.sh

# Step 5 — wait for desktop notification
# Step 6 — read the result
code ~/.vangogh-shared/active/canvas.md
```

---

## Switching Between Canvases

Each canvas lives in its own dated folder. To resume a previous canvas or switch workstreams:

```bash
ln -sfn ~/.vangogh-shared/sessions/2026-04-22-other-doc ~/.vangogh-shared/active
./vangogh-work.sh
```

---

## What to Put in brief.md

The brief is the only input the Patron provides. A good brief answers:

- **What** — what type of document (tutorial, reference, runbook, changelog, ADR, API guide)
- **Who** — the audience and their assumed knowledge level
- **Why** — what the reader should be able to do after reading it
- **Source material** — what collateral files exist and what each contains
- **Constraints** — style guide, word limit, output format (Markdown, RST, MDX), any sections that must be included

---

## Design Principles

- **Role separation** — Curator plans, Painter writes, Reviewer challenges. No overlap.
- **File-based communication** — all agent output is written to markdown files, creating a full audit trail
- **Audience-first validation** — the Reviewer's primary question is always *"does this serve the reader?"* not *"is this technically present?"*
- **Assumption transparency** — the Painter must document every assumption about audience, scope, and format, so the Reviewer can challenge them
- **Clean final output** — `canvas.md` contains only the deliverable: no deliberation, no reasoning notes, no version history
- **Isolated workstreams** — each canvas is self-contained in its own folder and can be resumed at any time
- **Resilient automation** — the watcher uses both fswatch and a polling loop to guarantee completion detection
