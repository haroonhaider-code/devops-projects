# 04 — Docker Containerization

[← All projects](../README.md)

Package a static website into a small Nginx container and run it with
Docker Compose alongside a monitoring placeholder.

## Files

- `Dockerfile` — builds the web image from `nginx:alpine`.
- `docker-compose.yml` — runs the web service (and a commented-out
  Prometheus placeholder for monitoring).
- `site/index.html` — a sample page so the image builds as-is; replace
  it with your own site.
- `.dockerignore` — keeps `.git`, logs, and env files out of the image.

## Prerequisites

- Docker with the Compose plugin
- Nothing else — the sample site in `site/` builds as-is

## Run it

```bash
docker compose up -d --build
# open http://localhost:8080
docker compose down
```

The included `site/index.html` is a placeholder page. Replace the
contents of `site/` with your own static site and rebuild.

## What I learned

- Alpine-based images keep the final image tiny and fast to pull.
- A `.dockerignore` file prevents junk (`.git`, `node_modules`) from
  bloating the build context.
- Healthchecks in Compose let orchestrators restart a hung container
  instead of serving errors forever.
