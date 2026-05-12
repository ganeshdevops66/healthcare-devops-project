# Grafana Setup

Install Grafana using Helm:

```bash
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm install grafana grafana/grafana -n monitoring --create-namespace
```

Default dashboards to import:
- Kubernetes Cluster Monitoring
- JVM Micrometer Dashboard
- AWS ALB Dashboard
