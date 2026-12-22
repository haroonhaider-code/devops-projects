# DevOps Projects

**17 hands-on DevOps learning builds** covering AWS, Jenkins CI/CD, Ansible,
Docker, Kubernetes, Terraform, and cloud security — each with starter code,
notes, and lab steps you can reproduce yourself.

![AWS](https://img.shields.io/badge/AWS-232F3E?style=flat&logo=amazonwebservices&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=flat&logo=jenkins&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=flat&logo=ansible&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=flat&logo=kubernetes&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=flat&logo=terraform&logoColor=white)

By **Haroon Haider** — Network & Infrastructure Engineer @ FAST NUCES,
Chiniot-Faisalabad Campus, Pakistan.
[Portfolio](https://haroonhaider.cv/) ·
[LinkedIn](https://www.linkedin.com/in/haroonhaider-it) ·
[GitHub](https://github.com/haroonhaider-code)

## What's inside

The projects follow one application through the full DevOps lifecycle:
set up locally, run it on AWS, automate build and release with Jenkins,
configure servers with Ansible, containerize with Docker, orchestrate with
Kubernetes, provision infrastructure with Terraform, and secure the result.

```mermaid
flowchart LR
    A[Local setup] --> B[AWS lift & shift]
    B --> C[Jenkins CI/CD]
    C --> D[Ansible automation]
    D --> E[Docker]
    E --> F[Kubernetes]
    F --> G[Terraform IaC]
    G --> H[AWS security]
```

Every project is self-contained and also lives in its own repository
(linked in the tables below), with a README explaining the architecture,
prerequisites, steps, and what I learned, plus the starter artifact for
that topic (Jenkinsfile, playbook, manifests, Dockerfile, Terraform, …).
The numbered folders in this index repo mirror the same content, so the
whole series can also be browsed or cloned in one place.

## Projects

### Foundations

| # | Project | Main tools |
|---|---------|------------|
| 07 | [Automated Local Setup](https://github.com/haroonhaider-code/devops-07-local-automated-setup) | Bash, Make, Linux |

### AWS

| # | Project | Main tools |
|---|---------|------------|
| 01 | [Lift & Shift Web App on AWS](https://github.com/haroonhaider-code/devops-01-aws-lift-and-shift) | EC2, ALB, Auto Scaling, RDS, S3, Route 53 |
| 08 | [Re-architecture on AWS (PaaS & SaaS)](https://github.com/haroonhaider-code/devops-08-aws-rearchitecture-paas-saas) | Lambda, API Gateway, DynamoDB, S3 |
| 17 | [AWS Security Best Practices](https://github.com/haroonhaider-code/devops-17-aws-security-best-practices) | IAM, S3, security groups, AWS CLI |

### CI/CD with Jenkins

| # | Project | Main tools |
|---|---------|------------|
| 02 | [Jenkins CI/CD Pipeline](https://github.com/haroonhaider-code/devops-02-jenkins-cicd) | Jenkins, Docker, Git |
| 09 | [Automated Release Management (CI)](https://github.com/haroonhaider-code/devops-09-ci-release-management) | Jenkins, Git tags, SemVer |
| 10 | [Continuous Delivery with Testing](https://github.com/haroonhaider-code/devops-10-cd-with-testing) | Jenkins, Docker, smoke tests |
| 12 | [CI/CD with Jenkins + Ansible](https://github.com/haroonhaider-code/devops-12-jenkins-ansible-cd) | Jenkins, Ansible, systemd |
| 13 | [Integrate CI Server with AWS](https://github.com/haroonhaider-code/devops-13-jenkins-aws-integration) | Jenkins, ECR, ECS, IAM roles |
| 16 | [Docker to Kubernetes Continuous Delivery](https://github.com/haroonhaider-code/devops-16-docker-to-kubernetes-cd) | Jenkins, Docker, kubectl, Kustomize |

### Ansible

| # | Project | Main tools |
|---|---------|------------|
| 03 | [Ansible Configuration Management](https://github.com/haroonhaider-code/devops-03-ansible) | Ansible, Nginx, Linux |
| 11 | [Ansible for AWS Cloud Automation](https://github.com/haroonhaider-code/devops-11-ansible-aws-automation) | Ansible, amazon.aws, EC2 |

### Containers & Kubernetes

| # | Project | Main tools |
|---|---------|------------|
| 04 | [Docker Containerization](https://github.com/haroonhaider-code/devops-04-docker) | Docker, Docker Compose, Nginx |
| 14 | [Docker Local Development Workflow](https://github.com/haroonhaider-code/devops-14-docker-local-dev-workflow) | Docker Compose, PostgreSQL |
| 05 | [Kubernetes Cluster Deployment](https://github.com/haroonhaider-code/devops-05-kubernetes) | Kubernetes, Ingress, probes |
| 15 | [Java Web App on Kubernetes](https://github.com/haroonhaider-code/devops-15-java-app-on-kubernetes) | Kubernetes, Java, Actuator |

### Infrastructure as Code

| # | Project | Main tools |
|---|---------|------------|
| 06 | [Terraform AWS Infrastructure](https://github.com/haroonhaider-code/devops-06-terraform-aws) | Terraform, AWS VPC, EC2 |

## How to use this repo

1. Pick a project from the tables below and read its README first — architecture,
   prerequisites, and steps are all there.
2. Replace every placeholder (account IDs, image names, domains, key
   pairs, hostnames) with your own lab values. Placeholders are marked
   with `<angle-brackets>` or `TODO` comments.
3. Run it in a lab or sandbox account, never straight against anything
   you care about. AWS projects include a cleanup note so lab resources
   do not keep billing you.
4. Compare with the next project in the series to see how the same app
   evolves from servers to containers to Kubernetes.

## Prerequisites

Depending on the project: a Linux machine or VM, Git, Docker, kubectl
with a lab cluster (kind/minikube is enough), Ansible, Terraform, a
Jenkins instance, and an AWS sandbox account with a billing alarm set.
Project [07](https://github.com/haroonhaider-code/devops-07-local-automated-setup)
automates installing the local toolchain.

## About these projects

These are hands-on learning builds, created by following the
[techntricks/mdevops-projects](https://github.com/techntricks/mdevops-projects)
project series, with my own starter code, notes, and configuration written
from scratch. Each folder explains the architecture, the steps, and what I
learned, so the setup can be reproduced in a lab or cloud account.

> **Note:** replace every placeholder (account IDs, image names, domains,
> key pairs) with your own values before running anything. No real
> credentials are stored in this repository.
