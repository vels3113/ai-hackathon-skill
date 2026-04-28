# Phase: BUILD (Apr 25 1:00 PM ET → Apr 26 5:00 AM ET)

**16 hours of feature work.** After 5:00 AM ET on Apr 26 the phase flips to POLISH and no new features are allowed. Plan backward from the submission deadline (Apr 26 9:00 AM ET), not forward from now.

## Iron Rules

- **Scope lock by 9:00 PM Apr 25 ET (T+8h into BUILD).** Anything not on the scoped list at 9 PM does not get built. No exceptions.
- **One core feature end-to-end before any secondary feature.** Core must be demoable — deployed, reachable, triggering the wow moment — before anything else starts.
- **If it doesn't improve the demo, it doesn't get built.** The judge watches a 2-minute flow. Anything invisible to that flow is noise.
- **Before any feature implementation or code review: read `team_resources/pitch-script.md`.** If the feature doesn't appear in the 2-minute flow, default to cut. (Applies to build and review tasks — not brainstorming, planning, or discussion.)
- **Always demo on the live URL, never localhost.** Deploy after every meaningful change. If the live URL is broken, that is the only bug that exists.
- **First commit within 30 minutes of challenge announcement.** If you've debated longer than that, pick the fastest-to-demo angle and ship.

## Build Cadence (recommended checkpoints)

| ET time | T+ | Checkpoint |
|---------|-----|------------|
| 1:00 PM Apr 25 | T+0 | Challenge read; copy `assets/templates/pitch-script.md` → `team_resources/pitch-script.md` and fill it in; angle picked; first commit |
| 3:00 PM Apr 25 | T+2 | Skeleton runs end-to-end on stub/fake data; real data swaps in after |
| 5:00 PM Apr 25 | T+4 | Wow moment works on one golden input |
| 9:00 PM Apr 25 | T+8 | **Scope lock.** List of features frozen. |
| 1:00 AM Apr 26 | T+12 | All scoped features functional; submission first draft started |
| 5:00 AM Apr 26 | T+16 | Phase flip → POLISH |

If you're behind at any checkpoint, **cut scope, do not extend hours**. Tired teams ship bugs.

## Decision Framework for Feature Requests

Every "let's also add X" request during BUILD gets three questions:

1. **Does it change what the judge sees in the 2-minute demo?** If no, cut.
2. **Can it ship in under 60 minutes including deploy + test?** If no, cut.
3. **Would it break the core flow if it fails?** If yes, gate it behind a feature flag or cut.

Default to cutting. A polished three-feature app beats a buggy seven-feature app.

## Model & Infra Choices During BUILD

- **Develop against the free model** (`meta-llama/llama-3.1-8b-instruct:free`) to avoid burning paid quota during iteration.
- **Swap `MODEL_NAME` to the paid demo model once before POLISH** (typically `anthropic/claude-haiku-4-5` for extraction/structured work, `anthropic/claude-sonnet-4-6` for reasoning). See the model matrix in SKILL.md.
- **Don't architect for scale.** No rate limiters, no queues, no caching infrastructure. One user (the judge) will hit it once.
- **Skip auth, DB, user accounts** unless they are the demo. They cost hours and the judge never uses them.
- **Log every LLM call** with model, latency, token counts, and success — you will need this to diagnose slowness at hour 15.

## Deploy Discipline

- Deploy to Vercel after every meaningful change. Cheap, fast, keeps the live URL current.
- Confirm env vars in the Vercel dashboard every time a new key is added. Localhost working ≠ production working.
- Check the live URL from a fresh browser tab (or phone) at least every 2 hours. Catch regressions before POLISH.
- If a deploy fails, fix or roll back immediately. Do not leave the live URL broken while you keep building.

## Parallelization (if working solo with agents)

Dispatch parallel agents only for genuinely independent tasks: frontend polish vs. backend prompt-tuning vs. submission drafting. Anything touching shared state (e.g., route handlers, shared types) stays sequential — merge conflicts in BUILD cost more than they save.

## Red Flags in BUILD

| Symptom | Correction |
|---------|-----------|
| Debating UI micro-details while core flow is broken | Fix the flow first. UI polish belongs in POLISH. |
| Rewriting working code to be "cleaner" | Out of scope. Revert. |
| Adding a second LLM model mid-build without env-var swap | Revert. Gate behind `MODEL_NAME`. |
| Hitting rate limits on the free tier | Swap to paid now, or wire the `?replay=1` fallback (SKILL.md → LLM App Patterns). |
| No working demo by T+4 (5 PM Apr 25) | Cut scope aggressively. The wow moment must exist before scope lock. |
| Building a layer to production quality before the next layer starts | Vertical slice first: stub data → skeleton end-to-end → real data in. At any hour you must be able to demo something. |

## Exit Criteria for BUILD

Before the phase flips to POLISH at 5:00 AM Apr 26 ET:

- [ ] Live URL serves the full demo flow end-to-end
- [ ] Golden-path input produces the wow output reliably (tested 3+ times)
- [ ] Paid demo model is the active `MODEL_NAME` in Vercel
- [ ] At least one round of the submission copy drafted (can be rough)
- [ ] No in-flight features that won't land in time — either shipped or cut
