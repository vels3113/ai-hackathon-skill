# Phase: POLISH (Apr 26 5:00 AM ET → 9:00 AM ET)

**4 hours to harden the demo and submit.** No new features. Every minute goes to: the demo-path works flawlessly, the submission reads well, the video is recorded, the submission is in.

## Iron Rules

- **No new features. None.** If it wasn't working at 5:00 AM ET, it doesn't ship. Any feature request in POLISH is cut without debate.
- **Bug fixes only on the demo path.** A bug in a flow the judge won't see is not worth fixing now.
- **Submission target: 8:30 AM Apr 26 ET** — 30-minute buffer before the 9:00 AM hard deadline. Do not rely on the last 30 minutes.
- **One person owns submission.** Whoever drafts and submits the submission is not writing code in this phase.

## POLISH Time Budget (recommended)

| ET window | Duration | Task |
|-----------|----------|------|
| 5:00 – 6:00 AM | 1h | Demo-path testing checklist (below). Fix only what breaks the golden flow. |
| 6:00 – 7:00 AM | 1h | submission copy finalized. Submission page fully drafted. |
| 7:00 – 8:00 AM | 1h | Record 2-minute demo video. Re-record once if the first take is rough. |
| 8:00 – 8:30 AM | 30m | Final live-URL smoke test; all checklist items green; upload video; fill submission. |
| 8:30 AM | — | **Submit.** Do not optimize further. |

## Demo-Path Testing Checklist

Run every item on the **live URL** from a fresh browser session (clear cache, use incognito). Not localhost.

- [ ] Golden input produces the wow output in under 10 seconds
- [ ] Cold-start latency is acceptable (trigger after 5 minutes of idle)
- [ ] Rate-limit / API-error path shows a graceful inline message, never a crash or raw error
- [ ] Empty input doesn't hang the UI
- [ ] Invalid/malformed input (very long string, special chars) doesn't crash
- [ ] Mobile 375px viewport renders the response panel readably
- [ ] `MODEL_NAME` is the paid demo model, not a free one
- [ ] All env vars set in Vercel dashboard (re-verify — do not trust memory)
- [ ] Tab title and favicon reflect the product name, not Next.js defaults
- [ ] No console errors in the browser on the happy path
- [ ] `?replay=1` cached fallback tested and works (see SKILL.md → LLM App Patterns)
- [ ] Golden-path request + response saved to a local file as demo-day backup

## Submission Copy

Read **`team_resources/submission-template.md`** and follow its steps. It auto-gathers GitHub URL, live URL, tech stack, and model from the repo, then prompts for the remaining fields in a single block. It outputs a complete, filled submission document and runs a tone/validation pass before you submit.

```
Read `team_resources/submission-template.md` and follow the steps.
```

The skill enforces tone rules, flags banned phrases, validates required fields, and marks missing data as `⚠️ TODO` so nothing slips through.

**Review pass:** after the skill outputs the draft, read the Short Description aloud. If you stumble or feel like apologizing, rewrite that sentence.

## Rehearsal

Before recording the video, run a hostile-judge pass on the pitch script:

```
Act as a hackathon judge — sharp, not mean. Given this pitch script:

[paste team_resources/pitch-script.md]

1. Find the 3 weakest moments (where you'd stop believing or lose interest).
2. List the top 5 questions you'd ask after the pitch. Rate each 1–5 difficulty. One-sentence answer for each.
3. Name 3 live demo failure modes and a fallback for each.
4. Give ONE change that raises the ceiling — pick the single highest-leverage edit.

Be blunt. If something is weak, say it's weak.
```

Fix only what the pass surfaces. The opening anchor hook is the most likely weak point — verify any named company or price figure is factually correct before locking.

## Recording the Demo Video

- Tool: Loom (instant shareable URL) or OBS → YouTube unlisted.
- 2 minutes maximum. Judges stop watching at 2:30.
- Screen recording with voiceover. Face-in-corner camera if possible — judges connect with people.
- Follow the 30+60+30 structure in SKILL.md exactly: problem, live demo, opportunity.
- **Demo on the live URL.** Never localhost. If the live URL breaks mid-recording, stop, fix, re-record.
- Do one practice take, then the real take. The second attempt is reliably 2× better than the first.
- Trim silence and ums in post. If you don't have time to edit, re-record cleaner.

## Submission Checklist

Before hitting submit:

- [ ] submission page: all sections filled, links valid
- [ ] Demo video uploaded and the URL plays for an anonymous viewer
- [ ] GitHub repo is public (double-check — private repos disqualify)
- [ ] README has: what it is, how to run, env vars needed, live URL
- [ ] Live URL is stable and accessible from an anonymous browser right now
- [ ] All team members listed with correct roles
- [ ] Tech stack lists sponsor tools explicitly (free bonus points)
- [ ] Submitted timestamp is before 9:00 AM ET

## Red Flags in POLISH

| Symptom | Correction |
|---------|-----------|
| "Let's just add one more thing" | Cut without debate. Phase rule is absolute. |
| Live URL broken and no obvious fix in <15 min | Roll back to last-known-good deploy immediately. |
| Demo video being redone a 3rd time | Ship the 2nd take. Judges don't see perfection. |
| submission copy being rewritten by committee | Whoever owns submission decides. Ship. |
| Editing source code after 8:30 AM | Stop. Submission is the only task. |

## Exit Criteria for POLISH

At 8:30 AM Apr 26 ET:

- submission submitted
- GitHub repo public
- Live URL verified from anonymous browser
- Demo video linked and playing
- Phase flips to POST; code is frozen
