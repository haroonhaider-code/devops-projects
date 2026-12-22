# 08 — Re-architecture on AWS (PaaS & SaaS)

[← All projects](../README.md)

After lift and shift (project 01), re-architect the same web app using
managed AWS services so there are fewer servers to patch and scale.
This is a lab design exercise, not a deployed production system.

## Target architecture

```
Users
  |
CloudFront + S3 (static frontend)
  |
API Gateway -> Lambda (application logic)
  |
DynamoDB (data)   SQS (background jobs)   SES (email, SaaS)
```

- **S3 + CloudFront** — static frontend, no web server to maintain.
- **API Gateway + Lambda** — pay per request, scales to zero when idle.
- **DynamoDB** — managed NoSQL, on-demand capacity for spiky traffic.
- **SQS** — slow work (emails, reports) moves off the request path.
- **SES** — sending email as a service instead of running a mail server.

## Files

- `template.yaml` — a small AWS SAM starter template (API + Lambda +
  DynamoDB table) with placeholder names.

## Prerequisites

- An AWS sandbox account with a billing alarm set
- AWS SAM CLI if you want to deploy `template.yaml`
- Project 01 read first — this is the re-architecture of that app

## Steps to reproduce in a lab

1. Deploy the SAM template in a sandbox account and call the API.
2. Move one read-only endpoint from the old app to Lambda first.
3. Compare cost and latency with the EC2 version before moving writes.
4. Only then migrate data, with a rollback plan back to project 01.

## What I learned

- Re-architecture is a trade: less server work, more vendor lock-in.
  That trade is good for small teams, bad if you must stay portable.
- Start with the stateless parts. The database move is the risky part,
  not the compute move.
- "Serverless" still needs monitoring: CloudWatch alarms on Lambda
  errors and API 5xx are not optional.

## Cleanup & cost

Lambda, API Gateway, and DynamoDB on-demand are cheap at lab scale but not free forever. Delete the SAM stack (`sam delete`) and the S3/CloudFront pieces when you finish experimenting.
