# AI Agent Team — Claude Code Documentation

**What this file is:** the complete explanation of the agent-team system
this installer puts under `~/.claude/` — what each file does, why it was
designed that way, and how to use, maintain, or explain it without access
to the conversation that created it.

---

## 1. The idea in one paragraph

This is a six-role "startup team" for Claude Code that works identically
in every project on your machine. The main Claude Code session acts as the
team lead ("Spec Architect"); five subagents — developer, qa-engineer,
code-reviewer, principal-engineer, ui-ux-designer — are spawned via the
Agent tool for their specialist steps. Work flows through tickets with
approval gates, and everything is audited in a per-project
`TEAM/TICKETS.md` file that is committed to git alongside the code.

## 2. The two problems this system was built to solve

1. **Agents claiming work was done when it wasn't.** Every rule that
   demands raw command output, diffs, verdict lines, and bans phrases like
   "looks good" exists because of this.
2. **Agents jumping to code before the design was agreed.** The spec-first
   rule and the principal-engineer's spec review exist because of this.

If you ever modify these files, protect those two properties above all
else. Everything else is negotiable.

## 3. Key design decisions (the "why it is like this")

**Why the PM/lead is NOT a subagent.**
The main session you type into already reads your request, breaks it
down, delegates, and integrates results — it *is* the project manager. A
separate PM subagent would add a "telephone game": you → lead → PM →
developer, with context lost and tokens paid at every hop. So the PM role
is written as standing orders in `TEAM_PROTOCOL.md`, imported into your
global `CLAUDE.md`, instead of an agent file.

**Why identities are SOPs, not personas.**
Agents have no memory, learning, or continuity. Each spawn is born cold,
reads its `.md` file, works, and dies. The file is the entire brain.
Backstory does not improve output; enforceable rules, scope limits, and
mandatory report formats do.

**Why there is only ONE developer for all languages.**
The alternative (mql5-dev, flutter-dev, python-dev...) multiplies files
without adding discipline. Identity = discipline; domain knowledge lives
in short "Domain rules" sections. If one domain's rules outgrow the file,
extract them into a skill — do not create a second developer.

**Why the QA engineer and code-reviewer are separate from the developer.**
Separated context is the entire value of a multi-agent team: the QA agent
genuinely does not know what the developer intended, so it cannot
rationalize a bug as "probably fine."

**Why the code-reviewer is forbidden from fixing code.**
A reviewer who edits code starts defending it instead of attacking it.
Fixes always go back to the developer.

**Why the reviewer must self-verify findings and is capped at 10.**
Cold-context reviewers produce plausible false positives. A false finding
is expensive: it triggers a pointless developer fix loop.

**Why code-reviewer vs principal-engineer are split by ALTITUDE.**
The split: code-reviewer attacks *diffs* (does this change break?),
principal-engineer attacks *structure* (is this the right design at all?).
The principal is the most expensive agent and is restricted to MAJOR work
and on-demand audits — if it ran on every task, the system would be
bureaucracy.

**Why models are tiered (`model:` in each agent's frontmatter).**
Cost control. Reviewer and principal get the strongest model (finding
subtle logic and design flaws is the hardest cognitive work). Developer
inherits the main session's model. QA runs a tier down — its job is
executing commands and comparing outputs, not deep reasoning. Change these
lines to retune cost vs. quality.

**Why the protocol lives in an imported file and not a skill.**
A skill loads only when invoked — discipline would become opt-in, and the
whole point is enforcement when nobody remembers to ask for it.
`TEAM_PROTOCOL.md`, imported via CLAUDE.md's `@path` syntax, loads
automatically in *every* session, same as if it were pasted inline. The
cost: a small permanent context tax even in sessions where the team is
irrelevant. Accepted deliberately.

**Why the installer appends an `@import` line instead of overwriting
CLAUDE.md.**
Unlike a dedicated config file, `~/.claude/CLAUDE.md` is typically a mixed
file already holding your personal preferences across every project.
Overwriting it on install would destroy that content. Shipping the
protocol as its own file and appending one idempotent import line keeps
install safe to re-run and safe to install alongside anything already
there.

**Why domain rules are generated per-project instead of hardcoded.**
The shipped `developer.md`/`qa-engineer.md` templates used to carry one
person's accumulated domain rules (e.g. specific to a single trading
platform) — accurate for that one user, noise for everyone else, and wrong
by omission for whatever domain the next project actually is. Project
Onboarding fixes this: the lead drafts `docs/PRD.md` and
`docs/ARCHITECTURE.md` for the project, then writes project-local
`.claude/agents/developer.md` and `.claude/agents/qa-engineer.md` whose
domain sections are distilled from that project's own architecture doc.
Claude Code resolves project-local agent files ahead of the global ones
with the same name, so this happens with no extra step at spawn time. The
global templates keep a short, generic, language-agnostic fallback so
projects that never onboard (TRIVIAL/STANDARD-only) still get sane
defaults instead of an empty section.

**Why the delegation brief exists (the single most important rule).**
Subagents start cold: they see only their identity file plus the prompt
the lead writes. The #1 way agent teams fail is the lead spawning "review
the recent changes" and the agent having no idea what spec it was built
against. The brief (TASK / FILES / SPEC / CONTEXT) makes handoffs
lossless.

**Why the designer owns UX teardowns but NOT market research or asset
production.**
Competitive UX teardown uses the same evidence and altitude as screen
design → designer. Market research and pricing answer "what should we
build" — that is product strategy, upstream of design, owned by the lead
during the SPEC phase. Graphic asset production is tooling, not identity —
installed skills are invoked when assets are needed, while the designer
owns only visual DIRECTION.

**Why tickets are a git-tracked markdown file and not a real tool.**
For a solo founder, `TEAM/TICKETS.md` beats a project tracker: it lives
next to the code, is versioned with the code, survives sessions, and
needs no account, API, or maintenance.

**Why TRIVIAL work is exempt from tickets.**
If the tracker fills with "fix typo" tickets, the process has become the
product. The exemption is load-bearing — keep it.

## 4. File-by-file reference

### `~/.claude/TEAM_PROTOCOL.md` — Team Protocol (the PM)
**Purpose:** standing orders for the lead session, imported into
`CLAUDE.md` so it loads automatically in every Claude Code session.
**Contains:** task triage, the spec-first rule, the delegation brief, the
loop cap, honesty rules, domain guardrails, the ticket system, status
gates, standups, git discipline.
**Use case:** you never invoke it directly. It shapes how every session
behaves from the first message.

### `~/.claude/agents/developer.md`
**Purpose:** implements specs and fixes. The only agent allowed to write
code.
**Key constraints:** exact scope only; ambiguity is returned as a
question; "why"-style senior-dev comments; mandatory report.

### `~/.claude/agents/qa-engineer.md` — the Gatekeeper
**Purpose:** independently verifies the developer's claims by EXECUTING
things — never by reading alone.
**Key constraints:** checks the claim itself (diff vs. report); systematic
edge-case generation; `UNVERIFIABLE` is a real verdict and never PASS.

### `~/.claude/agents/code-reviewer.md`
**Purpose:** adversarial diff-level review for correctness defects.
Read-only by design.
**Key constraints:** reviews the actual diff; self-verifies each finding;
max 10 findings; exact `file:line` + concrete failure scenario.

### `~/.claude/agents/principal-engineer.md`
**Purpose:** design authority. Two modes: spec review before MAJOR
implementation, and on-demand architecture audits.
**Key constraints:** every approved spec should be SMALLER than received;
audits must also say what is fine and should be left alone.

### `~/.claude/agents/ui-ux-designer.md`
**Purpose:** decides how things look and behave before the developer
builds them. Three modes: design spec, competitive UX teardown, and
design review of implemented UI.
**Key constraints:** never edits application code; tokens only, no
one-off colors/sizes; market/pricing questions are flagged to the lead.

### Per-project: `TEAM/TICKETS.md` (created automatically)
**Purpose:** the tracker and audit trail. Created in a project root the
first time non-trivial work is requested there.

### Per-project: `docs/PRD.md` and `docs/ARCHITECTURE.md` (Project Onboarding)
**Purpose:** the project's own spec and structure doc, generated by the
lead the first time the project needs a STANDARD or MAJOR ticket. You
approve both before work starts — same gate as the spec-first rule.
**Use case:** source of truth for what this project's "Domain rules" and
"Domain checklist" should actually say, distilled into the project-local
agent overrides below.

### Per-project: `.claude/agents/developer.md` and `.claude/agents/qa-engineer.md` (generated)
**Purpose:** project-local overrides of the global agent files, with the
domain section replaced by rules tailored to this project's
`docs/ARCHITECTURE.md`. Claude Code picks these up automatically ahead of
the global `~/.claude/agents/` files for any spawn inside this project —
no registration step.
**Maintenance:** if `docs/ARCHITECTURE.md` changes materially, update these
files' domain sections in the same commit.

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

- **Edit an identity:** edit the `.md` file in `~/.claude/agents/`. Next
  spawn uses it. No restart, no registration step.
- **Change cost/quality:** edit the `model:` frontmatter line
  (opus / sonnet / haiku / inherit).
- **Add a domain (e.g. Rust):** add lines under "Domain rules" in
  developer.md. Do NOT create a new developer agent.
- **Add an agent:** new file in `~/.claude/agents/`. The `description:`
  field is what triggers auto-delegation — write it as a trigger, not a
  job description. Then add the role to the pipeline in
  `TEAM_PROTOCOL.md`, or it will never be called.
- **Uninstall:** delete `~/.claude/TEAM_PROTOCOL.md`, remove its
  `@import` line from `~/.claude/CLAUDE.md`, and delete the five agent
  files from `~/.claude/agents/`. Per-project `TEAM/TICKETS.md` files
  remain as ordinary documentation.

## 7. Honest limitations
- `TEAM_PROTOCOL.md` is strong guidance, not a hardware guarantee.
  Sessions follow it very reliably, but the ticket log is what lets you
  catch the exceptions.
- Subagents cannot see your conversation. If an agent's output seems to
  ignore something you said, the delegation brief was incomplete — that
  is a lead failure, and the fix is a better brief, not a smarter agent.
