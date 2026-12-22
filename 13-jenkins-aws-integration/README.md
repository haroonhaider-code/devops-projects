# 13 — Integrate CI Server with AWS Services

Connect Jenkins to AWS the safe way: push images to ECR and deploy to
ECS using an IAM role with least-privilege permissions, instead of
long-lived access keys pasted into job configs.

## Files

- `Jenkinsfile` — build, push to ECR, update the ECS service.
- `iam-policy.json` — least-privilege policy for the Jenkins role
  (placeholder account/region/repository).

## How it works

1. Jenkins runs on EC2 (or assumes a role) with the attached policy —
   no static AWS keys stored in Jenkins.
2. The pipeline logs Docker in to ECR with a short-lived token.
3. The image is tagged with the build number and pushed.
4. ECS is told to roll out the new task definition revision; the
   pipeline waits for the service to become stable.

## What I learned

- IAM roles beat access keys everywhere: they expire, they rotate,
  and there is nothing to leak in a screenshot.
- Scope the policy to one repository and one service. A CI server is
  a high-value target; its permissions should be boring.
- Tag images immutably (build number). `latest` in production makes
  "what changed?" unanswerable.
