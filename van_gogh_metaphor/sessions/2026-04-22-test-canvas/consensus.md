# Consensus: test-canvas

## Agreed Draft

---

# Getting Started with Claude Code

Claude Code is an AI-powered command-line tool built for software engineering tasks. It lets you interact with Claude directly from your terminal — to explain code, write and edit files, run commands, and more. This guide walks you through installing Claude Code, authenticating with your Anthropic API key, and completing your first session.

---

## Prerequisites

Before you begin, confirm the following:

- **Operating system:** macOS 12+, Linux (Ubuntu 20.04+ or equivalent), or Windows with WSL2.
- **Node.js and npm:** Node.js v18 or later is required. Verify by running `node --version`. If Node.js is not installed, download it from [nodejs.org](https://nodejs.org) before continuing.
- **Anthropic account:** You need an Anthropic account to generate an API key. If you do not have one, create one at [console.anthropic.com](https://console.anthropic.com) before the Authentication step.
- **Terminal access:** A terminal application (Terminal.app on macOS, any shell on Linux, or the WSL2 terminal on Windows).
- **Billing:** API usage is billed to your Anthropic account. You can monitor usage at [console.anthropic.com](https://console.anthropic.com).

---

## Installation

1. Open your terminal.

2. Install Claude Code globally using npm:

   ```bash
   npm install -g @anthropic-ai/claude-code
   ```

   **Linux note:** On many Linux distributions, npm's global directory is owned by root. If the command above fails with a permissions error, you have two options:

   - Run the install with `sudo` (quick fix):
     ```bash
     sudo npm install -g @anthropic-ai/claude-code
     ```
   - Install Node.js via [nvm](https://github.com/nvm-sh/nvm) instead. nvm sets up a user-owned global prefix by default, which avoids root permission issues entirely.

3. Verify the installation succeeded:

   ```bash
   claude --version
   ```

   You should see a version number printed to the terminal. If the command is not found, npm's global bin directory may not be on your `PATH`. Find the directory by running:

   ```bash
   npm config get prefix
   ```

   The global bin directory is at `$(npm config get prefix)/bin`. Add that path to your shell's configuration file (`.bashrc`, `.zshrc`, etc.), then reload it:

   ```bash
   source ~/.bashrc   # or source ~/.zshrc
   ```

---

## Authentication

Claude Code can authenticate in two ways:

- **Browser-based login:** If you run `claude` without setting an API key, the CLI will open a browser and walk you through signing in with your Anthropic account. This is the simpler path on desktop machines.
- **API key (recommended for all environments):** Works on desktop machines, remote servers, and CI environments where a browser is not available. The steps below cover this approach.

**API key setup:**

1. Log in to the Anthropic Console at [console.anthropic.com](https://console.anthropic.com).

2. Navigate to **API Keys** and create a new key. Copy the key — it will only be shown once.

3. Set the key as an environment variable in your current shell session:

   ```bash
   export ANTHROPIC_API_KEY=your-api-key-here
   ```

   Replace `your-api-key-here` with the key you copied.

4. To make the key available in every new terminal session, persist the value you just set:

   ```bash
   # For bash:
   echo "export ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY" >> ~/.bashrc

   # For zsh:
   echo "export ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY" >> ~/.zshrc
   ```

   Then reload your configuration:

   ```bash
   source ~/.bashrc   # or source ~/.zshrc
   ```

5. Confirm authentication is working:

   ```bash
   claude "Say hello."
   ```

   Claude should respond with a short greeting. If you see an authentication error, verify the variable is set correctly by running `echo $ANTHROPIC_API_KEY`.

---

## Running Your First Session

Claude Code supports two modes: a one-shot mode for single queries and an interactive REPL for multi-turn conversations.

### One-shot query

Pass your prompt directly as an argument:

```bash
claude "What does the ls command do?"
```

Expected output (example):

```
The `ls` command lists the contents of a directory. By default it shows the
files and subdirectories in the current working directory. Common flags include
`-l` for a detailed listing and `-a` to include hidden files.
```

### Interactive session

To start a multi-turn conversation:

```bash
claude
```

The CLI will start and display a prompt. (The exact startup text varies by version.) Type a message and press **Enter**. Claude will respond, and you can continue the conversation. When you are finished, type `/exit` or press **Ctrl+C**.

---

You now have Claude Code installed, authenticated, and running. From here you can explore features like asking Claude to read and explain files in your project, edit code, or run shell commands on your behalf.

---

## Rationale

### Why API key is framed as "recommended" but browser-based is presented first

Browser-based login is the lowest-friction path for desktop users and is now surfaced upfront. API key is labelled "recommended for all environments" because it works universally (including headless/CI), which is the more durable mental model for a technical documentation team to carry forward.

### Why Node.js installation is out of scope

The audience is a documentation team comfortable with CLI tools. Node.js installation is well-documented at nodejs.org and varies by OS/package manager. Walking through it would bloat the guide without serving the stated goal.

### Why fabricated output was removed from the REPL section

Showing a startup message that doesn't match what the reader sees at the exact moment they first succeed creates confusion and erodes trust. Prose description with an explicit "exact text varies by version" caveat is more durable and honest.

### Why `echo "..."` uses double quotes to expand the variable

Single-quoted `echo` writes the literal placeholder string into the config file. Double-quoted `echo` expands `$ANTHROPIC_API_KEY` to the value the reader set in the previous step, eliminating a manual substitution step that is easy to forget and fails silently.

---

## Key Decisions Made

| Decision | Rationale |
|----------|-----------|
| Scope limited to install → auth → first session | Matches stated goal; avoids feature survey |
| Browser-based auth mentioned but API key prescribed | API key works universally; browser flow surfaces for discoverability |
| Linux `sudo` + `nvm` both offered | `sudo` is the quick fix; `nvm` is the correct long-term approach |
| `npm config get prefix` for PATH troubleshooting | `npm bin -g` removed in npm v10, which ships with Node 20+ |
| No fabricated terminal output except one-shot example | Labelled "example"; substantively accurate; REPL prompt text not shown |
| Billing notice in Prerequisites | Readers should know before they start making requests |

---

## Open Questions (if any)

None. All six review challenges resolved in Round 1.

---

## Iteration History

### Round 1

**Painter's first draft** — correct structure, all commands complete, good prerequisite list. PATH troubleshooting proactively included.

**Reviewer challenges (6 total):**
- Required: `npm bin -g` deprecated; fabricated REPL/version output; literal placeholder in `echo`
- Recommended: browser-based auth path; billing notice; Linux permissions

**Painter's response** — all six accepted and implemented in revised draft.

**Reviewer verdict** — satisfied. No further iterations required.
