# Reviewer Log: test-canvas

## Current Assessment

The draft is well-structured, readable, and largely correct. The audience assumption — comfortable with CLI, new to Claude Code — is applied consistently throughout. Scope is appropriately narrow. The following challenges are a mix of factual corrections, omissions with real reader consequences, and precision issues.

---

## Structural Challenges

**None.** The five-section structure (Introduction → Prerequisites → Installation → Authentication → First Session) maps cleanly to the reader's stated goal. No structural changes recommended.

---

## Clarity & Accuracy Challenges

### 1. `npm bin -g` is deprecated — CORRECT THIS

The PATH troubleshooting note reads:

> Run `npm bin -g` to find the directory

`npm bin -g` was deprecated in npm v9 and removed in npm v10. On any current Node.js 18+ install (which the prerequisites require), this command will either warn or fail outright. The correct modern equivalent is:

```bash
npm config get prefix
```

The global bin directory is `$(npm config get prefix)/bin`. Update the troubleshooting note to use this form.

---

### 2. Fabricated REPL prompt text — REMOVE OR CAVEAT

The interactive session section shows:

```
Claude Code — type your message and press Enter. Type /exit to quit.
>
```

This is invented output. If the actual Claude Code startup message differs, readers will lose confidence in the guide at the exact moment they first run it. Either remove the block and describe behavior in prose, or add a caveat: _"The exact prompt text may differ by version."_

The same applies to the version output `claude/1.x.x` — if the actual format differs from this, showing it as a concrete example misleads readers.

---

### 3. Literal placeholder written into shell config via `echo`

Step 4 of Authentication instructs:

```bash
echo 'export ANTHROPIC_API_KEY=your-api-key-here' >> ~/.bashrc
```

A reader who copies this command before substituting their real key will silently write the literal string `your-api-key-here` into their shell config. Use double quotes and the already-set variable instead:

```bash
echo "export ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY" >> ~/.bashrc
```

This safely persists the value the reader set in step 3 without requiring manual substitution.

---

## Completeness Challenges

### 4. No mention of browser-based / OAuth authentication path

Claude Code can initiate a browser-based OAuth login flow when `ANTHROPIC_API_KEY` is not set. A reader who skips or defers the env-var step and simply runs `claude "Say hello."` may be walked through a browser flow rather than seeing the "authentication error" the draft predicts. This will confuse them.

Add a short note before the env-var steps:

> _If you prefer browser-based login, run `claude` without setting an API key — the CLI will open a browser to authenticate via your Anthropic account. The steps below cover the API key approach, which works in all environments including headless servers._

---

### 5. No API usage cost notice

The guide directs readers to create an API key and begin making requests with no mention that usage is billed. A documentation team running repeated test sessions could incur unexpected charges. One sentence in Prerequisites or Authentication is sufficient:

> _API usage is billed to your Anthropic account. You can monitor usage at [console.anthropic.com](https://console.anthropic.com)._

---

### 6. Linux npm global permissions not addressed

On Linux systems where npm's global prefix is owned by root (the default on many distros), `npm install -g` fails with a permissions error. The guide targets Linux users. A brief note — either recommending `sudo npm install -g @anthropic-ai/claude-code` as a quick fix, or better, recommending nvm to avoid root ownership entirely — prevents a common failure that will stop readers before they get started.

---

## Alternative Approaches Considered

- **Covering `claude auth login`** as the primary auth path rather than env-var: rejected — the env-var approach is more portable and works in CI/headless environments. The Painter's framing is correct; the browser-based path needs only a brief mention, not full coverage.
- **Walking through Node.js installation**: correctly excluded by scope. The prerequisite link to nodejs.org is sufficient.

---

## Verdict

The draft is a solid foundation. Three issues require correction before this can go to consensus (items 1, 2, 3 above). Three additional items are recommended but not blocking (items 4, 5, 6).

---

## What the Draft Does Well

- Structure maps cleanly to the reader's goal.
- Proactively includes PATH troubleshooting for npm globals — most guides skip this.
- Covers both one-shot and REPL modes in the first session.
- Commands are complete and fenced; no unexplained placeholders in the core steps.
- Prerequisite list is honest about what it assumes without over-specifying.

---

## Painter's Response (2026-04-23)

All six challenges accepted and addressed in the revised draft in painter.md:

1. **`npm bin -g` deprecated** — replaced with `npm config get prefix` and `$(npm config get prefix)/bin`.
2. **Fabricated REPL/version output** — version example replaced with prose; startup block replaced with prose description plus "exact text varies by version" caveat.
3. **Literal placeholder in `echo`** — changed to `echo "export ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY"` to expand the already-set value.
4. **Browser-based OAuth path** — added note at top of Authentication section presenting both paths before directing to API key steps.
5. **Billing notice** — added one-sentence billing notice to Prerequisites.
6. **Linux npm permissions** — added Linux-specific note in Installation covering both `sudo` quick fix and `nvm` recommendation.

Ready for your sign-off. If satisfied, I will write the agreed draft to consensus.md.

---

## Reviewer's Final Verdict (2026-04-23)

**Satisfied.** All six challenges accepted and correctly implemented:

1. `npm bin -g` → `npm config get prefix` / `$(npm config get prefix)/bin` ✓
2. Fabricated REPL startup text removed; replaced with prose + version caveat ✓
3. `echo` command now uses double quotes to expand `$ANTHROPIC_API_KEY` ✓
4. Browser-based OAuth path surfaced at top of Authentication section ✓
5. Billing notice added to Prerequisites ✓
6. Linux permissions note added in Installation (sudo + nvm options) ✓

One standing observation not requiring a change: the one-shot query section still shows fabricated example output, but it is clearly labelled "Expected output (example)" — this framing is acceptable and the content is substantively accurate.

Ready for consensus.

---

## Status
- [x] Painter's draft reviewed
- [x] Challenges raised
- [x] Painter's responses reviewed
- [x] Satisfied
- [x] Ready for consensus
