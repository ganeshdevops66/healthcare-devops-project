# Architecture

```text
Users
  |
  v
Route 53 / DNS
  |
  v
AWS Application Load Balancer
  |
  v
AWS Load Balancer Controller / Ingress
  |
  v
EKS Cluster
  |
  +--> Healthcare Spring Boot Pods
  |
  +--> Kubernetes Service
  |
  v
RDS MySQL Private Subnet

CI/CD Flow:
Developer -> GitHub -> GitHub Actions/Jenkins -> Maven Build -> Docker Build -> Trivy Scan -> ECR -> Helm/ArgoCD -> EKS

Monitoring Flow:
EKS Pods -> Prometheus -> Grafana Dashboard -> Alertmanager/Email/Slack
```
