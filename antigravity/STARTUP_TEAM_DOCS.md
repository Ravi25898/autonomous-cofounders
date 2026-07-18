# AI Agent Team — Documentation

**What this file is:** the complete explanation of the agent-team system installed under `C:\Users\raviv\.gemini\config\` on 2026-07-08 — what each file does, why it was designed that way, and how to use, maintain, or explain it without access to the conversation that created it.

---

## 1. The idea in one paragraph

This is a six-role "startup team" for Antigravity that works identically in every project on this machine (MQL5 trading EAs, Flutter apps, Python tools, university work). The main Antigravity session acts as the team lead ("Spec Architect"); five subagents — developer, qa-engineer, code-reviewer, principal-engineer, ui-ux-designer — are spawned for their specialist steps via the `startup-team` plugin. Work flows through tickets with approval gates, and everything is audited in a per-project `TEAM/TICKETS.md` file that is committed to git alongside the code.

## 2. The two problems this system was built to solve

The design is not generic — it targets two failure patterns observed across this account's real sessions:

1. **Agents claiming work was done when it wasn't.** ("Are you sure all changes were applied? Give me proof.") Every rule that demands raw command output, diffs, verdict lines, and bans phrases like "looks good" exists because of this.
2. **Agents jumping to code before the design was agreed.** The user's workflow is PRD-first, always. The spec-first rule and the principal-engineer's spec review exist because of this.

If you ever modify these files, protect those two properties above all else. Everything else is negotiable.

## 3. Key design decisions (the "why it is like this")

**Why the PM/lead is NOT a subagent.**
The main session you type into already reads your request, breaks it down, delegates, and integrates results — it *is* the project manager. A separate PM subagent would add a "telephone game": you → lead → PM → developer, with context lost and tokens paid at every hop. So the PM role is written as standing orders in the global `AGENTS.md` instead of an agent file.

**Why identities are SOPs, not personas.**
Agents have no memory, learning, or continuity. Each spawn is born cold, reads its `.md` file, works, and dies. The file is the entire brain. Backstory ("you are a senior engineer with 12 years of experience...") does not improve output; enforceable rules, scope limits, and mandatory report formats do. That is why the files read like procedures, not LinkedIn profiles.

**Why there is only ONE developer for all languages.**
The alternative (mql5-dev, flutter-dev, python-dev...) multiplies files without adding discipline. Identity = discipline (scope control, honest reporting); domain knowledge lives in short "Domain rules" sections. If one domain's rules outgrow the file, extract them into a skill — do not create a second developer.

**Why the QA engineer and code-reviewer are separate from the developer.**
Separated context is the entire value of a multi-agent team: the QA agent genuinely does not know what the developer intended, so it cannot rationalize a bug as "probably fine." Same reason human companies separate these roles.

**Why the code-reviewer is forbidden from fixing code.**
A reviewer who edits code starts defending it instead of attacking it. Fixes always go back to the developer. In Antigravity, we enforce this physically by setting `enable_write_tools = false` for the Code Reviewer.

**Why the reviewer must self-verify findings and is capped at 10.**
Cold-context reviewers produce plausible false positives. A false finding is expensive: it triggers a pointless developer fix loop. Forcing the reviewer to try to disprove its own findings, and capping the count, keeps the signal-to-noise usable.

**Why code-reviewer vs principal-engineer are split by ALTITUDE.**
They would otherwise overlap. The split: code-reviewer attacks *diffs* (does this change break?), principal-engineer attacks *structure* (is this the right design at all?). The principal is the most expensive agent and is restricted to MAJOR work and on-demand audits — if it ran on every task, the system would be bureaucracy.

**Why the protocol lives in global AGENTS.md and not in a skill.**
A skill loads only when invoked — discipline would become opt-in, and the whole point is enforcement when nobody remembers to ask for it. `AGENTS.md` loads automatically in *every* session. The cost: a small permanent context tax even in sessions where the team is irrelevant. Accepted deliberately; that is why the protocol is kept lean.

**Why the delegation brief exists (the single most important rule).**
Subagents start cold: they see only their identity file plus the prompt the lead writes. The #1 way agent teams fail is the lead spawning "review the recent changes" and the agent having no idea what spec it was built against. The brief (TASK / FILES / SPEC / CONTEXT) makes handoffs lossless.

**Why the designer owns UX teardowns but NOT market research or asset production.**
Skill placement rule: bundle skills that share an evidence base and altitude; split skills that answer different questions. Competitive UX teardown ("how do rival apps design this flow?") uses the same evidence and altitude as screen design → designer. Market research and pricing answer "what should we build" — that is product strategy, upstream of design, owned by the lead during the SPEC phase. Graphic asset production (logos, store art) is tooling, not identity — an agent file does not make pixels; installed skills are invoked when assets are needed, while the designer owns only visual DIRECTION.

**Why tickets are a git-tracked markdown file and not a real tool.**
For a solo founder, `TEAM/TICKETS.md` beats Jira: it lives next to the code, is versioned with the code, survives sessions, and needs no account, API, or maintenance. The append-only Log with verbatim verdict lines is the audit trail.

**Why TRIVIAL work is exempt from tickets.**
If the tracker fills with "fix typo" tickets, the process has become the product. The exemption is load-bearing — keep it.

## 4. File-by-file reference

### `C:\Users\raviv\.gemini\config\AGENTS.md` — Team Protocol (the PM)
**Purpose:** standing orders for the lead session. Loads automatically in every Antigravity session on this machine.
**Contains:** task triage, the spec-first rule, the delegation brief, the loop cap, honesty rules, trading-code guardrails, the ticket system, status gates, standups, git discipline.
**Use case:** you never invoke it. It shapes how every session behaves from the first message.

### `plugins\startup-team\agents\developer\SKILL.md`
**Purpose:** implements specs and fixes. The only agent allowed to write code (`enable_write_tools = true`).
**Key constraints:** exact scope only; ambiguity is returned as a question; "why"-style senior-dev comments; mandatory report.

### `plugins\startup-team\agents\qa-engineer\SKILL.md` — the Gatekeeper
**Purpose:** independently verifies the developer's claims by EXECUTING things — never by reading alone.
**Key constraints:** checks the claim itself (diff vs. report); systematic edge-case generation; uses headless terminal flags so tests don't hang. Has write permissions but is explicitly forbidden from modifying production code.

### `plugins\startup-team\agents\code-reviewer\SKILL.md`
**Purpose:** adversarial diff-level review for correctness defects. Read-only by design (`enable_write_tools = false`).
**Key constraints:** reviews the actual diff; self-verifies each finding before reporting; max 10 findings; uses exact function names from diff to query `codebase-memory-mcp`.

### `plugins\startup-team\agents\principal-engineer\SKILL.md`
**Purpose:** design authority (`enable_write_tools = false`). Two modes: spec review before MAJOR implementation, and on-demand architecture audits.
**Key constraints:** every approved spec should be SMALLER than received; uses `get_code_snippet` to verify MCP graph output; optimizes for maintainability by ONE person.

### `plugins\startup-team\agents\ui-ux-designer\SKILL.md`
**Purpose:** decides how things look and behave before the developer builds them (`enable_write_tools = true` strictly for writing `docs/design/` specs).

### Per-project: `TEAM/TICKETS.md` (created automatically)
**Purpose:** the tracker and audit trail. Created in a project root the first time non-trivial work is requested there.

## 5. The workflow, end to end

```
You ask for something
        │
   [lead triages]
        │
  ├─ TRIVIAL  → lead does it itself. No ticket, no agents.
  ├─ STANDARD → ticket → developer → code-reviewer → DONE → commit
  │             (+ qa-engineer if runtime behavior changed)
  └─ MAJOR    → ticket → lead drafts spec (market research here, by the
                lead) → principal-engineer reviews → YOU approve spec
                → [ui-ux-designer design spec, if user-facing UI]
                → developer → qa-engineer → code-reviewer
                [→ optional design review] → DONE → commit
```

## 6. Maintenance guide

- **Edit an identity:** edit the `SKILL.md` file in the `plugins\startup-team\agents\` directory.
- **Add a domain (e.g. Rust):** add lines under "Domain rules" in `developer\SKILL.md`.
- **Add an agent:** create a new folder in `plugins\startup-team\agents\` with a `SKILL.md` file. Then add the role to the pipeline in `AGENTS.md`.
- **Uninstall:** delete `C:\Users\raviv\.gemini\config\AGENTS.md` and the `plugins\startup-team` folder.

## 7. Honest limitations
- `AGENTS.md` is strong guidance, not a hardware guarantee. Sessions follow it very reliably, but the ticket log is what lets you catch the exceptions.
- Subagents cannot see your conversation. If an agent's output seems to ignore something you said, the delegation brief was incomplete — that is a lead failure, and the fix is a better brief, not a smarter agent.
