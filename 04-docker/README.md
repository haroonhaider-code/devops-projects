# 04 — Docker Containerization

Package a static website into a small Nginx container and run it with
Docker Compose alongside a monitoring placeholder.

## Files

- `Dockerfile` — builds the web image from `nginx:alpine`.
- `docker-compose.yml` — runs the web service (and a commented-out
  Prometheus placeholder for monitoring).

## Run it

```bash
docker compose up -d --build
# open http://localhost:8080
docker compose down
```

Put your static site files in a `site/` folder next to the Dockerfile
(`site/index.html` at minimum) before building.

## What I learned

- Alpine-based images keep the final image tiny and fast to pull.
- A `.dockerignore` file prevents junk (`.git`, `node_modules`) from
  bloating the build context.
- Healthchecks in Compose let orchestrators restart a hung container
  instead of serving errors forever.
