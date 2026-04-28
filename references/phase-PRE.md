# Phase: PRE (before Apr 25, 1:00 PM ET)

**Challenge is not public. Do NOT build the product.** Your only job in this phase is to make the first 30 minutes of BUILD frictionless.

## Prep-Only Mandate

- **No product decisions.** Do not commit to a domain, a feature, or a UX. Everything is a guess until the challenge drops.
- **No opinion-dependent code.** Anything that assumes a specific problem must be deferred.
- **Reversible work only.** Skeleton, infra, stack, deploy pipeline, reusable modules. Nothing that would need to be torn out.

## Skeleton Checklist

The skeleton is a **generic AI app shell** — input → LLM → streamed output. Check local-dev items first, then the live-URL items:

- [ ] `pnpm install` clean, no warnings
- [ ] `pnpm dev` serves on localhost:3000
- [ ] Text input → streamed LLM response in UI
- [ ] Loading state visible during request
- [ ] Missing/bad API key → inline error (never an alert, never a crash)
- [ ] Mobile 375px viewport renders legibly
- [ ] `.env.example` committed; `.env.local` in `.gitignore`
- [ ] `OPENROUTER_API_KEY` + `MODEL_NAME` env vars defined
- [ ] API route has `export const maxDuration = 30` and explicit `runtime`
- [ ] `vercel --prod` succeeds and the live URL passes the "Hello" test
- [ ] Env vars set in Vercel dashboard (not just local)
- [ ] Tab title and favicon are placeholders you can swap in 30 seconds

## Stack Verification

Run each once to confirm it works end-to-end:

- [ ] OpenRouter key tested with a real API call (curl or SDK)
- [ ] At least one free model and one paid model both respond
- [ ] Vercel project linked (`vercel link` completed)
- [ ] GitHub repo pushed, public visibility confirmed
- [ ] Railway / alternative deploy target registered as fallback
- [ ] Lovable.dev account accessible (if UI scaffolding plan uses it)

## Reusable Modules to Pre-Build (optional, time permitting)

Each is independently useful when the challenge drops. Build at most one or two — don't drain time into modules that won't map.

- **File upload + PDF text extraction** (pdf.js client-side) — maps to document analysis, education, compliance
- **Structured JSON output + zod validation** — maps to reporting, scoring, classification
- **Streaming with "thinking" display** — visible reasoning, big Energy dividend
- **API call chaining scaffold** (search → summarize) — maps to research, competitive intel

## What NOT to Do in PRE

- **Don't build a specific product.** You don't know the challenge. Anything domain-specific will be wasted.
- **Don't activate time-limited resources too early.** AMD Developer Cloud credits have a 30-day expiry from activation — activate within 1–2 days of the hackathon, not weeks before.
- **Don't write submission copy yet.** No product to describe.
- **Don't rehearse the demo.** No demo to rehearse.
- **Don't optimize the skeleton.** It's throwaway plumbing. "Good enough to stream one request" is done.

## Exit Criteria for PRE

Before the BUILD phase begins, confirm all of these:

- Live URL serves the skeleton; mobile-tested
- All API keys in Vercel dashboard and in local `.env.local`
- Repo pushed, team has write access
- You know which paid model you'll swap to for the demo
- You could repurpose the skeleton in <20 minutes if handed an arbitrary challenge

If any of the above is missing when BUILD starts, that is the first thing to fix — before writing domain logic.
