---
name: llm-hackathon-playbook
description: Use when preparing for or competing in an AI/LLM hackathon, building a 24-48h demo app, deciding what to ship after a challenge drops, or writing a submission / demo-video script. Trigger phrases include "hackathon prep", "we have N hours", "what should we build for the hackathon", "how do I pitch this demo", "just got our hackathon challenge". Also use when the sole or primary judging criterion is "Energy" or similar vibes-based scoring.
---

# LLM Hackathon Playbook

## Hackathon Clock

Every session has a `HACKATHON CLOCK` line injected by `scripts/hackathon-clock.sh` with the active phase (PRE / BUILD / POLISH / POST / DONE) and time-to-next-milestone in ET. **Phase is ground truth.** When a phase is set, Read `references/phase-<PHASE>.md` before giving scoping advice — that file's rules override anything in this skill.

## Core Principle

**Polished demo beats clever tech.** Winners are clean functional web apps with one clear "wow moment" and a confident delivery. Judges don't see architectures — they see screens. Every decision asks: "Does this make the demo better?"

## Strategy: Pre-Build a Generic Shell, Not a Product

Before the hackathon, have a **generic AI app skeleton** deployed. When the challenge drops, pour domain logic into it. A specific pre-built product becomes a trap when the challenge differs from your guess.

**Proven 2026 default stack:**
- **Frontend:** Next.js 14 (app router) + Tailwind + shadcn/ui
- **Backend:** Next.js API route → OpenAI SDK pointed at OpenRouter (`base_url: https://openrouter.ai/api/v1`)
- **LLM:** OpenRouter free tier for prototype; paid Claude/GPT for the final demo
- **Deploy:** `vercel --prod` (~30s); Railway as fallback for long-running processes
- **UI scaffold:** Lovable.dev for initial visual shell, then git-pull + wire backend

See `references/phase-PRE.md` for the skeleton checklist.

## UI Scaffolding: Self-Owned Web App vs Lovable

Two viable tracks; pick per-challenge, not per-team preference.

**Self-owned web app (code + your deploy target, e.g. Vercel):**
- You edit files, run a local dev server, push to git, deploy via CLI.
- Full control: any library, any backend shape, arbitrary server-side logic, streaming, long-running jobs, custom protocols.
- Iteration unit = a file edit. Fast once you know the codebase; slower for non-trivial UI.
- Portable — it's just a repo. No lock-in.

**Lovable.dev (prompt-to-app):**
- You describe what you want in chat; it generates and hosts.
- Iteration unit = a prompt. Extremely fast for UI; awkward when you need precise control or unusual backend logic.
- Backend exists but is thinner and more opinionated than a hand-written server.
- Exporting is possible but the generated code structure is coupled to the generator; diverging from it fights the tool.

**Pick self-owned when:**
- Backend is the product: multi-step LLM chains, tool use, streaming with visible reasoning, file processing, agent loops.
- You need an unusual API shape (webhooks, SSE beyond basic chat, long-running jobs, non-HTTP protocols).
- The team is already fluent in the code stack — switching costs more than it saves.

**Pick Lovable when:**
- UI is the product: polished multi-screen layout, visual design carries the demo.
- Team has no strong frontend hand and Energy-style judging rewards looks over depth.
- You need a presentable app in under 30 minutes and the backend is a thin wrapper around one API call.

**Hybrid (often the strongest option):**
- Use Lovable to generate the visual shell only — layout, components, styling.
- Export the code, paste components into a self-owned repo.
- Keep the backend / API routes self-owned, not Lovable-managed — easier to ship complex logic and easier to eject later.
- Result: Lovable-quality UI, full-control backend, single repo, single deploy.

**Switching costs (know them before the challenge drops, not after):**
- Self-owned → Lovable mid-BUILD: ~1h to regenerate the UI, re-style to match, and rewire to the existing API.
- Lovable → self-owned mid-BUILD: ~2h to export, untangle generator-coupled structure, and replace the hosted backend.
- Decision window: during PRE or the first 30 minutes of BUILD. After that, the cost of switching is usually higher than the cost of powering through on the chosen track.

## Module Toolkit

When the challenge drops, ask: "Which 1–2 modules does this map to?"

| Module | Maps to challenge type |
|--------|----------------------|
| Chat shell (text in → LLM out) | Assistant, Q&A, productivity, support |
| File upload + text extraction (pdf.js) | Document analysis, compliance, legal, education |
| Structured JSON output (schema in prompt) | Reporting, scoring, classification, extraction |
| Dashboard + charts (Recharts) | Analytics, monitoring, BI |
| API call chaining (search → summarize) | Research, competitive intel, news |
| Tool use / function calling | Agents, workflows, automation |
| RAG (embed + retrieve) | Knowledge base, docs, domain expertise |
| Multimodal (image in / vision) | Creative, moderation, visual QA |

## Model Selection Matrix

Default to the cheapest model that does the job. Swap up only when the demo needs it.

| Task | Default | Why |
|------|---------|-----|
| Extraction, classification, JSON output | `anthropic/claude-haiku-4-5` | Fast, cheap, strong schema compliance |
| Reasoning, tool orchestration, agent loops | `anthropic/claude-sonnet-4-6` | Best perf/cost for agentic flows |
| The single hardest step (final critic, complex summary) | `anthropic/claude-opus-4-7` | Reserve for genuinely hard reasoning |
| Dev loop, zero-cost iteration | `meta-llama/llama-3.1-8b-instruct:free` | Free on OpenRouter |
| Final demo model | Paid, locked ≥2 h before demo | Free tier throttles under observation traffic |

Pick via `MODEL_NAME` env var — never hardcode. Log the model name with every request.

## LLM App Patterns

**Streaming + Vercel timeout.** Next.js on Vercel Hobby defaults to a 10-second function timeout — streamed LLM responses die mid-token. Fix in the route file:
```ts
// app/api/chat/route.ts
export const maxDuration = 30   // 60 on Pro
export const runtime = 'nodejs' // 'edge' only if no Node APIs in use
```

**JSON schema enforcement.** When the demo needs structured output:
1. Describe the schema in the system prompt
2. Parse output with `zod` (or equivalent)
3. On parse failure, retry once with the error message appended
4. Never surface raw parse errors — fall back to a formatted text card

**Prompt caching (Anthropic).** For any system prompt >1k tokens, RAG context, or few-shot block, add `cache_control: { type: 'ephemeral' }`. Cuts latency from the second request onward — matters when the judge tries 2–3 inputs in sequence.

**Rate-limit fallback.** Before demoing, record the exact golden-path request and save the response to a local JSON file. Wire a `?replay=1` query flag that serves the cached response if the API errors. The demo never depends on live API availability.

**Observability minimum.** One `console.log` per request: `timestamp, model, input_chars, output_chars, latency_ms, status`. Tail Vercel logs during the sprint to spot regressions. No external service needed.

## 2-Minute Demo Structure (30 + 60 + 30)

```
[0:00–0:30] Problem
  "Every [person in domain] faces [painful specific problem].
   Right now they [painful manual process]. We built [product] to fix that."

[0:30–1:30] Live Demo
  - Open live URL
  - Trigger the wow moment in front of the judge
  - "In X seconds it did what used to take Y hours."

[1:30–2:00] Opportunity
  "We built this in 20 hours. With [next step] this could [real impact].
   Live and working right now."
```

**"Energy" judging criterion = do you believe in what you built?** Say "we built" — never "we tried to build." No apologizing. No "sorry if this breaks." Confident present tense.

**Name the wow moment.** Coin a product-style term for your core feature and use it at least 3 times in the script. Judges remember a name, not a description.

## Submission Hygiene

- Public GitHub repo, README with setup + env vars
- Live URL stable, mobile-tested (375px viewport)
- 2-min demo video (Loom or OBS → YouTube unlisted), face-in-corner if possible
- submission copy: confident, human, direct. **Banned phrases:** "leverages", "cutting-edge", "robust solution", "seamlessly integrates", "revolutionary", "AI-powered" (redundant)
- Submit with a 30-minute buffer before the hard deadline
- List sponsor tools in the stack (explicit bonus-point signal)

## Common Mistakes (Red Flags)

| Symptom | Correction |
|---------|-----------|
| Building a specific product before challenge drops | Switch to generic skeleton. Pour logic later. |
| Adding features in POLISH phase | Freeze. Fixes + polish only. Phase rules override. |
| "It works on my machine" | Deploy now. Live URL is the only reality. |
| "We'll write submission at the end" | Start mid-BUILD. Iterate while shipping. |
| "This architecture is so clean" | Judge never sees it. Show the wow moment. |
| Debating angles for 20 min after challenge drops | Pick the one mapping to modules. Ship. |
| Apologizing in the demo | Kills Energy score. Never do it. |
| Single-shot LLM call for complex tasks | Chain calls or use tool-use; show the reasoning. |
| No streaming | Add streaming — perceived speed is demo gold. |
| Demoing the free OpenRouter model | Swap to paid before going live; free tier throttles. |
| Building horizontal layers before the vertical slice works | Skeleton end-to-end on stub data first, real data after. If it doesn't run on 10 fake nodes, it won't run on 4000 real ones. |

## Unfair Advantages (2026 meta)

- **Streaming + thinking display** — judges love watching it "think"
- **Tool use visualized** — show the model picking tools in the UI
- **Multimodal input** — drag a PDF or image, get a structured answer
- **Prompt caching** (Anthropic) — signals production-awareness
- **Sponsor-tool stack alignment** — explicit in submission, free bonus points
- **Named feature term** — coin a product-style name for the core capability ("The Collapse Test", not "network fragmentation analysis"); judges remember a name, not a description

## Skill Priority Chain

If `brainstorming` is available, run it FIRST when picking the angle after the challenge drops — then return here for scope/demo discipline. Skip brainstorming once the angle is locked; it slows execution past that point.
