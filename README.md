# Autonomous Cofounders

> **Stop writing code. Start directing a team.** 

You are a solo founder. Your biggest bottleneck isn't your tech stack—it's *you*. You are spending 80% of your time hunting down edge cases, fixing syntax errors, and fighting UI bugs instead of actually building your product. 

**Autonomous Cofounders** is a 1-click installation that transforms your local Antigravity CLI into a full-scale engineering department. It strips you of your "junior developer" duties and promotes you to Spec Architect. 

You write the spec. The team builds the app.

---

## The Team

This repository injects a strict, gated, multi-agent architecture into your system. When you ask for a feature, work is automatically routed through 5 specialized autonomous agents:

1. **UI/UX Designer:** Reads your spec, researches competitors, and generates user flows and markdown wireframes *before* any code is touched.
2. **Principal Engineer:** Audits your architecture. It will actively push back and reject your specs if your design is overly complex or unmaintainable. 
3. **Developer:** The only agent allowed to write application code. It implements the spec exactly as written—no hallucinated libraries, no scope creep.
4. **QA Engineer:** The Gatekeeper. It executes your code in headless mode, actively hunts for edge cases, and blocks the release if things break. 
5. **Code Reviewer:** A read-only adversarial attacker. It maps the call chains and hunts for logic flaws in the diffs before they ship.

## 1-Click Installation

You don't need to clone this repo manually. Run a single command to install the framework directly into your global config directory.

**Windows (PowerShell):**
```powershell
Invoke-Expression (Invoke-RestMethod -Uri "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/main/install.ps1")
```

**Mac / Linux (Bash):**
```bash
curl -sL "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/main/install.sh" | bash
```
*(Note: Replace `Ravi25898` with your GitHub username once published!)*

## How it Works in Practice

*   **The Standup:** Every time you open your project, the Lead Agent runs a daily standup, checking your `TEAM/TICKETS.md` tracker to tell you what's blocked and what's next.
*   **The Triage:** Tell the system what you want to build. It automatically classifies it as `TRIVIAL`, `STANDARD`, or `MAJOR` and spawns the right agents for the job.
*   **The Audit Trail:** Every ticket, every QA verdict, and every code review finding is permanently logged in a Git-tracked markdown file next to your code. No Jira required.

Stop building alone. [Read the full system philosophy here](STARTUP_TEAM_DOCS.md) and install your new cofounders today.
