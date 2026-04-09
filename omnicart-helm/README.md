# OmniCart — Helm Charts

Kubernetes deployment packaging for all OmniCart microservices.

## Deploy a service
```bash
./scripts/deploy_service.sh user dev v1.2.3
```

## Create namespaces
```bash
./scripts/create_namespaces.sh
```

## Per-environment values
```
values/dev/user-service.yaml
values/prod/user-service.yaml
```
