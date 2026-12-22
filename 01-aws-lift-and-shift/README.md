# 01 — Lift & Shift Web App on AWS

[← All projects](../README.md)

Move a traditional multi-tier web application to AWS without re-architecting
it first ("lift and shift"), then improve it step by step.

## Target architecture

```
Users
  |
Route 53 (DNS)
  |
Application Load Balancer (public subnets, 2 AZs)
  |
Auto Scaling Group of EC2 app servers (private subnets)
  |                    |
RDS MySQL (private)   S3 (static assets / uploads)
```

- **Route 53** — DNS record pointing the domain at the load balancer.
- **Application Load Balancer** — HTTPS termination (ACM certificate),
  health checks on `/health`.
- **Auto Scaling Group + Launch Template** — EC2 app servers across two
  Availability Zones, scaling on CPU.
- **RDS MySQL** — managed database in private subnets, automated backups.
- **S3** — static files and user uploads, served through the app or
  CloudFront.
- **Security groups** — ALB allows 80/443 from the internet; app servers
  allow traffic only from the ALB; RDS allows 3306 only from app servers.

## Files

- `security-groups.md` — the security-group layout for this architecture.
- This README is the design and step-by-step lab guide; the AWS resources
  are created in the console or with your IaC tool of choice (see
  project 06 for the Terraform version of this pattern).

## Prerequisites

- An AWS sandbox account with a billing alarm set
- A domain you control (for Route 53 + ACM), or use the ALB DNS name for the lab
- Basic VPC, EC2, and RDS familiarity

## Steps

1. Create a VPC with public and private subnets in two AZs, an internet
   gateway, and a NAT gateway for private-subnet egress.
2. Launch one EC2 instance, install the app stack, verify it works, then
   create an AMI from it.
3. Create a Launch Template from the AMI and an Auto Scaling Group
   (min 2, desired 2, max 4) in the private subnets.
4. Create the Application Load Balancer in the public subnets, attach the
   ASG as its target group, and add the ACM HTTPS listener.
5. Move the database to RDS, point the app config at the RDS endpoint,
   and move uploads/static assets to S3.
6. Cut over DNS in Route 53 to the ALB and watch health checks and logs.

## What I learned

- Security groups should reference each other, not open ports to the world.
- Health checks must test the app, not just the port, or bad instances
  stay in rotation.
- Lift and shift gets you running fast, but session storage and local
  file uploads must move to shared services (RDS/S3) before scaling out.
- Tagging everything from day one makes cost tracking painless.

## Cleanup & cost

ALB, NAT gateway, RDS, and EC2 all bill hourly. When the lab is done, delete the Auto Scaling Group, load balancer, NAT gateway, RDS instance, and Elastic IPs, or the account keeps charging you for an idle stack.
