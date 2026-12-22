# 09 — Automated Release Management (CI)

[← All projects](../README.md)

Continuous integration with proper release discipline: every merge to
main is built, tested, versioned, and tagged automatically, so any
build can be traced back to an exact commit.

## Files

- `Jenkinsfile` — CI pipeline: checkout, build, unit tests, version
  stamp, artifact archive, Git tag on success.
- `release.sh` — computes the next semantic version from the last tag.

## Prerequisites

- Jenkins with Git access to your repo
- Permission for the pipeline to push tags back to the repo

## How it works

1. A push triggers the pipeline.
2. The version is derived from the latest Git tag (`v1.4.2` -> next
   patch `v1.4.3`), never typed by hand.
3. Build and tests run; a red test stops the release.
4. The artifact is archived with the version in its name and the
   commit is tagged, so "which code is in production?" always has
   an exact answer.

## What I learned

- Manual version numbers drift. Deriving them from tags keeps the
  repo, the artifact, and the changelog in agreement.
- Tag only after tests pass. A tag on a broken commit poisons every
  later rollback decision.
- Keep CI fast: if developers wait 30 minutes, they stop merging
  small changes, and big merges break more.
