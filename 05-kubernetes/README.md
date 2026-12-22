# 05 — Kubernetes Cluster Deployment

[← All projects](../README.md)

Deploy a web application to Kubernetes with the pieces a
production-style setup needs: namespace isolation, replicated Deployment, Service,
Ingress, resource limits, and health probes.

## Files

- `deployment.yaml` — namespace `devops-demo` + 3-replica Deployment.
- `service.yaml` — ClusterIP Service in front of the pods.
- `ingress.yaml` — Ingress routing a hostname to the Service.

## Prerequisites

- A lab Kubernetes cluster (kind, minikube, or a cloud sandbox)
- `kubectl` configured for that cluster
- An ingress controller if you want the Ingress to route traffic

## Apply it

```bash
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f ingress.yaml

kubectl -n devops-demo get pods,svc,ingress
kubectl -n devops-demo rollout status deployment/web-app
```

Replace the image name and ingress hostname with your own before
applying. For GitOps, point Argo CD at this folder; for packaging,
wrap these manifests in a Helm chart.

## What I learned

- Resource requests/limits are not optional in production; one noisy
  pod can starve a whole node.
- Readiness probes control traffic, liveness probes control restarts —
  mixing them up causes outage loops.
- Rolling updates with `maxUnavailable: 0` give zero-downtime deploys.
