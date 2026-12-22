# 17 — AWS Security Best Practices

[← All projects](../README.md)

The security pass over everything built in this series: identity,
network, data, and auditing. Written as a checklist I can re-run in a
lab account, with a read-only audit script.

## Prerequisites

- AWS CLI configured with read-only credentials for the audit script
- A sandbox account to practise on before auditing anything real

## Checklist

**Identity**
- [ ] Root account has MFA and is not used for daily work.
- [ ] Humans sign in through IAM Identity Center / IAM users with MFA.
- [ ] Servers and pipelines use IAM roles, not access keys (project 13).
- [ ] Policies are least-privilege and scoped to specific resources.

**Network**
- [ ] SSH/RDP open only to my IP, never `0.0.0.0/0` (project 11).
- [ ] Databases in private subnets, reachable only from app servers.
- [ ] Security groups reference each other instead of wide CIDRs.

**Data**
- [ ] S3 buckets block public access unless intentionally a website.
- [ ] EBS/RDS encryption at rest on; TLS everywhere in transit.
- [ ] Secrets in Secrets Manager / SSM, never in Git or AMIs.

**Audit & cost**
- [ ] CloudTrail on in all regions, logs to a locked-down bucket.
- [ ] Billing alarm set before experimenting (lab accounts included).
- [ ] Unused keys, users, and security groups reviewed monthly.

## Files

- `iam-policy.json` — example least-privilege read-only audit policy.
- `aws_security_check.sh` — read-only AWS CLI checks (public S3,
  open SSH, root MFA, old access keys). It changes nothing.

## What I learned

- Most cloud breaches are boring: public buckets, leaked keys, open
  SSH. The checklist exists because boring is what actually happens.
- Security groups and IAM policies are code. Review them like code.
- A billing alarm is a security control: a compromised account usually
  announces itself on the invoice first.

## Cleanup & cost

The audit script is read-only and creates nothing, so there is nothing to clean up. Fix findings in a sandbox first; never experiment with IAM or security groups on an account you depend on.
