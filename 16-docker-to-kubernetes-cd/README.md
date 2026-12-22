# 16 — Continuous Delivery: Docker Changes to Kubernetes Pods

[← All projects](../README.md)

Close the loop: a code push builds a Docker image, pushes it to a
registry, and rolls it out to Kubernetes automatically, with the
rollout verified before the pipeline goes green.

## Files

- `Jenkinsfile` — build, push, deploy, verify rollout.
- `kustomization.yaml` — Kustomize overlay that pins the image tag,
  so the deployed version is visible in Git.
- `deployment.yaml` / `service.yaml` — the workload Kustomize renders;
  replace the image and namespace placeholders before applying.

## Prerequisites

- Jenkins with Docker and `kubectl` access to a lab cluster
- A container registry the cluster can pull from

## How it works

1. Jenkins builds the image tagged with the commit short SHA.
2. The image is pushed to the registry.
3. `kubectl set image` updates the Deployment; Kubernetes does a
   rolling update, old pods serving until new ones are ready.
4. `kubectl rollout status` gates the pipeline: if the new pods never
   become ready, the build fails and `kubectl rollout undo` is one
   command away.

## What I learned

- Immutable tags (commit SHA) make every deploy traceable and every
  rollback exact. Mutable tags make both guesswork.
- `rollout status` with a timeout turns "deployed" from a hope into
  a checked fact.
- Keep the manifest in Git (Kustomize/Helm) even if Jenkins applies
  it. The repo should always answer "what is running and why".
