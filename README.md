# KubeOps

KubeOps is a Kubernetes Deployment Management and Monitoring Platform.

## Project Overview

A centralized platform designed to manage and monitor Kubernetes workloads.

## Planned Features

- Kubernetes namespace monitoring
- Pod and deployment monitoring
- Deployment scaling
- Rolling restarts
- Pod log retrieval
- Kubernetes event monitoring
- Prometheus and Grafana integration
- Role-Based Access Control (RBAC)

## Technology Stack

- Java 21
- Spring Boot
- React
- Kubernetes
- Docker
- Helm
- Prometheus
- Grafana
- GitHub Actions
- Terraform

## Project Structure

```text
KubeOps/
├── backend/
├── frontend/
├── k8s/
├── helm/
├── docs/
└── README.md

## Monitoring and Alerting

KubeOps implements application monitoring using
Prometheus and Grafana.

### Monitoring Components

- Prometheus for metrics collection.
- Grafana for metrics visualization.
- Spring Boot Actuator for application metrics.
- ServiceMonitor for Prometheus service discovery.
- PrometheusRule for Kubernetes alerting.

### Alerting

Implemented alerts:

1. Application availability monitoring.
2. Pod restart monitoring.
3. Pod readiness monitoring.
4. Deployment replica availability monitoring.

### Grafana

Grafana dashboards provide visibility into
application and Kubernetes metrics.

Dashboard configuration is maintained in:

monitoring/dashboards/

