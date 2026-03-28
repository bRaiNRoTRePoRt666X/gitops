# GitOps Repository

> Infrastructure as Code • Declarative • Automated • Auditable

## 🚀 Overview

This is a **GitOps** repository for managing Kubernetes infrastructure and applications.
All changes flow through Git, with automated sync to clusters.

## 📁 Structure

```
gitops/
├── clusters/                 # Cluster configurations
│   ├── production/           # Production cluster
│   │   ├── apps/
│   │   │   ├── infrastructure/  # Core infra (networking, storage)
│   │   │   ├── workloads/       # Application workloads
│   │   │   └── observability/   # Monitoring, logging, tracing
│   ├── staging/            # Staging cluster
│   └── development/        # Dev cluster
│
├── infrastructure/           # IaC definitions
│   ├── terraform/          # Terraform modules
│   ├── helm-charts/        # Custom Helm charts
│   └── kustomize/          # Kustomize overlays
│
├── pipelines/                # CI/CD pipelines
│   ├── ci/                 # Continuous Integration
│   ├── cd/                 # Continuous Deployment
│   └── security/           # Security scanning
│
├── policies/                 # Policy as Code
│   ├── opa/                # Open Policy Agent
│   ├── kyverno/            # Kyverno policies
│   └── admission/          # Admission controllers
│
├── secrets/                  # Secrets management
│   ├── sops/               # SOPS encrypted secrets
│   └── vault/              # Vault configurations
│
├── environments/             # Environment configs
│   ├── prod/               # Production values
│   ├── staging/            # Staging values
│   └── dev/                # Development values
│
├── monitoring/               # Observability
│   ├── dashboards/         # Grafana dashboards
│   ├── alerts/             # Alertmanager configs
│   └── rules/              # Prometheus rules
│
├── docs/                     # Documentation
│   ├── runbooks/           # Operational runbooks
│   ├── architecture/       # System architecture
│   └── sop/                # Standard operating procedures
│
├── scripts/                  # Automation scripts
│   ├── bootstrap/          # Cluster bootstrap
│   ├── deploy/             # Deployment scripts
│   └── validate/           # Validation scripts
│
└── .github/workflows/        # GitHub Actions
```

## 🔄 GitOps Flow

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Developer  │────▶│  Pull Request │────▶│    Merge     │
│   commits    │     │   Review CI   │     │    to main   │
└──────────────┘     └──────────────┘     └──────────────┘
                                                 │
                                                 ▼
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Cluster    │◀────│  ArgoCD/     │◀────│   GitOps     │
│   Synced     │     │  Flux CD     │     │   Controller │
└──────────────┘     └──────────────┘     └──────────────┘
```

## 🛠️ Tools

| Category | Tools |
|----------|-------|
| **GitOps Engine** | ArgoCD, Flux CD |
| **IaC** | Terraform, Pulumi |
| **Packaging** | Helm, Kustomize |
| **Policies** | OPA Gatekeeper, Kyverno |
| **Secrets** | SOPS, Vault, External Secrets |
| **CI/CD** | GitHub Actions, Tekton |
| **Monitoring** | Prometheus, Grafana, Alertmanager |

## 🚦 Getting Started

### Prerequisites

- Kubernetes cluster (1.25+)
- kubectl configured
- GitOps controller (ArgoCD/Flux)
- Helm v3+

### Bootstrap Cluster

```bash
# Install GitOps controller
./scripts/bootstrap/argocd.sh

# Sync applications
./scripts/deploy/sync-all.sh

# Validate deployment
./scripts/validate/cluster.sh
```

### Deploy Application

```bash
# Add new application
kubectl apply -f clusters/production/apps/workloads/my-app/

# Or via Helm
helm upgrade --install my-app ./infrastructure/helm-charts/my-app \
  -f environments/prod/my-app-values.yaml
```

## 🔒 Security

- All secrets encrypted with SOPS
- Policy enforcement via OPA/Kyverno
- RBAC configured per namespace
- Network policies applied
- Image scanning in CI

## 📊 Monitoring

- Prometheus metrics collection
- Grafana dashboards
- Alertmanager routing
- Log aggregation (Loki/ELK)

## 📄 License

MIT
