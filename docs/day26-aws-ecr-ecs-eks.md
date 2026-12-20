# Day 26 - AWS ECR, ECS and EKS

## Objectives

- Understand AWS Elastic Container Registry.
- Create a private ECR repository.
- Authenticate Docker with AWS ECR.
- Push KubeOps Docker image to ECR.
- Understand AWS ECS architecture.
- Understand AWS EKS architecture.
- Compare ECS and EKS.

## ECR Implementation

Repository Name: kubeops-api

AWS Region: ap-south-1

Docker Image:
joy2360/kubeops-api:v3

ECR Image Tag:
day26-v1

## ECR Implementation Steps

1. Verified AWS CLI authentication.
2. Created private ECR repository.
3. Configured image scanning.
4. Configured immutable image tags.
5. Configured AES256 encryption.
6. Authenticated Docker with ECR.
7. Tagged existing KubeOps Docker image.
8. Pushed Docker image to ECR.
9. Verified image using AWS CLI.

## ECS Concepts

- ECS Cluster
- Task Definition
- ECS Task
- ECS Service
- Fargate
- EC2 Launch Type

## EKS Concepts

- EKS Cluster
- Control Plane
- Worker Nodes
- Node Groups
- Kubernetes Deployments
- Services
- Ingress

## Architecture Decision

KubeOps will use AWS EKS for Kubernetes
orchestration.

AWS ECR will store container images.

Terraform infrastructure provisioning
will be implemented on Day 27.

GitHub Actions AWS integration will be
implemented on Day 28.

End-to-end AWS deployment will be
implemented on Day 29.

## Cost Considerations

Avoid unnecessary AWS infrastructure.

No EKS cluster or NAT Gateway created
during Day 26.

ECR storage and image transfer costs
should be monitored.