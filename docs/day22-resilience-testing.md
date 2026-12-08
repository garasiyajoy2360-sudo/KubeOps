# Day 22 - Kubernetes Resilience Testing

## Objective

Validate Kubernetes application recovery,
deployment reliability and troubleshooting.

## Tests Performed

### 1. Pod Self-Healing
- Manually deleted application pod.
- Kubernetes recreated the missing replica.
- Verified desired replica count.

### 2. Application Recovery
- Simulated pod replacement.
- Verified application startup.
- Validated Spring Boot Actuator health.

### 3. Failed Deployment
- Deployed an invalid container image.
- Observed ImagePullBackOff.
- Investigated Kubernetes events.
- Successfully rolled back deployment.

### 4. Health Probes
- Inspected readiness probe.
- Inspected liveness probe.
- Verified health endpoint.

### 5. Automated Testing
- Created resilience test script.
- Automated Deployment and health checks.

## Key Learnings

- Kubernetes self-healing.
- ReplicaSet reconciliation.
- Deployment rollout and rollback.
- ImagePullBackOff troubleshooting.
- Readiness and liveness probes.
- Kubernetes event analysis.

## Tools Used

- Kubernetes
- kubectl
- Helm
- Docker
- Spring Boot Actuator
- Git Bash
