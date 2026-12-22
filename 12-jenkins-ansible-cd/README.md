# 12 — CI/CD with Jenkins + Ansible

[← All projects](../README.md)

Jenkins builds and tests; Ansible deploys. Splitting the jobs this way
means the deploy logic is reusable from a laptop, not trapped inside
a pipeline script.

## Files

- `Jenkinsfile` — build, test, then call Ansible for the deploy.
- `deploy.yml` — Ansible playbook that installs the new release and
  restarts the service, with a health check at the end.
- `inventory.ini` — placeholder target host.

## Prerequisites

- Jenkins and Ansible on the control node
- A target Linux host reachable over SSH with keys

## How it works

1. Jenkins checks out, builds, and runs tests.
2. The artifact is copied to the Ansible control node (or a shared
   artifact store) with the build number in its name.
3. Jenkins runs `ansible-playbook deploy.yml -e version=<build>`.
4. Ansible deploys to a versioned folder, flips a `current` symlink,
   restarts the service, and verifies `/health`. Rollback is flipping
   the symlink back.

## What I learned

- Versioned folders + symlink flip makes rollback instant and boring,
  which is exactly what you want at 2 a.m.
- Jenkins credentials should only reach the deploy step, not the whole
  pipeline. Smaller blast radius if a build script is compromised.
- If a deploy cannot run from your laptop in an emergency, it is too
  coupled to Jenkins.
