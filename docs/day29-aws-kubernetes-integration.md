\# Day 29 – AWS ECR and Kubernetes Integration



\## 1. Objective



The objective of Day 29 was to integrate Amazon Elastic Container Registry (ECR) with the existing KubeOps Kubernetes environment.



This integration enables Kubernetes to authenticate with a private AWS ECR repository and pull container images for application deployment.



\### Key learning objectives

\- Understand AWS ECR authentication.

\- Integrate private container registries with Kubernetes.

\- Configure Kubernetes ImagePullSecrets.

\- Deploy private ECR-hosted Docker images.

\- Troubleshoot image-pulling failures.

\- Understand ECR authentication token expiration.

\- Integrate image-pull configuration with Helm.



\---



\## 2. Architecture



The integration follows this workflow:



```text

&#x20;             AWS Cloud

&#x20;                 |

&#x20;                 |

&#x20;         Amazon ECR

&#x20;         (Private Repository)

&#x20;                 |

&#x20;                 |

&#x20;         ECR Authentication

&#x20;                 |

&#x20;                 |

&#x20;                 v

&#x20;       Kubernetes ImagePullSecret

&#x20;                 |

&#x20;                 |

&#x20;                 v

&#x20;         Kubernetes Cluster

&#x20;            (kind-kubeops)

&#x20;                 |

&#x20;                 |

&#x20;                 v

&#x20;          KubeOps Deployment

&#x20;                 |

&#x20;                 |

&#x20;                 v

&#x20;             KubeOps Pods

&#x20;                 |

&#x20;                 |

&#x20;                 v

&#x20;        Spring Boot Application

&#x20;                 |

&#x20;                 |

&#x20;                 v

&#x20;          Actuator Health UP

```



\---



\## 3. Infrastructure Configuration



| Component | Configuration |

|---|---|

| AWS Account | 783419536544 |

| AWS Region | ap-southeast-2 |

| AWS CLI Profile | kubeops |

| ECR Repository | kubeops-api |

| Kubernetes Cluster | kubeops |

| Kubernetes Context | kind-kubeops |

| Namespace | demo |

| Helm Release | kubeops |

| Kubernetes Secret | ecr-registry-secret |



\### ECR Repository URI



```text

783419536544.dkr.ecr.ap-southeast-2.amazonaws.com/kubeops-api

```



\---



\## 4. AWS Authentication



AWS authentication was performed using the AWS CLI.



```bash

aws sts get-caller-identity --profile kubeops

```



The command successfully verified the AWS account and assumed IAM role.



\### Generate ECR authentication token



```bash

aws ecr get-login-password \\

&#x20; --region ap-southeast-2 \\

&#x20; --profile kubeops

```



ECR authentication tokens are valid for approximately 12 hours.



\---



\## 5. Docker Authentication Troubleshooting



During ECR authentication, Docker returned:



```text

error saving credentials:

The stub received bad data.

```



\### Root cause investigation



\- AWS authentication was working.

\- ECR authentication token generation was successful.

\- Docker Engine was running successfully.

\- Docker Desktop was configured to use the Windows credential helper.

\- The credential-storage operation failed.



\### Troubleshooting performed



1\. Inspected Docker configuration.

2\. Identified the `credsStore: desktop` setting.

3\. Created a separate Docker configuration directory.

4\. Attempted to bypass Docker Desktop credential storage.

5\. Investigated Docker credential helper executables.



\### Resolution approach



Instead of depending on Docker's local credential manager, Kubernetes ImagePullSecret was configured directly using an AWS-generated ECR authentication token.



This bypasses the local Docker credential-storage issue.



\---



\## 6. Kubernetes ImagePullSecret



Kubernetes requires authentication credentials to pull images from private container registries.



A Docker registry secret was created using:



```bash

kubectl create secret docker-registry ecr-registry-secret \\

&#x20; --namespace demo \\

&#x20; --docker-server=783419536544.dkr.ecr.ap-southeast-2.amazonaws.com \\

&#x20; --docker-username=AWS \\

&#x20; --docker-password="$(aws ecr get-login-password --region ap-southeast-2 --profile kubeops)" \\

&#x20; --dry-run=client -o yaml | kubectl apply -f -

```



\### Verify the secret



```bash

kubectl get secret ecr-registry-secret -n demo

```



\### Verify secret type



```bash

kubectl describe secret ecr-registry-secret -n demo

```



Expected secret type:



```text

kubernetes.io/dockerconfigjson

```



\### Important consideration



ECR authentication tokens expire after approximately 12 hours.



The Kubernetes secret must therefore be refreshed periodically to maintain uninterrupted private image access.



\---



\## 7. Kubernetes Deployment Integration



The ImagePullSecret must be attached to the Kubernetes Deployment.



Example configuration:



```yaml

spec:

&#x20; template:

&#x20;   spec:

&#x20;     imagePullSecrets:

&#x20;       - name: ecr-registry-secret

```



This allows Kubernetes to authenticate with ECR when pulling private container images.



\### Verify deployment configuration



```bash

kubectl get deployment kubeops -n demo -o yaml

```



\---



\## 8. Private Image Deployment



The application image is hosted in Amazon ECR.



Example image reference:



```text

783419536544.dkr.ecr.ap-southeast-2.amazonaws.com/kubeops-api:<tag>

```



Deployment image updates can be performed using:



```bash

kubectl set image deployment/kubeops \\

&#x20; app=783419536544.dkr.ecr.ap-southeast-2.amazonaws.com/kubeops-api:<tag> \\

&#x20; -n demo

```



\### Verify rollout



```bash

kubectl rollout status deployment/kubeops -n demo

```



\### Verify pods



```bash

kubectl get pods -n demo

```



\---



\## 9. Application Health Verification



The Spring Boot application's health endpoint can be verified using Kubernetes port forwarding.



```bash

kubectl port-forward svc/kubeops 8080:8080 -n demo

```



Test the endpoint:



```bash

curl http://localhost:8080/actuator/health

```



Expected response:



```json

{

&#x20; "status": "UP"

}

```



\---



\## 10. Troubleshooting



\### ImagePullBackOff



Possible causes:



\- Incorrect ECR repository URI.

\- Incorrect image tag.

\- Expired ECR authentication token.

\- Missing ImagePullSecret.

\- Incorrect secret configuration.

\- Insufficient IAM permissions.



\### Diagnostic commands



```bash

kubectl get pods -n demo

```



```bash

kubectl describe pod <pod-name> -n demo

```



```bash

kubectl get secrets -n demo

```



```bash

kubectl get deployment kubeops -n demo -o yaml

```



\---



\## 11. Helm Integration



For reproducible deployments, ImagePullSecret configuration should be managed through Helm.



Example `values.yaml` configuration:



```yaml

imagePullSecrets:

&#x20; - name: ecr-registry-secret

```



Deployment template:



```yaml

{{- with .Values.imagePullSecrets }}

&#x20;     imagePullSecrets:

&#x20;       {{- toYaml . | nindent 8 }}

{{- end }}

```



Validate the Helm chart:



```bash

helm lint ./helm/kubeops

```



Render manifests:



```bash

helm template kubeops ./helm/kubeops \\

&#x20; -n demo \\

&#x20; -f ./helm/kubeops/values-local.yaml

```



\---



\## 12. Production Considerations



The manual ImagePullSecret approach is suitable for learning and development environments.



For production environments, consider:



1\. Automating ECR authentication token refresh.

2\. Using IAM roles and workload identity where supported.

3\. Avoiding long-lived static credentials.

4\. Implementing secure secret management.

5\. Monitoring image-pull failures.

6\. Integrating image scanning into CI/CD.

7\. Using immutable image tags instead of relying exclusively on `latest`.



For AWS EKS, IAM-based image-pull authentication through the node's IAM role is generally preferable to manually managing ECR ImagePullSecrets.



\---



\## 13. Key Learnings



By completing this exercise, I gained practical knowledge of:



\- Amazon ECR private repositories.

\- AWS CLI authentication.

\- ECR authentication tokens.

\- Docker credential helpers.

\- Kubernetes Docker registry secrets.

\- ImagePullSecrets.

\- Private container image deployment.

\- Kubernetes deployment updates.

\- ImagePullBackOff troubleshooting.

\- Helm-based deployment configuration.

\- Cloud-to-Kubernetes integration.



\---



\## 14. Day 29 Completion Status



| Task | Status |

|---|---|

| AWS authentication verification | Completed |

| ECR repository verification | Pending verification |

| ECR authentication token generation | Completed |

| Docker credential troubleshooting | Investigated |

| Kubernetes ImagePullSecret | Pending verification |

| Private ECR image deployment | Pending |

| Application health verification | Pending |

| Helm integration | Pending |

| Documentation | Prepared |



\---



\## Conclusion



Day 29 focuses on integrating AWS container registry services with Kubernetes.



This implementation demonstrates how private container images can be securely accessed by Kubernetes workloads using registry authentication.



It also establishes the foundation for integrating AWS container services into the broader KubeOps CI/CD architecture.

