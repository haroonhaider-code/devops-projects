# 15 — Deploy a Java Web App on Kubernetes

[← All projects](../README.md)

Project 05 built the cluster pieces. This one deploys a real Java
(Spring Boot style) application on it: ConfigMap for settings, Secret
references for passwords, Actuator health probes, and JVM-aware
resource limits.

## Files

- `configmap.yaml` — non-secret app configuration.
- `deployment.yaml` — 2 replicas, probes, resources, env from
  ConfigMap and a Secret you create yourself.
- `service.yaml` — ClusterIP Service on port 8080.

## Prerequisites

- A lab Kubernetes cluster and `kubectl`
- Your own Java app image pushed to a registry you can pull from

## Apply it in a lab cluster

```bash
kubectl create namespace java-lab
kubectl -n java-lab create secret generic app-secrets \
  --from-literal=db-password='<choose-a-lab-password>'
kubectl -n java-lab apply -f configmap.yaml -f deployment.yaml -f service.yaml
kubectl -n java-lab rollout status deployment/java-app
kubectl -n java-lab port-forward svc/java-app 8080:8080
curl http://localhost:8080/actuator/health
```

Replace the image name with your own build before applying.

## What I learned

- Java needs memory headroom: set container limits above the JVM heap
  (`-Xmx`) or the kernel OOM-kills the pod under load.
- Actuator readiness/liveness endpoints are made for Kubernetes
  probes; use them instead of guessing with TCP checks.
- Config in ConfigMaps, passwords in Secrets, and neither baked into
  the image. The same image then runs in every environment.
