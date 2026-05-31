# gitops-platform

A complete, production-ready GitOps platform using Terraform (infrastructure), ArgoCD (continuous delivery), and Kubernetes (runtime). Includes a sample application deployed through the full pipeline.

## Architecture

```
GitHub Push
    │
    ▼
GitHub Actions CI
  ├── Lint + Test
  ├── Build Docker image → GHCR
  └── Update image tag in k8s/overlays/
            │
            ▼ (ArgoCD polls Git)
        ArgoCD
            │
            ▼
    Kubernetes Cluster
      ├── dev namespace
      ├── staging namespace
      └── prod namespace (manual sync)
```

## Stack

| Layer | Tool | Purpose |
|-------|------|---------|
| Infrastructure | Terraform | EKS cluster, VPC, IAM |
| GitOps | ArgoCD | Continuous delivery from Git |
| Manifests | Kustomize | Environment-specific overlays |
| CI | GitHub Actions | Build, test, push images |
| App | Go/Node sample | Example application |

## Quick start (local with k3d)

```bash
# 1. Create local cluster
k3d cluster create gitops-demo --agents 2

# 2. Install ArgoCD
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# 3. Apply App-of-Apps
kubectl apply -f argocd/apps/app-of-apps.yaml

# 4. Get ArgoCD admin password
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d

# 5. Port forward ArgoCD UI
kubectl port-forward svc/argocd-server -n argocd 8080:443
# Open: https://localhost:8080
```

## Deploy to AWS EKS

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars

terraform init
terraform plan
terraform apply
```

## Repository structure

```
├── terraform/          # AWS EKS infrastructure
├── argocd/
│   ├── apps/           # App-of-Apps pattern
│   └── projects/       # ArgoCD Projects
├── k8s/
│   ├── base/           # Base Kubernetes manifests
│   └── overlays/       # Per-environment patches
│       ├── dev/
│       ├── staging/
│       └── prod/
└── .github/workflows/  # CI pipeline
```
