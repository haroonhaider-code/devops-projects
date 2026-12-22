# Security groups for project 01

Reference each group from the next one instead of opening ports to the
internet. Only the load balancer faces the public.

| Group | Inbound | Source | Why |
|-------|---------|--------|-----|
| `alb-sg` | 80, 443 | `0.0.0.0/0` | Public web traffic to the load balancer |
| `app-sg` | 80 (or your app port) | `alb-sg` only | App servers accept traffic only from the ALB |
| `app-sg` | 22 | your IP `/32` only | Admin SSH, or use SSM Session Manager instead |
| `db-sg` | 3306 | `app-sg` only | RDS MySQL reachable only from app servers |

Rules of thumb:

- No security group except the ALB's should allow `0.0.0.0/0` inbound.
- Database and app subnets are private; egress goes through a NAT
  gateway, inbound comes only through the ALB.
- Tag every group with the project name so cost and cleanup reviews
  can find them later.
