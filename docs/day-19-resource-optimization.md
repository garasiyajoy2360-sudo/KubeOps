\# Day 19 – Kubernetes Resource Optimization



\## Objective

Optimize CPU and memory resource allocation for the Helm-managed KubeOps Spring Boot application.



\## Activities Completed



1\. Analyzed Kubernetes CPU and memory utilization.

2\. Reviewed container resource requests and limits.

3\. Updated Helm resource configurations.

4\. Deployed optimized configurations using Helm.

5\. Verified Kubernetes deployment rollout.

6\. Monitored pod resource consumption.

7\. Verified application health through Spring Boot Actuator.

8\. Verified Prometheus metrics endpoint.



\## Resource Configuration



| Resource | Request | Limit |

|---|---|---|

| CPU | 300m | 750m |

| Memory | 256Mi | 512Mi |



\## Validation



\- Helm lint successful.

\- Helm deployment upgrade successful.

\- Kubernetes pods Ready.

\- Application health endpoint verified.

\- Prometheus metrics endpoint verified.

\- Pod restart and resource utilization monitored.



\## Outcome



Improved the Kubernetes resource allocation baseline and established a foundation for reliable Horizontal Pod Autoscaling.



Actual performance improvements will be evaluated using observed CPU and memory metrics.

