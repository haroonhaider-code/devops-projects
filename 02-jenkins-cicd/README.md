# 02 — Jenkins CI/CD Pipeline

[← All projects](../README.md)

A declarative Jenkins pipeline that checks out code, builds and tests it,
builds a Docker image, pushes it to a registry, and deploys it.

## Files

- `Jenkinsfile` — the full declarative pipeline.

## Prerequisites

- Jenkins with the Docker Pipeline plugin
- Docker on the Jenkins agent
- A container registry account and a Jenkins credential for it

## Pipeline stages

1. **Checkout** — pull the source from Git.
2. **Build** — install dependencies / compile (placeholder command).
3. **Test** — run the test suite; the pipeline stops if tests fail.
4. **Docker Build** — build the image tagged with the build number.
5. **Docker Push** — push to the registry using Jenkins credentials.
6. **Deploy** — roll out the new image (placeholder SSH/kubectl step).

## Before you run it

Replace the placeholders in the `Jenkinsfile`:

- `IMAGE_NAME` — your Docker Hub / registry image name.
- `docker-registry-creds` — a Jenkins username/password credential ID.
- Build/test commands for your stack (npm, mvn, pytest, ...).
- The deploy step for your target (SSH host, Kubernetes cluster, ...).

## What I learned

- Tag images with the build number, never only `latest`, so rollbacks are
  one command.
- Keep secrets in Jenkins credentials, never in the Jenkinsfile.
- A fast failing test stage saves more time than any other stage.
