# 11 — Ansible for AWS Cloud Automation

[← All projects](../README.md)

Use Ansible not only to configure servers (project 03) but to create
the AWS stack itself: security group, EC2 instance, and tags, all from
one playbook run in a lab account.

## Files

- `aws_stack.yml` — playbook using the `amazon.aws` collection.
- `vars.yml` — every account-specific value as a placeholder variable.

## Prerequisites

- Ansible plus the `amazon.aws` collection
- AWS credentials in your environment or an IAM role (never in Git)
- A sandbox account — this playbook creates real resources

## Before you run it

1. Install the collection: `ansible-galaxy collection install amazon.aws`
2. Put real values in `vars.yml` (region, AMI, key pair, subnet) and
   AWS credentials in your environment or an IAM role — never in Git.
3. Dry-run first: `ansible-playbook aws_stack.yml --check --diff`

## What I learned

- Idempotency matters even more in the cloud: re-running the playbook
  must not create a second instance. Name/tag-based lookups prevent it.
- `--check` mode is the cheapest review there is. Use it before every
  real run against an account you care about.
- Ansible is good at "make it so" tasks; for large, long-lived stacks
  Terraform (project 06) tracks state better. Knowing both is the point.

## Cleanup & cost

The playbook creates a real EC2 instance and security group. Terminate the instance and delete the group after the lab, and check the billing dashboard the next day.
