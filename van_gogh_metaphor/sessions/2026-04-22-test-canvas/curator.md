# Curator Log: test-canvas

## Documentation Plan

**Document type:** How-to guide
**Format:** Markdown, conventional tone, no word limit

**Target audience:** Documentation team members who are new to Claude Code. Assume comfort with technical writing and basic command-line usage, but no prior knowledge of Claude Code, its installation process, or Anthropic authentication workflows.

**Structure:**
1. **Introduction** — what Claude Code is and what this guide covers
2. **Prerequisites** — OS/environment requirements and what to have ready before starting
3. **Installation** — step-by-step instructions to install the Claude Code CLI
4. **Authentication** — how to obtain credentials and authenticate the CLI
5. **Running your first session** — launching Claude Code and completing a minimal working interaction

**Must include for success criteria:**
- Complete, ordered installation steps with exact commands
- Authentication steps including where to obtain an API key or credentials
- A concrete first-session example: what to type, what to expect in response
- Clear prerequisites so the reader knows whether they are ready to start
- No assumed prior knowledge of Claude Code or Anthropic products

**Style and constraint requirements:**
- All commands in fenced code blocks
- Numbered steps for all procedural sequences
- Conventional (professional, direct, jargon-free) tone
- Self-contained — the reader must be able to complete the guide without any external reference

---

## Briefing to Painter

Draft a how-to guide titled **"Getting Started with Claude Code"** for documentation team members who have never used Claude Code before. The guide must be fully self-contained: a reader following it step by step, with no background, should reach a working Claude Code session by the end.

Draft the sections in this order and complete each before moving to the next:

1. **Introduction** — One short paragraph explaining what Claude Code is (an AI-powered CLI for software engineering tasks) and what this guide will walk the reader through.

2. **Prerequisites** — A brief bulleted list. Cover: supported operating systems, any required software (Node.js/npm or equivalent), and any account or credential requirements the reader should sort out before installing.

3. **Installation** — Numbered steps with the exact commands to install Claude Code. Use fenced code blocks for every command. Include any post-install verification step (e.g., checking the version).

4. **Authentication** — Numbered steps covering: where to get an API key or credentials, how to supply them to the CLI (environment variable, config command, or interactive prompt — whichever applies), and how to confirm authentication succeeded.

5. **Running your first session** — Numbered steps showing how to launch Claude Code and run a simple, concrete first interaction (e.g., asking it to explain a file or answer a question). Show example input and expected output so the reader knows what success looks like.

Formatting rules:
- All shell commands in fenced code blocks
- Numbered steps for every procedure
- Conventional, direct tone — no marketing language, no unexplained jargon
- Do not add sections beyond the five listed above

---

## Briefing to Reviewer

Evaluate the Painter's draft against one primary test: **could a documentation team member who has never used Claude Code follow this guide to a working session without any outside help?**

Work through each section and check:

- **Introduction:** Does it clearly set expectations for what the guide covers?
- **Prerequisites:** Are they complete? Would a reader know everything they need to prepare before step 1?
- **Installation:** Are all steps present and in the correct order? Are commands accurate and in code blocks? Is there a verification step?
- **Authentication:** Is the full flow covered — where to get credentials, how to supply them, how to confirm success? Are there any gaps that would leave a reader stuck?
- **First session:** Is the example concrete and runnable? Does it show expected output so the reader recognizes success?
- **Overall:** Any assumed knowledge, missing steps, ambiguous instructions, or tone inconsistencies?

Flag any item that would cause a new user to stop and search for help outside the document. Note what is correct and what needs revision. Be specific — name the section and the exact issue.

---

## Status
- [x] Brief received from Patron
- [x] Documentation plan written
- [x] Painter briefed
- [x] Reviewer briefed
- [x] Awaiting consensus
- [x] Consensus reviewed
- [x] Canvas delivered to Patron
