"""
OmniCart - Python Deployment Helper
Orchestrates multi-service deployments with ordering and health checks.
"""

import subprocess
import sys
import json
import logging
from typing import List

logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s")
logger = logging.getLogger(__name__)

# Deployment order respects service dependencies
DEPLOYMENT_ORDER = [
    "user",
    "product",
    "notification",
    "cart",
    "order",
    "payment",
    "admin",
    "search",
]

PORTS = {
    "user": 8001, "product": 8002, "cart": 8003, "order": 8004,
    "payment": 8005, "notification": 8006, "admin": 8007, "search": 8008,
}


def run(cmd: str, check=True) -> subprocess.CompletedProcess:
    logger.info("$ %s", cmd)
    return subprocess.run(cmd, shell=True, check=check, capture_output=True, text=True)


def check_service_health(service: str, namespace: str) -> bool:
    """Verify a service's health endpoint via kubectl exec."""
    try:
        pod = run(f"kubectl get pods -n {namespace} -l app.kubernetes.io/name={service}-service "
                  f"-o jsonpath='{{.items[0].metadata.name}}'").stdout.strip()
        if not pod:
            logger.error("No pod found for %s-service", service)
            return False
        port = PORTS[service]
        result = run(f"kubectl exec -n {namespace} {pod} -- "
                     f"curl -sf http://localhost:{port}/health")
        data = json.loads(result.stdout)
        healthy = data.get("status") == "healthy"
        logger.info("%s-service health: %s", service, "✔" if healthy else "✗")
        return healthy
    except Exception as e:
        logger.error("Health check failed for %s: %s", service, e)
        return False


def deploy_service(service: str, env: str, tag: str) -> bool:
    """Deploy a single microservice."""
    logger.info("Deploying %s-service to %s (tag: %s)", service, env, tag)
    result = run(f"bash ./bash/deploy/deploy.sh {service} {env} {tag}", check=False)
    if result.returncode != 0:
        logger.error("Deploy failed for %s:\n%s", service, result.stderr)
        return False
    return check_service_health(service, f"omnicart-{env}")


def deploy_all(env: str, tag: str, services: List[str] = None) -> None:
    """Deploy all services in dependency order."""
    to_deploy = services or DEPLOYMENT_ORDER
    failed = []

    for service in to_deploy:
        if service not in DEPLOYMENT_ORDER:
            logger.warning("Unknown service: %s — skipping", service)
            continue
        success = deploy_service(service, env, tag)
        if not success:
            failed.append(service)
            logger.error("FAILED: %s-service", service)

    print("\n=== Deployment Summary ===")
    for s in to_deploy:
        status = "✗ FAILED" if s in failed else "✔ OK"
        print(f"  {s}-service: {status}")

    if failed:
        logger.error("Deployment finished with %d failure(s)", len(failed))
        sys.exit(1)
    else:
        logger.info("All services deployed successfully ✔")


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description="OmniCart deploy helper")
    parser.add_argument("env", help="Target environment (dev/qa/staging/prod)")
    parser.add_argument("tag", help="Docker image tag")
    parser.add_argument("--services", nargs="+", help="Specific services to deploy")
    args = parser.parse_args()
    deploy_all(args.env, args.tag, args.services)
