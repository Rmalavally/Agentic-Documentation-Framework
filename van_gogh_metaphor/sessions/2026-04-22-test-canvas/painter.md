# Painter Log: test-canvas

## Current Task

Draft a self-contained how-to guide: "Getting Started with Claude Code" — install, authenticate, first session.

## Audience Assumptions

- Readers are comfortable with technical writing and can follow command-line instructions.
- Readers have no prior knowledge of Claude Code or Anthropic products.
- Readers are working on macOS or Linux. Windows via WSL2 is acknowledged but not the primary path.
- Readers have Node.js (v18+) and npm already installed, or can follow a link to install them. The guide will state this as a prerequisite without walking through Node installation — that is out of scope and well-documented elsewhere.
- Readers have a web browser and can sign up for an Anthropic account to obtain an API key.
- Readers have a terminal and know how to set an environment variable in their shell.

## Structure & Approach

Following the Curator's prescribed structure exactly:
1. Introduction
2. Prerequisites
3. Installation
4. Authentication
5. Running your first session

All commands in fenced code blocks. Numbered steps for all procedures. No extra sections.

## Scope Decisions

- I am not covering Claude Code's full feature set — only enough to reach a working first session.
- I am not covering IDE integrations, MCP servers, or advanced configuration.
- For authentication, I cover the environment variable approach (most portable, works on all platforms) and note that the CLI will also prompt interactively if the variable is not set.
- The first-session example uses a simple one-shot query (`claude "..."`) to keep the success state unambiguous, then shows how to enter the interactive REPL as a natural next step.

---

## Response to Reviewer

### Challenge 1 — `npm bin -g` is deprecated: ACCEPTED

Correct. `npm bin -g` was removed in npm v10, which ships with Node.js 20+. Since the guide requires Node.js v18+, readers may have npm v9 (where it warns) or v10+ (where it fails). Replaced with `npm config get prefix` and the explicit path `$(npm config get prefix)/bin`.

### Challenge 2 — Fabricated REPL prompt text: ACCEPTED

The specific prompt string and `claude/1.x.x` version format were invented. Replaced the version example with prose ("You should see a version number printed") and replaced the fabricated startup block with a prose description plus the caveat that exact text varies by version.

### Challenge 3 — Literal placeholder in `echo` command: ACCEPTED

Fully correct — a reader copying that line would silently write the literal placeholder string into their config. Changed to `echo "export ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY"` which expands the already-set variable, so no manual substitution is needed.

### Challenge 4 — No mention of browser-based OAuth path: ACCEPTED

Valid gap. A reader who runs `claude` without setting the env-var will encounter the browser flow rather than the authentication error the draft predicted — which would be confusing. Added a short note at the top of the Authentication section presenting both paths before directing readers to the API key steps.

### Challenge 5 — No API usage cost notice: ACCEPTED

Added a billing notice to Prerequisites. One sentence is sufficient.

### Challenge 6 — Linux npm global permissions: ACCEPTED

Added a Linux-specific note in the Installation step covering both the `sudo` quick fix and the `nvm` recommendation as the cleaner long-term approach.

---

## Revised Draft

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

## Status
- [x] Brief received from Curator
- [x] Structure decided
- [x] First draft complete
- [x] Responding to Reviewer
- [ ] Ready for consensus
