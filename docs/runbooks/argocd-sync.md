# ArgoCD Sync Runbook

## Manual Sync Procedure

### Sync Single Application

```bash
# Get application status
argocd app get <app-name>

# Sync application
argocd app sync <app-name>

# Wait for sync to complete
argocd app wait <app-name> --sync
```

### Sync All Applications

```bash
# List all apps
argocd app list

# Sync all
for app in $(argocd app list -o name); do
  argocd app sync $app
done
```

### Troubleshooting Failed Sync

1. **Check application status**
   ```bash
   argocd app get <app-name>
   ```

2. **View sync logs**
   ```bash
   argocd app logs <app-name>
   ```

3. **Check resource events**
   ```bash
   kubectl get events -n <namespace> --sort-by='.lastTimestamp'
   ```

4. **Common issues**
   - Resource conflicts: Check for existing resources
   - Image pull errors: Verify image exists and credentials
   - Policy violations: Check OPA/Kyverno logs
   - Resource quotas: Check namespace quotas

### Force Sync (Use with caution)

```bash
argocd app sync <app-name> --force
```

### Rollback

```bash
# Get sync history
argocd app history <app-name>

# Rollback to previous revision
argocd app rollback <app-name> <revision>
```
