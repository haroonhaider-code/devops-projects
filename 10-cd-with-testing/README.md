# 10 — Continuous Delivery with Software Testing

[← All projects](../README.md)

A delivery pipeline where automated tests gate every step: unit tests,
integration tests against a throwaway database, a deploy to staging,
smoke tests, then a human approval before production.

## Files

- `Jenkinsfile` — the full CD pipeline with test gates and rollback.

## Prerequisites

- Jenkins with Docker on the agent
- A staging target and a production target you can afford to break in a lab

## Pipeline stages

1. **Unit tests** — fast, no external services.
2. **Integration tests** — app + test database in Docker, real queries.
3. **Deploy to staging** — same artifact that will go to production.
4. **Smoke tests** — hit `/health` and one real user flow.
5. **Approval** — a human clicks deploy; automation did the checking.
6. **Production deploy + verify** — health check again, automatic
   rollback to the previous image tag if it fails.

## What I learned

- Test the artifact you ship. Rebuilding for production means staging
  tested a different binary than users received.
- Smoke tests catch the failures unit tests cannot: wrong config,
  missing migration, bad DNS.
- Rollback must be one step and rehearsed. If rollback needs a hero,
  it is not a rollback plan.
