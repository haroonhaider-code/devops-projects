# 08 — Re-architecture on AWS (PaaS & SaaS)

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
