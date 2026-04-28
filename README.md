# ai-hackathon-team-assistant

A Claude Code skill that coaches an AI assistant through an AI/LLM hackathon. It enforces phase-aware guidance (PRE / BUILD / POLISH / POST / DONE) via a SessionStart hook that injects a live "hackathon clock" with time-to-next-milestone, and per-phase rule files that override generic advice. The core thesis: a polished demo beats clever tech, so the assistant's behavior should change as the clock ticks down.

## What's in the box

- [SKILL.md](SKILL.md) — the playbook itself (strategy, stack, pitch, anti-patterns).
- [references/](references/) — per-phase rulebooks (`phase-PRE.md`, `phase-BUILD.md`, `phase-POLISH.md`, `phase-POST.md`, `phase-DONE.md`) plus a submission template. The active phase file is treated as ground truth.
- [scripts/hackathon-clock.sh](scripts/hackathon-clock.sh) — SessionStart hook that emits the current phase and `T-Hh Mm` to the next milestone as `additionalContext`.
- [assets/](assets/) — useful templates.

## Installation

> See the header of [scripts/hackathon-clock.sh](scripts/hackathon-clock.sh) for the requirements.

The skill body is just plain files — `SKILL.md`, `references/`, `scripts/`, `assets/`. Any agent harness can be pointed at it. Pick the section below that matches your tooling. All commands run from the **consuming project's root**.

### Step 1 — clone (all setups)

```bash
git clone <this-repo-url> ~/src/ai-hackathon-skill
```

### Step 2a — `AGENTS.md` projects (Codex, Cursor, Aider, Zed, generic)

The 2026 [AGENTS.md](https://agents.md) convention is a single root file your agent reads on every session. Drop a pointer in it:

```bash
cat >> AGENTS.md <<'EOF'

## ai-hackathon-team-assistant
When the work involves an AI/LLM hackathon, read `.agents/ai-hackathon-team-assistant/SKILL.md` and follow it. Phase rules in `.agents/ai-hackathon-team-assistant/references/phase-*.md` are ground truth.
EOF

mkdir -p .agents
ln -s ~/src/ai-hackathon-team-assistant .agents/ai-hackathon-team-assistant
```

### Step 2b — Claude Code

```bash
mkdir -p .claude/skills
ln -s ~/src/ai-hackathon-team-assistant .claude/skills/ai-hackathon-team-assistant
```

### Step 3 — (optional) enable the hackathon clock

The clock injects the current phase + countdown into every session. The mechanism is harness-specific.

**Claude Code** — merge the hook block into `.claude/settings.json`:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup|resume|clear",
        "hooks": [
          { "type": "command", "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/hackathon-clock.sh" }
        ]
      }
    ]
  }
}
```

**Other harnesses** — the script emits a Claude-Code-shaped JSON envelope. For shells without a SessionStart hook, run it manually at the start of work and paste the `additionalContext` string into the chat:

```bash
~/src/ai-hackathon-skill/scripts/hackathon-clock.sh | jq -r '.hookSpecificOutput.additionalContext'
```

Verify the clock by checking that a `HACKATHON CLOCK —` line appears in your session context with the current phase and countdown.

## Authors

- [vels3113](https://github.com/vels3113)
- Claude Opus 4.7
- [superpowers:writing-skills](https://claude.com/plugins/superpowers)
