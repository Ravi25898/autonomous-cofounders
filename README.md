# Autonomous Cofounders

> **Stop writing code. Start directing a team.**

You are a solo founder. Your biggest bottleneck isn't your tech stack—it's *you*. You are spending 80% of your time hunting down edge cases, fixing syntax errors, and fighting UI bugs instead of actually building your product.

**Autonomous Cofounders** is a 1-click installation that transforms your local AI coding CLI into a full-scale engineering department. It strips you of your "junior developer" duties and promotes you to Spec Architect.

You write the spec. The team builds the app.

---

## The Team

This repository injects a strict, gated, multi-agent architecture into your system. When you ask for a feature, work is automatically routed through 5 specialized autonomous agents:

1. **UI/UX Designer:** Reads your spec, researches competitors, and generates user flows and markdown wireframes *before* any code is touched.
2. **Principal Engineer:** Audits your architecture. It will actively push back and reject your specs if your design is overly complex or unmaintainable.
3. **Developer:** The only agent allowed to write application code. It implements the spec exactly as written—no hallucinated libraries, no scope creep.
4. **QA Engineer:** The Gatekeeper. It executes your code in headless mode, actively hunts for edge cases, and blocks the release if things break.
5. **Code Reviewer:** A read-only adversarial attacker. It maps the call chains and hunts for logic flaws in the diffs before they ship.

The same team, same tickets, same gates — packaged for two different engines. Pick the one you run.

## Choose Your Engine

|  | [Claude Code](claude-code/) | [Antigravity](antigravity/) |
|---|---|---|
| Installs into | `~/.claude/` | `~/.gemini/config/` |
| Protocol file | `TEAM_PROTOCOL.md` (imported into `CLAUDE.md`) | `AGENTS.md` |
| Agent format | `agents/*.md` (frontmatter + prompt) | `plugins/startup-team/agents/*/SKILL.md` |
| Full docs | [`claude-code/TEAM_DOCUMENTATION.md`](claude-code/TEAM_DOCUMENTATION.md) | [`antigravity/STARTUP_TEAM_DOCS.md`](antigravity/STARTUP_TEAM_DOCS.md) |

### Claude Code — 1-Click Installation

**Windows (PowerShell):**
```powershell
Invoke-Expression (Invoke-RestMethod -Uri "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/install-claude-code.ps1")
```

**Mac / Linux (Bash):**
```bash
curl -sL "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/install-claude-code.sh" | bash
```

The installer drops `TEAM_PROTOCOL.md` and the five agent files into `~/.claude/`, then appends a single `@~/.claude/TEAM_PROTOCOL.md` import line to your `~/.claude/CLAUDE.md` — only if it isn't already there. It never overwrites your existing `CLAUDE.md` content.

### Antigravity — 1-Click Installation

**Windows (PowerShell):**
```powershell
Invoke-Expression (Invoke-RestMethod -Uri "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/install-antigravity.ps1")
```

**Mac / Linux (Bash):**
```bash
curl -sL "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/install-antigravity.sh" | bash
```

The installer drops `AGENTS.md` and the `startup-team` plugin directly into `~/.gemini/config/`.

*(Note: Replace `Ravi25898` with your GitHub username if you fork this.)*

## How it Works in Practice

*   **The Standup:** Every time you open your project, the Lead Agent runs a standup, checking your `TEAM/TICKETS.md` tracker to tell you what's blocked and what's next.
*   **The Triage:** Tell the system what you want to build. It automatically classifies it as `TRIVIAL`, `STANDARD`, or `MAJOR` and spawns the right agents for the job.
*   **The Audit Trail:** Every ticket, every QA verdict, and every code review finding is permanently logged in a Git-tracked markdown file next to your code. No Jira required.

Stop building alone. Read the full system philosophy for your engine of choice above, and install your new cofounders today.
