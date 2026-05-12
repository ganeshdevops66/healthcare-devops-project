# Healthcare DevOps Platform

End-to-end DevOps project for a Healthcare Patient Management System using AWS, Terraform, Docker, Kubernetes, Helm, ArgoCD, GitHub Actions, Jenkins, Prometheus, Grafana, and CloudWatch.

## Project Use Case

This healthcare application manages patient data through REST APIs. The DevOps implementation automates infrastructure, build, containerization, security scanning, deployment, monitoring, and GitOps release flow.

## Tech Stack

- Java 17 Spring Boot
- Docker
- AWS ECR
- AWS EKS
- AWS RDS MySQL
- Terraform
- Kubernetes
- Helm
- ArgoCD
- GitHub Actions
- Jenkins
- Trivy
- Prometheus and Grafana

## Repository Structure

```text
healthcare-devops-platform/
├── app/                         # Spring Boot healthcare API
├── terraform/                   # AWS infrastructure as code
│   ├── modules/                 # VPC, EKS, RDS, ECR modules
│   └── environments/dev/        # Dev environment
├── helm/healthcare-app/         # Helm chart
├── argocd/                      # ArgoCD application manifest
├── k8s/                         # Common Kubernetes manifests
├── monitoring/                  # Prometheus and Grafana setup
├── .github/workflows/ci-cd.yml  # GitHub Actions pipeline
├── Jenkinsfile                  # Jenkins pipeline
└── README.md
```

## API Endpoints

```bash
GET    /api/patients/health
GET    /api/patients
POST   /api/patients
GET    /api/patients/{id}
DELETE /api/patients/{id}
```

Sample POST request:

```bash
curl -X POST http://localhost:8080/api/patients \
  -H "Content-Type: application/json" \
  -d '{"name":"Ravi Kumar","age":35,"gender":"Male","phone":"9999999999","disease":"Fever"}'
```

## Run Locally

```bash
cd app
mvn spring-boot:run
```

Test health endpoint:

```bash
curl http://localhost:8080/api/patients/health
```

## Docker Build and Run

```bash
docker build -t healthcare-app ./app
docker run -p 8080:8080 healthcare-app
```

## Terraform Deployment

```bash
cd terraform/environments/dev
terraform init
terraform plan -var="db_password=YourStrongPassword123"
terraform apply -var="db_password=YourStrongPassword123" -auto-approve
```

Update kubeconfig:

```bash
aws eks update-kubeconfig --region ap-south-1 --name healthcare-devops-dev-eks
```

## Helm Deployment

Update `helm/healthcare-app/values.yaml`:

```yaml
image:
  repository: <aws-account-id>.dkr.ecr.ap-south-1.amazonaws.com/healthcare-devops-dev
  tag: latest

env:
  DB_URL: jdbc:mysql://<rds-endpoint>:3306/healthcaredb
  DB_USERNAME: admin
  DB_PASSWORD: YourStrongPassword123
```

Install application:

```bash
helm upgrade --install healthcare-app helm/healthcare-app -n healthcare --create-namespace
```

Check resources:

```bash
kubectl get all -n healthcare
kubectl get ingress -n healthcare
```

## ArgoCD Deployment

Install ArgoCD:

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

Update `argocd/healthcare-app.yaml` with your GitHub repo URL, then apply:

```bash
kubectl apply -f argocd/healthcare-app.yaml
```

## GitHub Actions Secrets

Add these secrets in GitHub repository settings:

```text
AWS_ACCESS_KEY_ID
AWS_SECRET_ACCESS_KEY
```

## Jenkins Requirements

Install tools on Jenkins server:

```text
Java 17
Maven
Docker
AWS CLI
Trivy
Git
```

Required Jenkins credentials:

```text
AWS credentials configured on Jenkins server or using IAM role
Docker permission for Jenkins user
```

## Monitoring Setup

Install Prometheus:

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install prometheus prometheus-community/prometheus -n monitoring --create-namespace -f monitoring/prometheus/values.yaml
```

Install Grafana:

```bash
helm repo add grafana https://grafana.github.io/helm-charts
helm install grafana grafana/grafana -n monitoring
```

## Interview Explanation

I developed a healthcare patient management DevOps project where the application was built using Spring Boot and containerized with Docker. I automated AWS infrastructure using Terraform, including VPC, EKS, RDS, and ECR. CI/CD was implemented using GitHub Actions and Jenkins to build the application, scan Docker images using Trivy, push images to ECR, and deploy to Kubernetes. Helm was used for Kubernetes packaging, and ArgoCD was configured for GitOps-based deployment. Monitoring was implemented using Prometheus and Grafana.

## Resume Points

- Designed and implemented an end-to-end Healthcare DevOps project using AWS, Terraform, Docker, Kubernetes, Helm, ArgoCD, and CI/CD pipelines.
- Automated AWS infrastructure provisioning using Terraform modules for VPC, EKS, RDS, and ECR.
- Containerized a Spring Boot healthcare API using Docker and pushed images to AWS ECR.
- Deployed the application on AWS EKS using Kubernetes manifests and Helm charts.
- Configured GitOps deployment using ArgoCD for automated synchronization from GitHub to EKS.
- Integrated Trivy scanning into CI/CD pipeline to identify container vulnerabilities.
- Implemented monitoring setup using Prometheus and Grafana for application and cluster visibility.
