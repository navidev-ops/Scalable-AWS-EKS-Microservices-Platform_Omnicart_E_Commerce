# OmniCart — Automation Scripts

Collection of Bash and Python scripts for deployment, health checks, backups, and environment management.

## Scripts

| Script | Purpose |
|--------|---------|
| `bash/deploy/deploy.sh` | Build → ECR push → Helm deploy |
| `bash/deploy/blue_green_deploy.sh` | Blue/green cutover |
| `bash/health/health_check.sh` | Check all service health endpoints |
| `bash/backup/backup_verify.sh` | Verify RDS backup freshness |
| `bash/bootstrap/env_bootstrap.sh` | Bootstrap a new environment end-to-end |
| `python/deploy_helper.py` | Orchestrate multi-service deployments with dependency ordering |

## Examples

```bash
# Deploy user service to dev
./bash/deploy/deploy.sh user dev v1.0.0

# Check health of all services in staging
./bash/health/health_check.sh omnicart-staging

# Verify prod backup
./bash/backup/backup_verify.sh prod

# Python multi-service deploy
python python/deploy_helper.py staging v1.2.3 --services user product cart
```
