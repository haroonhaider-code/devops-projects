# 01 — Lift & Shift Web App on AWS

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
