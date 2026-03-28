# GitOps Architecture Overview

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                      DEVELOPER WORKFLOW                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  Code Repo ──▶ CI Pipeline ──▶ Build Image ──▶ Push to Registry │
│                              │                                   │
│                              ▼                                   │
│  GitOps Repo ◀────── PR/Merge ──────▶ Security Scan             │
│       │                                                          │
│       ▼                                                          │
│  GitOps Controller (ArgoCD/Flux)                                │
│       │                                                          │
│       ▼                                                          │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │              KUBERNETES CLUSTER                          │    │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐      │    │
│  │  │Development  │  │  Staging    │  │ Production  │      │    │
│  │  │  Namespace  │  │  Namespace  │  │  Namespace  │      │    │
│  │  └─────────────┘  └─────────────┘  └─────────────┘      │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

## Components

### GitOps Controller
- **ArgoCD** or **Flux CD**
- Watches Git repository for changes
- Syncs cluster state to match Git

### CI Pipeline
- **GitHub Actions**
- Builds container images
- Runs security scans
- Updates GitOps repo with new image tags

### Policy Engine
- **OPA Gatekeeper** or **Kyverno**
- Enforces policies on admission
- Prevents non-compliant deployments

### Secrets Management
- **SOPS** for encryption at rest
- **Vault** or **External Secrets** for runtime

## Git Repository Structure

```
gitops/
├── clusters/           # Cluster-specific configs
├── infrastructure/     # Shared infrastructure
├── environments/       # Environment values
└── policies/           # Policy definitions
```

## Deployment Flow

1. Developer commits code to app repo
2. CI builds image, pushes to registry
3. CI creates PR in GitOps repo with new image tag
4. PR reviewed and merged
5. GitOps controller detects change
6. Controller syncs cluster to match Git
7. Application deployed with new image

## Security Layers

| Layer | Tool | Purpose |
|-------|------|---------|
| CI Security | Trivy | Image scanning |
| Git Policies | OPA/Kyverno | Admission control |
| Secrets | SOPS/Vault | Encryption |
| Network | NetworkPolicies | Traffic isolation |
| RBAC | Kubernetes RBAC | Access control |
