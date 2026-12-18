\# Day 24 – Kubernetes Networking, Services, DNS and Ingress



\## 1. Objective



The objective of Day 24 was to understand Kubernetes networking concepts and implement practical networking scenarios using the existing KubeOps project.



Topics covered:

\- Kubernetes Pod networking

\- Pod-to-Pod communication

\- Kubernetes Services

\- ClusterIP, NodePort and LoadBalancer

\- Kubernetes DNS and service discovery

\- Ingress and Ingress Controller

\- Basic networking troubleshooting



\## 2. Environment



| Component | Configuration |

|---|---|

| Kubernetes distribution | Kind |

| Cluster name | kubeops |

| Kubernetes namespace | demo |

| Application | KubeOps Spring Boot API |

| Deployment | kubeops |

| Application port | 8080 |

| Ingress Controller | Traefik |

| Local environment | Windows Git Bash |



\## 3. Kubernetes Networking Inspection



Inspected the existing cluster and networking components.



Commands:

```bash

kubectl get nodes -o wide

kubectl get pods -n demo -o wide

kubectl get svc -n demo

kubectl get pods -n kube-system

kubectl get configmap -n kube-system

```



Key observations:

\- Every Kubernetes Pod receives its own IP address.

\- Pods can communicate with other Pods across the cluster.

\- Kubernetes networking enables communication without requiring manual NAT configuration between Pods.



\## 4. Pod-to-Pod Communication



Created temporary network-server and network-client Pods to test direct Pod communication.



Validated:

\- Pod IP address assignment.

\- HTTP communication between Pods.

\- Network connectivity using ping, where supported.



Commands:

```bash

kubectl get pods -o wide -n demo

kubectl exec -it network-client -n demo -- sh

```



Key learning:



Pod IPs are temporary and can change when Pods are recreated. Therefore, applications should generally communicate through Kubernetes Services rather than relying on individual Pod IP addresses.



\## 5. Kubernetes Services



Created a sample Nginx Deployment with two replicas and exposed it using different Service types.



\### 5.1 ClusterIP



ClusterIP provides internal cluster communication.



Use cases:

\- Internal microservice communication.

\- Backend-to-backend communication.

\- Application communication within Kubernetes.



\### 5.2 NodePort



NodePort exposes an application through a port on each Kubernetes node.



Use cases:

\- Basic external access.

\- Local development and testing.



\### 5.3 LoadBalancer



LoadBalancer exposes a Service through an external load balancer when supported by the Kubernetes infrastructure.



In a standard Kind cluster, an external IP is not automatically provisioned without additional load-balancer configuration.



Key learning:



| Service Type | Purpose |

|---|---|

| ClusterIP | Internal cluster communication |

| NodePort | Exposes a Service through node ports |

| LoadBalancer | Provides external load-balancer access when supported |



\## 6. Kubernetes DNS and Service Discovery



Inspected CoreDNS and tested Kubernetes service-name resolution.



Commands:

```bash

kubectl get pods -n kube-system

kubectl get svc -n demo

```



Tested service DNS using:

```text

service-demo-clusterip.demo.svc.cluster.local

```



Key learning:



Kubernetes DNS allows applications to discover Services using DNS names instead of hardcoded Pod IP addresses.



Standard DNS format:



```text

<service-name>.<namespace>.svc.cluster.local

```



\## 7. Ingress and Traefik



Installed Traefik as the Kubernetes Ingress Controller using Helm.



Ingress provides HTTP/HTTPS routing to Kubernetes Services based on hostnames and URL paths.



Planned routing:



```text

Client

&#x20; |

&#x20; v

Traefik Ingress Controller

&#x20; |

&#x20; v

Kubernetes Ingress Resource

&#x20; |

&#x20; v

KubeOps Service

&#x20; |

&#x20; v

KubeOps Pods

```



Ingress hostname:



```text

kubeops.local

```



Application health endpoint:



```text

/actuator/health

```



Validation commands:

```bash

kubectl get pods -n traefik

kubectl get svc -n traefik

kubectl get ingressclass

kubectl get ingress -n demo

```



Document the actual Traefik installation and Ingress testing results here.



\## 8. Networking Troubleshooting



Practised inspecting Kubernetes networking resources.



Useful commands:



```bash

kubectl get pods -A -o wide

kubectl get svc -A

kubectl get endpoints -n demo

kubectl describe svc <service-name> -n demo

kubectl describe ingress -n demo

kubectl get events -n demo --sort-by=.lastTimestamp

```



Important troubleshooting checks:

\- Verify that Pods are running.

\- Check whether Service selectors match Pod labels.

\- Verify that Service endpoints exist.

\- Check the target port and container port.

\- Verify DNS resolution.

\- Inspect Ingress Controller logs and events.



\## 9. Key Learnings



1\. Kubernetes assigns IP addresses to individual Pods.

2\. Pods can communicate through the cluster networking layer.

3\. Services provide stable endpoints for applications.

4\. ClusterIP is used for internal communication.

5\. NodePort exposes applications through node ports.

6\. LoadBalancer requires infrastructure support.

7\. CoreDNS provides Kubernetes service discovery.

8\. Ingress provides HTTP/HTTPS routing to backend Services.

9\. Traefik acts as an Ingress Controller.

10\. Service selectors, endpoints, ports and DNS are important troubleshooting areas.



\## 10. Relevance to KubeOps



These networking concepts are important for operating microservices in Kubernetes.



In a production environment, KubeOps would use:

\- ClusterIP for internal application communication.

\- Kubernetes DNS for service discovery.

\- Ingress for external HTTP/HTTPS access.

\- Network troubleshooting techniques to diagnose connectivity issues.



\## 11. Day 24 Completion Status



\- \[ ] Kubernetes networking inspection

\- \[ ] Pod-to-Pod communication

\- \[ ] ClusterIP Service

\- \[ ] NodePort Service

\- \[ ] LoadBalancer Service

\- \[ ] Kubernetes DNS testing

\- \[ ] Traefik installation

\- \[ ] Ingress configuration

\- \[ ] Ingress health endpoint validation

\- \[ ] Documentation completed

